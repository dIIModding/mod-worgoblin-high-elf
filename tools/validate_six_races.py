#!/usr/bin/env python3
from pathlib import Path
import csv,struct,sys
R=Path(__file__).resolve().parents[1]; errs=[]
races={25:'Taunka',26:'Broken',27:'Forest Troll',28:'Dark Iron Dwarf',29:'Dark Troll',30:'Frostborn'}
def ck(c,m):
 if not c: errs.append(m)
# DBC/CSV presence and race rows
for n,col in [('ChrRaces','ID'),('CharBaseInfo','RaceID'),('CharSections','RaceID'),('CharHairGeosets','RaceID'),('CharStartOutfit','RaceID'),('BarberShopStyle','Race')]:
 p=R/'data/CSV from DBC'/f'{n}.csv'
 with p.open(newline='',encoding='utf-8-sig') as f: rows=list(csv.DictReader(f))
 vals={int(x[col]) for x in rows if x[col].isdigit()}
 for rid,name in races.items(): ck(rid in vals,f'{n}: missing {name} ({rid})')
 dbc=R/'data/patch-A.MPQ/DBFilesClient'/f'{n}.dbc'; raw=dbc.read_bytes(); magic,rc,fc,rs,ss=struct.unpack('<4s4I',raw[:20])
 ck(magic==b'WDBC',f'{n}: not WDBC'); ck(rc==len(rows),f'{n}: DBC {rc} != CSV {len(rows)}')
# standard classes copied from bases
with (R/'data/CSV from DBC/CharBaseInfo.csv').open(newline='',encoding='utf-8-sig') as f: rows=list(csv.DictReader(f))
sets={r:{int(x['ClassID']) for x in rows if int(x['RaceID'])==r} for r in races}
base={25:6,26:11,27:8,28:3,29:8,30:3}
for r,b in base.items():
 bset={int(x['ClassID']) for x in rows if int(x['RaceID'])==b}; ck(sets[r]==bset,f'Race {r} class set mismatch')
# Lua/core/sql
lua=(R/'data/patch-A.MPQ/Interface/GlueXML/CharacterCreate.lua').read_text(); cpp=(R/'src/Worgoblin.cpp').read_text(); patch=(R/'integration/mod-six-races-core-extension.patch').read_text(); sql=(R/'data/sql/db-world/base/zz_six_races.sql').read_text()
ck('MAX_RACES = 20;' in lua,'MAX_RACES not 20')
for rid,name in races.items(): ck(str(rid) in cpp,f'C++ missing {rid}'); ck(str(rid) in patch,f'core extension missing {rid}'); ck(str(rid) in sql,f'SQL missing {rid}')
for key in ['TAUNKA','BROKEN','FORESTTROLL','DARKIRON','DARKTROLL','FROSTBORN']: ck((key+' =') in lua or (key+' = \"') in lua or (key+' = \'') in lua,f'Lua missing {key} description')
if errs:
 print('SIX-RACE VALIDATION FAILED'); [print(' -',e) for e in errs]; sys.exit(1)
print('SIX-RACE STATIC VALIDATION PASSED')
print('Race IDs 25-30, source DBC rows, standard class inheritance, CharacterCreate text, SQL and core-extension source are present.')
