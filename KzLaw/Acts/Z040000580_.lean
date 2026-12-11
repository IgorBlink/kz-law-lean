import KzLaw.Acts.Z040000580_.S0

/-! Об обязательном страховании гражданско-правовой ответственности владельцев объектов, деятельность которых связана с опасностью причинения вреда третьим лицам (law, 2004-07-07); consolidated text as captured 2025-12-12:
https://data.commoncrawl.org/crawl-data/CC-MAIN-2025-51/segments/1764871307640.68/warc/CC-MAIN-20251212022224-20251212052224-00491.warc.gz -/

namespace KzLaw.Acts.Z040000580_
open KzLaw

noncomputable def act : Act := ⟨"Z040000580_", .inForce, [KzLaw.Acts.Z040000580_.«a1», KzLaw.Acts.Z040000580_.«a2», KzLaw.Acts.Z040000580_.«a3», KzLaw.Acts.Z040000580_.«a4», KzLaw.Acts.Z040000580_.«a4-1», KzLaw.Acts.Z040000580_.«a5», KzLaw.Acts.Z040000580_.«a6», KzLaw.Acts.Z040000580_.«a7», KzLaw.Acts.Z040000580_.«a7-1», KzLaw.Acts.Z040000580_.«a8», KzLaw.Acts.Z040000580_.«a8-1», KzLaw.Acts.Z040000580_.«a9», KzLaw.Acts.Z040000580_.«a10», KzLaw.Acts.Z040000580_.«a11», KzLaw.Acts.Z040000580_.«a12», KzLaw.Acts.Z040000580_.«a13», KzLaw.Acts.Z040000580_.«a14», KzLaw.Acts.Z040000580_.«a15», KzLaw.Acts.Z040000580_.«a16», KzLaw.Acts.Z040000580_.«a17», KzLaw.Acts.Z040000580_.«a18», KzLaw.Acts.Z040000580_.«a19», KzLaw.Acts.Z040000580_.«a20», KzLaw.Acts.Z040000580_.«a21», KzLaw.Acts.Z040000580_.«a21-1», KzLaw.Acts.Z040000580_.«a22», KzLaw.Acts.Z040000580_.«a23»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z040000580_
