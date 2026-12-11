import KzLaw.Acts.Z1400000213.S0

/-! Об амнистии граждан Республики Казахстан, оралманов и лиц, имеющих вид на жительство в Республике Казахстан, в связи с легализацией ими имущества (law, 2014-06-30); consolidated text as captured 2025-07-15:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-30/segments/1751905934153.72/warc/CC-MAIN-20250715152326-20250715182326-00867.warc.gz -/

namespace KzLaw.Acts.Z1400000213
open KzLaw

noncomputable def act : Act := ⟨"Z1400000213", .inForce, [KzLaw.Acts.Z1400000213.«a1», KzLaw.Acts.Z1400000213.«a2», KzLaw.Acts.Z1400000213.«a3», KzLaw.Acts.Z1400000213.«a4», KzLaw.Acts.Z1400000213.«a5», KzLaw.Acts.Z1400000213.«a6», KzLaw.Acts.Z1400000213.«a7», KzLaw.Acts.Z1400000213.«a8», KzLaw.Acts.Z1400000213.«a9», KzLaw.Acts.Z1400000213.«a10», KzLaw.Acts.Z1400000213.«a10-1», KzLaw.Acts.Z1400000213.«a11», KzLaw.Acts.Z1400000213.«a12», KzLaw.Acts.Z1400000213.«a13», KzLaw.Acts.Z1400000213.«a14», KzLaw.Acts.Z1400000213.«a14-1», KzLaw.Acts.Z1400000213.«a15», KzLaw.Acts.Z1400000213.«a16», KzLaw.Acts.Z1400000213.«a17», KzLaw.Acts.Z1400000213.«a17-1», KzLaw.Acts.Z1400000213.«a18», KzLaw.Acts.Z1400000213.«aannex1», KzLaw.Acts.Z1400000213.«aannex2»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z1400000213
