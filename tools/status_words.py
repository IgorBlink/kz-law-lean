"""Editorial exclusions at the start of the text of a numbered unit.
A compressed range carries one printed location. Never synthesize the
missing intermediate numbers, or treat 'исключение' as 'исключен'."""
import re
MARK=r'(?:[-–—]\s*\d+(?:-\d+)*[.)]\s*)?(?:\(\s*)?(?:и\w{0,4}ключ[её]н[аоы]?(?=\b|законом)|утратил[аио]?\s+силу|действовал)'
GONE=re.compile(r'^\s*'+MARK,re.I)
FOOT_UNIT=re.compile(r'^\d+(?:-\d+)*[.)]\s*'+MARK,re.I)

def removal(text,n):
    """Corroborate the heading of an otherwise empty article.
    Never infer repeal from whitespace or borrow a different article's note."""
    note=re.sub(r'^Сноска\s*\.\s*','',text.strip(),flags=re.I)
    k=re.escape(n)
    lead=r'[СC]тать[яю]?(?:\s+'+k+r')?'
    gone=r'исключена\s*[-–—]?\s*(?:Конституционным\s+)?[Зз]аконом\b'
    if re.match(r'^\(?\s*Статьи\s+'+k+r'\s*[-–]\s*\d+\s+исключены\s*[-–]?\s*законом\b',note,re.I):
        return 'rangeStart'
    if re.match(r'^\(Исключена\s*[-–]\s*от\s+\d+\s+\w+\s+\d{4}\s+года\s+N\b',note,re.I):
        return 'direct'
    if re.match(r'^\(?\s*(?:'+lead+r'\s+(?:(?:в|[-–])\s+)?)?'+gone,note,re.I):
        return 'direct'
    if re.search(r'\('+gone,note,re.I) and not re.search(r'\b(?:пункт|часть|подпункт|абзац)\b',note,re.I):
        return 'title'
    if re.search(r';\s*(?:статья\s+)?'+gone,note,re.I) and re.search(
        r'\b(?:[сc]тать(?:ей|ёй|ю|я|е)|в\s+статью)\s+'+k+r'(?=[\s.,;]|$)',note,re.I):
        return 'history'
    return None
