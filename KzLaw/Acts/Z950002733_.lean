import KzLaw.Acts.Z950002733_.S0

/-! О Президенте Республики Казахстан (constitutional-law, 1995-12-26); consolidated text as captured 2026-03-15:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-12/segments/1772687552035.91/warc/CC-MAIN-20260315193729-20260315223729-00043.warc.gz -/

namespace KzLaw.Acts.Z950002733_
open KzLaw

noncomputable def act : Act := ⟨"Z950002733_", .inForce, [KzLaw.Acts.Z950002733_.«a1», KzLaw.Acts.Z950002733_.«a2», KzLaw.Acts.Z950002733_.«a3», KzLaw.Acts.Z950002733_.«a4», KzLaw.Acts.Z950002733_.«a5», KzLaw.Acts.Z950002733_.«a6», KzLaw.Acts.Z950002733_.«a7», KzLaw.Acts.Z950002733_.«a8», KzLaw.Acts.Z950002733_.«a9», KzLaw.Acts.Z950002733_.«a10», KzLaw.Acts.Z950002733_.«a11», KzLaw.Acts.Z950002733_.«a12», KzLaw.Acts.Z950002733_.«a13», KzLaw.Acts.Z950002733_.«a14», KzLaw.Acts.Z950002733_.«a15», KzLaw.Acts.Z950002733_.«a16», KzLaw.Acts.Z950002733_.«a17», KzLaw.Acts.Z950002733_.«a17-1», KzLaw.Acts.Z950002733_.«a18», KzLaw.Acts.Z950002733_.«a19», KzLaw.Acts.Z950002733_.«a20», KzLaw.Acts.Z950002733_.«a21», KzLaw.Acts.Z950002733_.«a22», KzLaw.Acts.Z950002733_.«a23», KzLaw.Acts.Z950002733_.«a24», KzLaw.Acts.Z950002733_.«a25», KzLaw.Acts.Z950002733_.«a26», KzLaw.Acts.Z950002733_.«a27», KzLaw.Acts.Z950002733_.«a28», KzLaw.Acts.Z950002733_.«a29», KzLaw.Acts.Z950002733_.«a30», KzLaw.Acts.Z950002733_.«a31», KzLaw.Acts.Z950002733_.«a32», KzLaw.Acts.Z950002733_.«a33», KzLaw.Acts.Z950002733_.«a34», KzLaw.Acts.Z950002733_.«a35», KzLaw.Acts.Z950002733_.«a36», KzLaw.Acts.Z950002733_.«a37», KzLaw.Acts.Z950002733_.«a38»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z950002733_
