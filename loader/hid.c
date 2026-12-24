/* Defilade Babel loader.
 *
 * The game loads this file instead of the Windows hid.dll. It does two things:
 *  1. Forwards the 47 hid.dll functions to the original in System32 (forwards.h).
 *  2. When the engine asks for "godotsteam_init", wraps its initializer to
 *     register babel/main.gd as a startup script.
 * It uses no network, writes no files and changes none of the game's.
 * If anything fails, the game starts as usual, without the extra languages.
 */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <string.h>
#include "gdextension_interface.h"
#include "forwards.h"

typedef FARPROC(WINAPI *GetProcAddressFn)(HMODULE, LPCSTR);
typedef GDExtensionBool (*EntryFn)(GDExtensionInterfaceGetProcAddress, GDExtensionClassLibraryPtr, GDExtensionInitialization *);

static GetProcAddressFn real_gpa;
static EntryFn real_entry;
static GDExtensionInterfaceGetProcAddress api;
static GDExtensionInitialization original;
static char autoload_path[MAX_PATH * 3 + 2];
static int registered;

typedef struct { uint64_t d; } Opaque8;
typedef struct { uint64_t d[3]; } VariantBuf;

static void register_autoload(void) {
	GDExtensionInterfaceStringNameNewWithUtf8Chars sn_new = (GDExtensionInterfaceStringNameNewWithUtf8Chars)api("string_name_new_with_utf8_chars");
	GDExtensionInterfaceStringNewWithUtf8Chars s_new = (GDExtensionInterfaceStringNewWithUtf8Chars)api("string_new_with_utf8_chars");
	GDExtensionInterfaceGetVariantFromTypeConstructor get_ctor = (GDExtensionInterfaceGetVariantFromTypeConstructor)api("get_variant_from_type_constructor");
	GDExtensionInterfaceGlobalGetSingleton get_singleton = (GDExtensionInterfaceGlobalGetSingleton)api("global_get_singleton");
	GDExtensionInterfaceClassdbGetMethodBind get_bind = (GDExtensionInterfaceClassdbGetMethodBind)api("classdb_get_method_bind");
	GDExtensionInterfaceObjectMethodBindCall call = (GDExtensionInterfaceObjectMethodBindCall)api("object_method_bind_call");
	GDExtensionInterfaceVariantDestroy destroy = (GDExtensionInterfaceVariantDestroy)api("variant_destroy");
	if (!sn_new || !s_new || !get_ctor || !get_singleton || !get_bind || !call || !destroy) return;

	Opaque8 cls = { 0 }, method = { 0 }, key = { 0 }, value = { 0 };
	sn_new(&cls, "ProjectSettings");
	sn_new(&method, "set_setting");
	GDExtensionObjectPtr settings = get_singleton(&cls);
	GDExtensionMethodBindPtr bind = get_bind(&cls, &method, 402577236);
	GDExtensionVariantFromTypeConstructorFunc from_string = get_ctor(GDEXTENSION_VARIANT_TYPE_STRING);
	if (!settings || !bind || !from_string) return;

	VariantBuf vkey = { 0 }, vvalue = { 0 }, ret = { 0 };
	s_new(&key, "autoload_prepend/DefiladeBabel");
	s_new(&value, autoload_path);
	from_string(&vkey, &key);
	from_string(&vvalue, &value);
	GDExtensionConstVariantPtr args[2] = { &vkey, &vvalue };
	GDExtensionCallError err = { 0 };
	call(bind, settings, args, 2, &ret, &err);
	destroy(&vkey);
	destroy(&vvalue);
	destroy(&ret);
}

static void on_initialize(void *userdata, GDExtensionInitializationLevel level) {
	if (original.initialize) original.initialize(userdata, level);
	if (level == GDEXTENSION_INITIALIZATION_SCENE && !registered) {
		registered = 1;
		register_autoload();
	}
}

static GDExtensionBool entry(GDExtensionInterfaceGetProcAddress gpa, GDExtensionClassLibraryPtr lib, GDExtensionInitialization *init) {
	GDExtensionBool ok = real_entry(gpa, lib, init);
	if (ok && init) {
		api = gpa;
		original = *init;
		init->initialize = on_initialize;
	}
	return ok;
}

