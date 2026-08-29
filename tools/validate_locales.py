#!/usr/bin/env python3
import csv, pathlib, struct, sys
ROOT=pathlib.Path(__file__).resolve().parents[1]
C=ROOT/'data/CSV from DBC'; D=ROOT/'data/patch-A.MPQ/DBFilesClient'
checks={
 'ChrRaces.dbc':('ChrRaces.csv',{9,12,13,14},['Name_Lang_deDE','Name_Lang_frFR','Name_Lang_zhCN','Name_Lang_zhTW','Name_Lang_esES','Name_Lang_esMX','Name_Lang_ruRU']),
 'SkillLine.dbc':('SkillLine.csv',{789,790,791,792,793},['DisplayName_Lang_deDE','DisplayName_Lang_frFR','DisplayName_Lang_zhCN','DisplayName_Lang_zhTW','DisplayName_Lang_esES','DisplayName_Lang_esMX','DisplayName_Lang_ruRU']),
 'Spell.dbc':('Spell.csv',{110001,110002,110003,110004},['Name_Lang_deDE','Name_Lang_frFR','Name_Lang_zhCN','Name_Lang_zhTW','Name_Lang_esES','Name_Lang_esMX','Name_Lang_ruRU','Description_Lang_deDE','Description_Lang_frFR','Description_Lang_zhCN','Description_Lang_zhTW','Description_Lang_esES','Description_Lang_esMX','Description_Lang_ruRU'])}
for dbc,(csvn,ids,cols) in checks.items():
    with (C/csvn).open(encoding='utf-8-sig',newline='') as f:
        rr=list(csv.reader(f)); h=rr[0]; rows={int(r[0]):r for r in rr[1:] if r and r[0].isdigit() and int(r[0]) in ids}
    b=(D/dbc).read_bytes(); magic,n,f,rs,ss=struct.unpack_from('<4s4I',b,0); assert magic==b'WDBC'; rec=b[20:20+n*rs]; st=b[20+n*rs:]
    def s(off):
        if not off:return ''
        e=st.find(b'\0',off); return st[off:e].decode('utf-8')
    found={}
    for j in range(n):
        vals=struct.unpack_from('<'+'I'*f,rec,j*rs)
        if vals[0] in ids: found[vals[0]]=vals
    for idv in ids:
        assert idv in found, f'{dbc}: missing {idv}'
        for c in cols:
            i=h.index(c); expected=rows[idv][i]; actual=s(found[idv][i]); assert expected and actual==expected, f'{dbc} {idv} {c}: {actual!r} != {expected!r}'
print('LOCALE VALIDATION PASSED')
