@echo off & rem #B
rem  LPFR_TMA: adds the position LPFR_TMA (Faro TMA, 119.130, FL110 to FL240) to the LPPC package of EuroScope. #B
rem  Double-click: adds it. Double-click it again: takes it out. Each file that changes keeps a copy next to it (.before_LPFR_TMA). #B
rem  These first lines only start the part below, which does the work and which you can read.   Author: Pedro Pinto #B
title LPFR_TMA & rem #B
echo. & rem #B
echo   LPFR_TMA  -  EuroScope & rem #B
set "J=%TEMP%\LPFR_TMA_%RANDOM%.js" & rem #B
findstr /v /e /c:"#B" "%~f0" > "%J%" & rem #B
cscript //nologo //E:JScript "%J%" "/from:%~f0" %* & rem #B
del "%J%" >nul 2>nul & rem #B
exit /b & rem #B
// ---- what changes in each file (texts read byte by byte, so nothing else is touched)
var P = '\xB7', S = [['LPPC' + P + 'TMAFR' + P + '000' + P + '245', 'LPPC' + P + 'TMAFR' + P + '000' + P + '105', 'LPPC' + P + 'TMAFR' + P + '105' + P + '245'],
    ['LPPC' + P + 'DELFAR' + P + '095' + P + '245', 'LPPC' + P + 'DELFAR' + P + '095' + P + '105', 'LPPC' + P + 'DELFAR' + P + '105' + P + '245'],
    ['LPPC' + P + 'DELFAR BEJS' + P + '075' + P + '245', 'LPPC' + P + 'DELFAR BEJS' + P + '075' + P + '105', 'LPPC' + P + 'DELFAR BEJS' + P + '105' + P + '245']];
