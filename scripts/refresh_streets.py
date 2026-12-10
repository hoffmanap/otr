"""Re-run census matching for existing faces on given streets (after a street-alias change) and update otr_geo_data.json."""
import csv,glob,json,subprocess,sys
from collections import defaultdict
OTR='/home/claude/otr'; S='/tmp/claude-0/-home-claude/c86972de-12b7-563c-9738-b8020d1cd326/scratchpad'
sys.path.insert(0,OTR+'/scripts')
from geo_lib import summarize, YEARS
streets={s.lower() for s in sys.argv[1:]}
rows=[]
for f in sorted(glob.glob(OTR+'/data/otr_addresses_*.csv')):
    for r in csv.DictReader(open(f)):
        if r['street'].lower() in streets: rows.append(r)
print('rows on',streets,len(rows))
tmp='/tmp/refresh_addr.csv'
w=csv.DictWriter(open(tmp,'w',newline=''),fieldnames=rows[0].keys()); w.writeheader(); w.writerows(rows)
G=S+'/grf/CincinnatiOH'
subprocess.run(['python3',OTR+'/scripts/merge_ipums.py',tmp,G,S+'/ipums_raw/usa_combined_1900_1940.dat',OTR+'/data/usa_00009.do','/tmp/refresh_9.csv'],check=True,capture_output=True)
subprocess.run(['python3',OTR+'/scripts/merge_ipums.py',tmp,G,S+'/ipums_raw/usa_00011.dat',OTR+'/data/usa_00011.do','/tmp/refresh_11.csv'],check=True,capture_output=True)
ip11={(r['year'],r['histid'],r['pernum']):r for r in csv.DictReader(open('/tmp/refresh_11.csv'))}
by=defaultdict(list)
for r in csv.DictReader(open('/tmp/refresh_9.csv')):
    q=ip11.get((r['year'],r['histid'],r['pernum']),{})
    for c in ('occ1950','ind1950','occscore'): r[c]=q.get(c,'')
    by[(r['sheet'],r['block_id'],r['address'],r['year'])].append(r)
D=json.load(open(OTR+'/otr_geo_data.json'))
before=after=0
for a in D['addresses']:
    if a['street'].lower() not in streets: continue
    if a.get('census_by_year'): before+=1
    cy={yr:summarize(by[(a['sheet'],a['block_id'],a['address'],yr)]) for yr in YEARS if by.get((a['sheet'],a['block_id'],a['address'],yr))}
    if cy: a['census_by_year']=cy; after+=1
    else: a.pop('census_by_year',None)
print('matched addresses before',before,'after',after)
json.dump(D,open(OTR+'/otr_geo_data.json','w'),separators=(',',':'))
