// LPFR-TMA.exe: adds the position LPFR_U_APP (119.130, FL110-FL240) to the LPPC package of this computer.
//   LPFR-TMA.exe                      asks what to do
//   LPFR-TMA.exe add "<EuroScope>"    adds it     (exit code: 0 done, 1 already there, 2 no LPPC package, 3 sector file not recognised, 5 cannot write)
//   LPFR-TMA.exe remove "<EuroScope>" puts the copies back
#include <windows.h>
#include <shlobj.h>
#include <string.h>
#include <stdlib.h>
#include <string>
static std::string g_es; static int g_suOk = 0, g_suBad = 0;
static int slen(const char *s) { return (int)strlen(s); }
static bool istarts(const char *s, const char *p) { return _strnicmp(s, p, strlen(p)) == 0; }
static int stoi(const char *s) { return atoi(s); }
static void scpy(char *d, const char *s, int n) { int i = 0; for (; s[i] && i < n - 1; i++) d[i] = s[i]; d[i] = 0; }
static char *SuNew(DWORD n) { return (char *)HeapAlloc(GetProcessHeap(), 0, n); }
static const char *SuEol(const char *p) { while (*p && *p != '\n') p++; return p; }
static const char *SuFind(const char *b, const char *s) { return strstr(b, s); }
static char *RtRead(const char *rel, DWORD &n) {
    n = 0; HANDLE h = CreateFileA((g_es + "\\" + rel).c_str(), GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE, 0, OPEN_EXISTING, 0, 0); if (h == INVALID_HANDLE_VALUE) return 0;
    const DWORD z = GetFileSize(h, 0); char *b = z == INVALID_FILE_SIZE || z > 60000000 ? 0 : SuNew(z + 2); if (b) { ReadFile(h, b, z, &n, 0); b[n] = 0; b[n + 1] = 0; } CloseHandle(h); return b;
}
static void RtFree(void *b) { if (b) HeapFree(GetProcessHeap(), 0, b); }
static const char *const EXT = ".before_LPFR_TMA";
static DWORD SuSize(const char *) { return 1; }                        // the copy is made in SuPut
static bool SuKeep();                                                   // the file already had the position: the copy stays the one of the original
static bool SuPut(const char *rel, const char *b, DWORD n) {
    const std::string p = g_es + "\\" + rel, q = p + EXT, t = p + ".new"; const bool keep = SuKeep() && GetFileAttributesA(q.c_str()) != INVALID_FILE_ATTRIBUTES; HANDLE h = CreateFileA(t.c_str(), GENERIC_WRITE, 0, 0, CREATE_ALWAYS, 0, 0); if (h == INVALID_HANDLE_VALUE) return false; DWORD w = 0; const bool ok = WriteFile(h, b, n, &w, 0) && w == n; CloseHandle(h);
    if (!ok || (!keep && !CopyFileA(p.c_str(), q.c_str(), FALSE)) || !MoveFileExA(t.c_str(), p.c_str(), MOVEFILE_REPLACE_EXISTING)) { DeleteFileA(t.c_str()); return false; } return true;
}
static bool SuNewest(const char *mask, char *bn) {                      // the newest LPPC-Package_* of the EuroScope folder, by name
    WIN32_FIND_DATAA f; HANDLE h = FindFirstFileA((g_es + "\\" + mask).c_str(), &f); bn[0] = 0; if (h == INVALID_HANDLE_VALUE) return false; do { const char *n = f.cFileName; if (strlen(n) < 95 && !strcmp(n + strlen(n) - 4, ".ese") && strcmp(n, bn) > 0) strcpy(bn, n); } while (FindNextFileA(h, &f)); FindClose(h); return bn[0] != 0;
}
#define TMA_EXE 1
#include "setup/lpfr_tma.h"
static bool SuKeep() { return g_tmUp; }
static const char *const FL[] = { "LPPC\\Settings\\VoiceChannels.txt", "LPPC\\Settings\\Settings.txt", "LPPC\\Plugins\\topsky\\TopSkyCPDLC.txt", "LPPC\\Plugins\\topsky\\TopSkyMaps.txt", "LPPC\\Plugins\\topsky\\TopSkySettingsLocal.txt" };
// what a program without permission writes in Program Files, Windows keeps in VirtualStore: when EuroScope has a file there, that is the one it reads
static bool there(const std::string &p) { return GetFileAttributesA(p.c_str()) != INVALID_FILE_ATTRIBUTES; }
static std::string shadow(const std::string &p) { char b[MAX_PATH]; return p.size() > 3 && p[1] == ':' && SHGetFolderPathA(0, CSIDL_LOCAL_APPDATA, 0, 0, b) == S_OK ? std::string(b) + "\\VirtualStore" + p.substr(2) : std::string("?"); }
static int add() {
    char bn[100]; if (!SuNewest("LPPC-Package_*.ese", bn)) return 2; DWORD n = 0; char *t = RtRead(bn, n); if (!t) return 2; const bool had = strstr(t, ";LPFR-TMA") != 0; RtFree(t);
    if (!TmEse(bn)) return g_suBad ? 5 : 3; for (int i = 0; i < 5; i++) TmFile(FL[i], i);
    const std::string es = g_es, sh = shadow(es); if (there(sh)) { g_es = sh; if (there(sh + "\\" + bn)) TmEse(bn); for (int i = 0; i < 5; i++) TmFile(FL[i], i); g_es = es; } return g_suBad ? 5 : had && !g_suOk ? 1 : 0;
}
static int removeAll() {
    char bn[100]; int k = 0, bad = 0; const auto back = [&](const std::string &p) { const std::string q = p + EXT; if (GetFileAttributesA(q.c_str()) == INVALID_FILE_ATTRIBUTES) return; if (MoveFileExA(q.c_str(), p.c_str(), MOVEFILE_REPLACE_EXISTING)) k++; else bad++; };
    const std::string es = g_es, sh = shadow(es); const bool h = SuNewest("LPPC-Package_*.ese", bn); for (const std::string &d : { es, sh }) { if (h) back(d + "\\" + bn); for (const char *f : FL) back(d + "\\" + f); } return bad ? 5 : k ? 0 : 1;
}
static int run(int c, char **v) {
    if (c == 3) { g_es = v[2]; while (!g_es.empty() && g_es.back() == '\\') g_es.pop_back(); return strcmp(v[1], "remove") ? add() : removeAll(); }
    const int pt = PRIMARYLANGID(GetUserDefaultUILanguage()) == LANG_PORTUGUESE; char es[MAX_PATH]; ExpandEnvironmentStringsA("%ProgramFiles(x86)%\\EuroScope", es, MAX_PATH); g_es = es;
    static const char *const Q[2] = { "Add the position LPFR_U_APP (119.130, FL110 to FL240) to EuroScope?\n\nYes = add it\nNo = take it out again\n\nClose EuroScope first.", "Juntar a posi\xe7\xe3o LPFR_U_APP (119.130, FL110 a FL240) ao EuroScope?\n\nSim = juntar\nN\xe3o = voltar a tirar\n\nFecha primeiro o EuroScope." };
    const int a = MessageBoxA(0, Q[pt], "LPFR TMA", MB_YESNOCANCEL | MB_ICONQUESTION); if (a == IDCANCEL) return 1;
    if (GetFileAttributesA((g_es + "\\EuroScope.exe").c_str()) == INVALID_FILE_ATTRIBUTES) { CoInitialize(0); BROWSEINFOA b = { 0 }; b.lpszTitle = pt ? "Escolhe a pasta do EuroScope" : "Choose the EuroScope folder"; b.ulFlags = BIF_RETURNONLYFSDIRS | BIF_NEWDIALOGSTYLE; LPITEMIDLIST l = SHBrowseForFolderA(&b); if (!l || !SHGetPathFromIDListA(l, es)) return 1; g_es = es; }
    const int r = a == IDYES ? add() : removeAll();
    const char *const T[6][2] = { { a == IDYES ? "Done. Open EuroScope and choose the profile LPFR_U_APP when you connect." : "Done. The files are as they were before.", a == IDYES ? "Feito. Abre o EuroScope e escolhe o perfil LPFR_U_APP ao ligar." : "Feito. Os ficheiros est\xe3o como antes." }, { a == IDYES ? "The position was already there." : "There is nothing to take out.", a == IDYES ? "A posi\xe7\xe3o j\xe1 l\xe1 estava." : "N\xe3o h\xe1 nada para tirar." },
        { "No LPPC-Package .ese was found in the EuroScope folder. Install the LPPC package first.", "N\xe3o h\xe1 nenhum LPPC-Package .ese na pasta do EuroScope. Instala primeiro o pacote LPPC." }, { "The sectors of Faro are different in this package. Get the newest version of LPFR TMA.", "Os sectores de Faro s\xe3o diferentes neste pacote. Descarrega a vers\xe3o mais nova do LPFR TMA." }, { "", "" }, { "Windows did not let it write. Right-click the program and choose Run as administrator.", "O Windows n\xe3o deixou gravar. Bot\xe3o direito no programa e Executar como administrador." } };
    MessageBoxA(0, T[r][pt], "LPFR TMA", r ? MB_ICONWARNING : MB_ICONINFORMATION); return r;
}
int main(int c, char **v) { return run(c, v); }