var MARK = ';LPFR-TMA', UP = 'FRTMA:FRAPP', LO = 'FRAPP';
function starts(s, a) { return s.substr(0, a.length).toUpperCase() === a.toUpperCase(); }
function body(s) { return s.replace(/[\r\n]+$/, ''); }
function eol(s) { return s.substr(body(s).length); }
function lines(t) { return t.match(/[^\n]*\n|[^\n]+$/g) || []; }
function sect(s) { for (var i = 0; i < 3; i++) if (s.substr(0, S[i][0].length) === S[i][0]) return i; return -1; }
function has(s) { for (var i = 0; i < 3; i++) if (s.indexOf(S[i][0]) >= 0) return true; return false; }
function put(s, k, own) { if (k) for (var i = 0; i < 3; i++) s = s.split(S[i][0]).join(S[i][k]); return own ? s.replace(/FRTMA/gi, own) : s; }
function sector(t) {                                    // the sector file (.ese): the position, the TMA split at FL105 and who owns each part. '' = this package is different
    var L = lines(t), o = [], seen = 0, i, j, k, z, p, e, s, n;
    for (i = 0; i < L.length; i++) {
        p = L[i]; e = body(p);
        if (starts(p, 'LPFR_APP:') && e.indexOf(':FRTMA:') >= 0) {
            for (j = 0, n = 0; j < e.length && n < 7; j++) if (e.charAt(j) === ':') n++;
            o.push(put(p, 0, LO), MARK + ': posicao LPFR_TMA (119.130, FL110-FL240)\r\n', 'LPFR_TMA:Faro TMA:119.130:FRTMA::LPFR:TMA:' + p.substr(j)); seen |= 1; continue;
        }
        if (starts(p, 'SECTOR:')) {
            for (z = i + 1; z < L.length && !/^[\r\n]/.test(L[z]) && !starts(L[z], 'SECTOR:');) z++;
            var r = p.substr(7), bej = starts(r, 'LPPC' + P + 'DELFAR BEJN' + P + '105' + P + '245:'); s = sect(r);
            if (s >= 0) {
                var m = /^(\d*):(\d*)/.exec(e.substr(7 + S[s][0].length + 1));
                for (k = 1; k < 3; k++) {
                    o.push('SECTOR:' + S[s][k] + ':' + (k === 1 ? m[1] : '10500') + ':' + (k === 1 ? '10500' : m[2]) + eol(p));
                    for (j = i + 1; j < z; j++) o.push(put(L[j], k, starts(L[j], 'OWNER:') ? (k === 1 ? LO : UP) : 0)); if (k === 1) o.push(eol(p));
                }
                seen |= 2;
            } else for (j = i; j < z; j++) { if (j > i && has(L[j])) o.push(put(L[j], 1, 0), put(L[j], 2, 0)); else o.push(put(L[j], 0, starts(L[j], 'OWNER:') ? (bej ? UP : LO) : 0)); }
            if (bej) seen |= 4; i = z - 1; continue;
        }
        var cx = starts(p, 'COPX:') || starts(p, 'FIR_COPX:');
        if ((cx || starts(p, 'DISPLAY:') || starts(p, 'DISPLAY_SECTORLINE:')) && has(e)) {
            if (!cx) o.push(put(p, 1, 0), put(p, 2, 0)); else {
                var c = e.split(':'), lv = 0; for (j = 8; j < 10; j++) if (/^\d/.test(c[j] || '')) lv = Math.max(lv, parseInt(c[j], 10));
                o.push(put(p, /CTRFR/i.test(e) || (lv && lv < 10500) ? 1 : 2, 0));
                if (starts(p, 'COPX:LPFR:') && e.indexOf(P + 'CENL' + P) >= 0) { o.push('COPX:LPFR:*:*:*:*:' + S[0][1] + ':' + S[0][2] + ':10000:*:TMAFR' + eol(p), 'COPX:*:*:*:LPFR:*:' + S[0][2] + ':' + S[0][1] + ':*:11000:APPFR' + eol(p)); seen |= 8; }
            } continue;
        }
        o.push(p);
    }
    return seen === 15 ? o.join('') : '';
}
function other(t, w) {                                  // 0 frequencies, 1 connection profiles, 2 CPDLC, 3 TopSky maps, 4 local TopSky settings
    var nl = t.indexOf('\r\n') >= 0 ? '\r\n' : '\n', L = lines(t), o = [], i, j, z, p, ch = false; if (t.indexOf(w === 2 ? 'LOGIN:LPYU:' : w === 4 ? '[LPFR_TMA]' : w === 3 ? '\x01' : 'LPFR_TMA') >= 0) return t;
    for (i = 0; i < L.length; i++) {
        p = L[i];
        if (w === 0 && starts(p, 'AG:LPFR_APP')) o.push(p, 'AG:LPFR_TMA Faro TMA:119.130:novoice:LPFR_TMA' + nl);
        else if (w === 1 && starts(p, 'PROFILE:LPFR_APP:')) {
            for (z = i + 1; z < L.length && !starts(L[z], 'PROFILE:') && !starts(L[z], 'END');) z++; for (j = i; j < z; j++) o.push(L[j]);
            o.push('PROFILE:LPFR_TMA' + p.substr(16), 'ATIS2:Faro TMA - CPDLC LOGON LPYU.' + nl); for (j = i + 1; j < z; j++) if (starts(L[j], 'ATIS3:') || starts(L[j], 'ATIS4:')) o.push(L[j]); i = z - 1;
        } else if (w === 2 && starts(p, 'LOGIN:LPYF:')) o.push(put(p, 0, LO), 'LOGIN:LPYU:FARO TMA:FRTMA' + nl);
        else if (w === 3 && starts(p, 'AND_ACTIVE:ID:FRTMA:')) o.push('AND_ACTIVE:ID:FRTMA,FRAPP:' + p.substr(20));
        else if (w === 4 && starts(p, '[LPFR_APP]')) {
            for (z = i + 1; z < L.length && !/^[\[{]/.test(L[z]);) z++; for (j = i; j < z; j++) o.push(L[j]); o.push('[LPFR_TMA]' + nl); for (j = i + 1; j < z; j++) if (L[j].charCodeAt(0) > 32 && L[j].charAt(0) !== '/') o.push(L[j]); i = z - 1;
        } else { o.push(p); continue; } ch = true;
    }
    return ch ? o.join('') : t;
}
// ---- files, folders and messages
var fso = new ActiveXObject('Scripting.FileSystemObject'), sh = new ActiveXObject('WScript.Shell'), app = new ActiveXObject('Shell.Application'), EXT = '.before_LPFR_TMA', TEST = '', FROM = '';
var FL = ['LPPC\\Settings\\VoiceChannels.txt', 'LPPC\\Settings\\Settings.txt', 'LPPC\\Plugins\\topsky\\TopSkyCPDLC.txt', 'LPPC\\Plugins\\topsky\\TopSkyMaps.txt', 'LPPC\\Plugins\\topsky\\TopSkySettingsLocal.txt'];
var PT = false; try { PT = /^0?8?16$|^0?4?16$/.test((parseInt(sh.RegRead('HKCU\\Control Panel\\International\\Locale'), 16) & 0xFFFF).toString(16)); } catch (e) { }
function say(pt, en, f) { var t = PT ? pt : en; if (TEST) { WScript.Echo(en.replace(/\n/g, ' ')); return 6; } return sh.Popup(t, 0, 'LPFR_TMA', f | 65536); }   // 16 error, 48 warning, 64 information, 36 yes / no
function stream(f, t) { var s = new ActiveXObject('ADODB.Stream'); s.Type = 2; s.Charset = 'iso-8859-1'; s.Open(); if (t === undefined) { s.LoadFromFile(f); t = s.ReadText(-1); } else { s.WriteText(t, 0); s.SaveToFile(f, 2); } s.Close(); return t; }   // one character per byte
function read(f) { var t; try { t = stream(f); } catch (e) { var h = fso.OpenTextFile(f, 1, false, 0); t = h.AtEndOfStream ? '' : h.ReadAll(); h.Close(); } if (t.length !== fso.GetFile(f).Size) throw new Error(f); return t; }
function save(f, t) { fso.CopyFile(f, f + EXT, true); try { stream(f, t); } catch (e) { var h = fso.CreateTextFile(f, true, false); h.Write(t); h.Close(); } if (fso.GetFile(f).Size !== t.length) { fso.CopyFile(f + EXT, f, true); fso.DeleteFile(f + EXT, true); throw new Error(f); } }
function newest(d) { var L = app.NameSpace(d).Items(), b = '', i, p; for (i = 0; i < L.Count; i++) { p = String(L.Item(i).Path); p = p.substr(p.lastIndexOf('\\') + 1); if (/^LPPC-Package_.*\.ese$/i.test(p) && p > b) b = p; } return b ? d + '\\' + b : ''; }
function good(d) { return fso.FolderExists(d + '\\LPPC') && newest(d) !== ''; }
function free(d) { var f = d + '\\_lpfr_tma.tmp', g = d + '\\LPPC\\_lpfr_tma.tmp'; try { fso.CreateTextFile(f, true).Close(); fso.DeleteFile(f); fso.CreateTextFile(g, true).Close(); fso.DeleteFile(g); return true; } catch (e) { return false; } }
function running() { try { return GetObject('winmgmts:\\\\.\\root\\cimv2').ExecQuery("SELECT * FROM Win32_Process WHERE Name='EuroScope.exe'").Count > 0; } catch (e) { return false; } }
function add(d) {                                       // 0 done, 1 already there, 3 the package is different
    var f = newest(d), t = read(f), n; if (t.indexOf(MARK) < 0) { n = sector(t); if (!n) return 3; save(f, n); n = 0; } else n = 1;
    for (var i = 0; i < FL.length; i++) { f = d + '\\' + FL[i]; if (!fso.FileExists(f)) continue; t = read(f); var o = other(t, i); if (o !== t) { save(f, o); n = 0; } } return n;
}
function back(d) { var L = [newest(d)], n = 0, i, f; for (i = 0; i < FL.length; i++) L.push(d + '\\' + FL[i]); for (i = 0; i < L.length; i++) { f = L[i]; if (fso.FileExists(f + EXT)) { fso.CopyFile(f + EXT, f, true); fso.DeleteFile(f + EXT, true); n++; } } return n; }
function main() {
    var a = WScript.Arguments, D = [], E = ['%APPDATA%\\EuroScope', '%ProgramFiles(x86)%\\EuroScope', '%ProgramFiles%\\EuroScope', '%USERPROFILE%\\Documents\\EuroScope', 'C:\\EuroScope'], i, d, k, done = 0, there = [], bad = 0, up = false;
    for (i = 0; i < a.length; i++) { d = String(a.Item(i)); if (d === '/up') up = true; else if (d === '/test') TEST = 1; else if (d.substr(0, 6) === '/from:') FROM = d.substr(6); else D.push(d); }
    if (!D.length) { E.unshift(FROM.substr(0, FROM.lastIndexOf('\\'))); for (i = 0; i < E.length; i++) { d = sh.ExpandEnvironmentStrings(E[i]).replace(/\\+$/, ''); for (k = 0; k < D.length; k++) if (D[k].toUpperCase() === d.toUpperCase()) break; if (k === D.length && fso.FolderExists(d) && good(d)) D.push(d); } }
    if (!D.length) { say('N\xE3o encontrei o pacote LPPC. A seguir, escolhe a pasta do EuroScope: a que tem o ficheiro LPPC-Package (.ese).', 'The LPPC package was not found. Next, choose the EuroScope folder: the one with the LPPC-Package file (.ese).', 48); var b = app.BrowseForFolder(0, PT ? 'Escolhe a pasta do EuroScope' : 'Choose the EuroScope folder', 0); if (!b) return; d = b.Self.Path; if (!good(d)) { say('Essa pasta n\xE3o tem o pacote LPPC. Instala primeiro o pacote da vACC.', 'That folder does not have the LPPC package. Install the package of the vACC first.', 16); return; } D.push(d); }
    while (!TEST && running()) if (say('O EuroScope est\xE1 aberto.\n\nFecha-o (se perguntar, n\xE3o graves as altera\xE7\xF5es) e carrega em OK.', 'EuroScope is open.\n\nClose it (if it asks, do not save the changes) and press OK.', 49) !== 1) return;
    for (i = 0; i < D.length; i++) if (!free(D[i])) { if (up) { say('O Windows n\xE3o deixou gravar em ' + D[i], 'Windows did not let it write in ' + D[i], 16); return; } var q = '/up'; for (k = 0; k < D.length; k++) q += ' "' + D[k] + '"'; app.ShellExecute(FROM, q, '', 'runas', 1); return; }   // Program Files: ask for permission once
    for (i = 0; i < D.length; i++) { k = add(D[i]); if (k === 0) done++; else if (k === 1) there.push(D[i]); else bad++; }
    if (done) say('Feito.\n\nAbre o EuroScope, carrega em CONNECT e escolhe LPFR_TMA na lista Callsign.\nFrequ\xEAncia: 119.130', 'Done.\n\nOpen EuroScope, press CONNECT and choose LPFR_TMA in the list Callsign.\nFrequency: 119.130', 64);
    else if (bad) say('Os sectores de Faro s\xE3o diferentes neste pacote. N\xE3o mudei nada.', 'The sectors of Faro are different in this package. Nothing was changed.', 48);
    else if (say('A posi\xE7\xE3o LPFR_TMA j\xE1 est\xE1 instalada.\n\nQueres tir\xE1-la?', 'The position LPFR_TMA is already installed.\n\nDo you want to take it out?', 36) === 6) { for (i = 0, k = 0; i < there.length; i++) k += back(there[i]); say(k ? 'Tirada. Os ficheiros est\xE3o como antes.' : 'N\xE3o h\xE1 c\xF3pias para repor.', k ? 'Taken out. The files are as they were before.' : 'There are no copies to put back.', 64); }
}
try { main(); } catch (e) { say('Erro: ' + e.message, 'Error: ' + e.message, 16); }
