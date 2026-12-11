import KzLaw.Acts.Z090000155_.S0

/-! О товарных биржах (law, 2009-05-04); consolidated text as captured 2026-01-16:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2026-04/segments/1768220469271.12/warc/CC-MAIN-20260116015924-20260116045924-00491.warc.gz -/

namespace KzLaw.Acts.Z090000155_
open KzLaw

noncomputable def act : Act := ⟨"Z090000155_", .inForce, [KzLaw.Acts.Z090000155_.«a1», KzLaw.Acts.Z090000155_.«a2», KzLaw.Acts.Z090000155_.«a2-1», KzLaw.Acts.Z090000155_.«a3», KzLaw.Acts.Z090000155_.«a4», KzLaw.Acts.Z090000155_.«a4-1», KzLaw.Acts.Z090000155_.«a4-2», KzLaw.Acts.Z090000155_.«a4-3», KzLaw.Acts.Z090000155_.«a5», KzLaw.Acts.Z090000155_.«a6», KzLaw.Acts.Z090000155_.«a6-1», KzLaw.Acts.Z090000155_.«a7», KzLaw.Acts.Z090000155_.«a8», KzLaw.Acts.Z090000155_.«a9», KzLaw.Acts.Z090000155_.«a10», KzLaw.Acts.Z090000155_.«a11», KzLaw.Acts.Z090000155_.«a12», KzLaw.Acts.Z090000155_.«a13», KzLaw.Acts.Z090000155_.«a13-1», KzLaw.Acts.Z090000155_.«a13-2», KzLaw.Acts.Z090000155_.«a13-3», KzLaw.Acts.Z090000155_.«a14», KzLaw.Acts.Z090000155_.«a15», KzLaw.Acts.Z090000155_.«a15-1», KzLaw.Acts.Z090000155_.«a16», KzLaw.Acts.Z090000155_.«a16-1», KzLaw.Acts.Z090000155_.«a17», KzLaw.Acts.Z090000155_.«a18», KzLaw.Acts.Z090000155_.«a18-1», KzLaw.Acts.Z090000155_.«a19», KzLaw.Acts.Z090000155_.«a19-1», KzLaw.Acts.Z090000155_.«a20», KzLaw.Acts.Z090000155_.«a21», KzLaw.Acts.Z090000155_.«a21-1», KzLaw.Acts.Z090000155_.«a22», KzLaw.Acts.Z090000155_.«a23», KzLaw.Acts.Z090000155_.«a24», KzLaw.Acts.Z090000155_.«a25», KzLaw.Acts.Z090000155_.«a26», KzLaw.Acts.Z090000155_.«a27», KzLaw.Acts.Z090000155_.«a28», KzLaw.Acts.Z090000155_.«a29», KzLaw.Acts.Z090000155_.«a30», KzLaw.Acts.Z090000155_.«a31»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z090000155_
