#include <windows.h>
#include <stdio.h>
int main(int c, char **v) {
	HMODULE a = LoadLibraryA(v[1]), b = LoadLibraryA("C:\\Windows\\System32\\hid.dll");
	int bad = 0, n = 0;
	if (!a || !b || a == b) { printf("does not load %lu\n", GetLastError()); return 1; }
	for (int i = 1; i <= 47; i++, n++) if (!GetProcAddress(a, MAKEINTRESOURCEA(i)) || GetProcAddress(a, MAKEINTRESOURCEA(i)) != GetProcAddress(b, MAKEINTRESOURCEA(i))) bad++;
	printf("forwards %d, different %d\n", n, bad);
	return bad;
}