static FARPROC WINAPI hooked_gpa(HMODULE module, LPCSTR name) {
	FARPROC f = real_gpa(module, name);
	/* A name whose high part is zero is an ordinal, not a string. */
	if (f && ((ULONG_PTR)name >> 16) && !real_entry && strcmp(name, "godotsteam_init") == 0) {
		real_entry = (EntryFn)f;
		return (FARPROC)entry;
	}
	return f;
}

/* Builds "*<game folder>/babel/main.gd". Returns 0 if it is missing. */
static int find_script(HMODULE self) {
	WCHAR path[MAX_PATH];
	DWORD n = GetModuleFileNameW(self, path, MAX_PATH);
	if (!n || n >= MAX_PATH) return 0;
	WCHAR *slash = wcsrchr(path, L'\\');
	static const WCHAR tail[] = L"babel\\main.gd";
	if (!slash || (slash + 1 - path) + ARRAYSIZE(tail) > MAX_PATH) return 0;
	memcpy(slash + 1, tail, sizeof(tail));
	if (GetFileAttributesW(path) == INVALID_FILE_ATTRIBUTES) return 0;
	autoload_path[0] = '*';
	if (!WideCharToMultiByte(CP_UTF8, 0, path, -1, autoload_path + 1, sizeof(autoload_path) - 1, NULL, NULL)) return 0;
	for (char *c = autoload_path; *c; c++) if (*c == '\\') *c = '/';
	return 1;
}

static void hook_game(void) {
	BYTE *base = (BYTE *)GetModuleHandleW(NULL);
	IMAGE_NT_HEADERS *nt = (IMAGE_NT_HEADERS *)(base + ((IMAGE_DOS_HEADER *)base)->e_lfanew);
	IMAGE_DATA_DIRECTORY dir = nt->OptionalHeader.DataDirectory[IMAGE_DIRECTORY_ENTRY_IMPORT];
	if (!dir.VirtualAddress) return;
	for (IMAGE_IMPORT_DESCRIPTOR *d = (IMAGE_IMPORT_DESCRIPTOR *)(base + dir.VirtualAddress); d->Name; d++) {
		if (_stricmp((char *)(base + d->Name), "KERNEL32.dll") || !d->OriginalFirstThunk) continue;
		IMAGE_THUNK_DATA *names = (IMAGE_THUNK_DATA *)(base + d->OriginalFirstThunk);
		IMAGE_THUNK_DATA *iat = (IMAGE_THUNK_DATA *)(base + d->FirstThunk);
		for (; names->u1.AddressOfData; names++, iat++) {
			if (IMAGE_SNAP_BY_ORDINAL(names->u1.Ordinal)) continue;
			IMAGE_IMPORT_BY_NAME *by = (IMAGE_IMPORT_BY_NAME *)(base + names->u1.AddressOfData);
			if (strcmp(by->Name, "GetProcAddress")) continue;
			DWORD old;
			if (!VirtualProtect(&iat->u1.Function, sizeof(void *), PAGE_READWRITE, &old)) return;
			real_gpa = GetProcAddress;
			iat->u1.Function = (ULONG_PTR)hooked_gpa;
			VirtualProtect(&iat->u1.Function, sizeof(void *), old, &old);
			return;
		}
	}
}

BOOL WINAPI DllMain(HINSTANCE self, DWORD reason, LPVOID reserved) {
	(void)reserved;
	if (reason == DLL_PROCESS_ATTACH) {
		DisableThreadLibraryCalls(self);
		WCHAR exe[MAX_PATH];
		DWORD n = GetModuleFileNameW(NULL, exe, MAX_PATH);
		WCHAR *name = (n && n < MAX_PATH) ? wcsrchr(exe, L'\\') : NULL;
		if (name && _wcsicmp(name + 1, L"Defilade.exe") == 0 && find_script(self)) hook_game();
	}
	return TRUE;
}
