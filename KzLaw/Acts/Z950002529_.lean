import KzLaw.Acts.Z950002529_.S0

/-! О Парламенте Республики Казахстан и статусе его депутатов (constitutional-law, 1995-10-16); consolidated text as captured 2025-09-09:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-38/segments/1757047533070.38/warc/CC-MAIN-20250909213706-20250910003706-00686.warc.gz -/

namespace KzLaw.Acts.Z950002529_
open KzLaw

noncomputable def act : Act := ⟨"Z950002529_", .inForce, [KzLaw.Acts.Z950002529_.«a1», KzLaw.Acts.Z950002529_.«a2», KzLaw.Acts.Z950002529_.«a3», KzLaw.Acts.Z950002529_.«a4», KzLaw.Acts.Z950002529_.«a5», KzLaw.Acts.Z950002529_.«a6», KzLaw.Acts.Z950002529_.«a7», KzLaw.Acts.Z950002529_.«a8», KzLaw.Acts.Z950002529_.«a9», KzLaw.Acts.Z950002529_.«a10», KzLaw.Acts.Z950002529_.«a11», KzLaw.Acts.Z950002529_.«a11-1», KzLaw.Acts.Z950002529_.«a12», KzLaw.Acts.Z950002529_.«a13», KzLaw.Acts.Z950002529_.«a14», KzLaw.Acts.Z950002529_.«a15», KzLaw.Acts.Z950002529_.«a16», KzLaw.Acts.Z950002529_.«a17», KzLaw.Acts.Z950002529_.«a18», KzLaw.Acts.Z950002529_.«a19», KzLaw.Acts.Z950002529_.«a20», KzLaw.Acts.Z950002529_.«a21», KzLaw.Acts.Z950002529_.«a22», KzLaw.Acts.Z950002529_.«a22-1», KzLaw.Acts.Z950002529_.«a23», KzLaw.Acts.Z950002529_.«a23-1», KzLaw.Acts.Z950002529_.«a24», KzLaw.Acts.Z950002529_.«a25», KzLaw.Acts.Z950002529_.«a26», KzLaw.Acts.Z950002529_.«a27», KzLaw.Acts.Z950002529_.«a28», KzLaw.Acts.Z950002529_.«a29», KzLaw.Acts.Z950002529_.«a30», KzLaw.Acts.Z950002529_.«a31», KzLaw.Acts.Z950002529_.«a32», KzLaw.Acts.Z950002529_.«a33», KzLaw.Acts.Z950002529_.«a34», KzLaw.Acts.Z950002529_.«a34-1», KzLaw.Acts.Z950002529_.«a35», KzLaw.Acts.Z950002529_.«a36», KzLaw.Acts.Z950002529_.«a37», KzLaw.Acts.Z950002529_.«a38», KzLaw.Acts.Z950002529_.«a39», KzLaw.Acts.Z950002529_.«a40»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z950002529_
