"""Bundle the English viewer with exact CSP hashes for offline use."""
from pathlib import Path
import hashlib,base64,re,sys

def integrity(text):
    return "'sha256-"+base64.b64encode(hashlib.sha256(text.encode()).digest()).decode()+"'"

def assemble():
    root=Path(__file__).resolve().parents[1]/'docs'
    page=(root/'index.html').read_text()
    css=(root/'english.css').read_text()
    scripts=[]
    for name in re.findall(r'<script defer src="([a-z.-]+)"></script>',page):
        assert '/' not in name and name.endswith('.js')
        body=(root/name).read_text()
        if '</script' in body.lower():raise ValueError(name)
        scripts.append(body)
        page=page.replace(f'<script defer src="{name}"></script>','')
    assert len(scripts)==5
    page=page.replace('<link rel="stylesheet" href="english.css">','<style>'+css+'</style>')
    page=page.replace("script-src 'self'; style-src 'self'","script-src "+' '.join(map(integrity,scripts))+"; style-src "+integrity(css))
    page=page.replace('<a class="language" href="ru.html" lang="ru" title="Original Russian viewer">RU</a>','')
    return page.replace('</body>',''.join('<script>'+js+'</script>' for js in scripts)+'</body>')

if __name__=='__main__':
    dest=Path(sys.argv[1])
    if dest.exists() and dest.resolve().parent==Path('docs').resolve():raise ValueError('Choose a separate output file')
    dest.write_text(assemble())
    print(dest.name,dest.stat().st_size)
