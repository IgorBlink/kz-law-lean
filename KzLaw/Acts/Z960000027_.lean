import KzLaw.Acts.Z960000027_.S0

/-! Об амнистии в связи с первой годовщиной новой Конституции Республики Казахстан (law, 1996-07-15); consolidated text as captured 2022-01-27:
https://web.archive.org/web/20220127071136/https://adilet.zan.kz/rus/docs/Z960000027_ -/

namespace KzLaw.Acts.Z960000027_
open KzLaw

noncomputable def act : Act := ⟨"Z960000027_", .inForce, [KzLaw.Acts.Z960000027_.«a1», KzLaw.Acts.Z960000027_.«a2», KzLaw.Acts.Z960000027_.«a3», KzLaw.Acts.Z960000027_.«a4», KzLaw.Acts.Z960000027_.«a5», KzLaw.Acts.Z960000027_.«a6», KzLaw.Acts.Z960000027_.«a7», KzLaw.Acts.Z960000027_.«a8», KzLaw.Acts.Z960000027_.«a9», KzLaw.Acts.Z960000027_.«a10», KzLaw.Acts.Z960000027_.«a11», KzLaw.Acts.Z960000027_.«a12», KzLaw.Acts.Z960000027_.«a13», KzLaw.Acts.Z960000027_.«a14», KzLaw.Acts.Z960000027_.«a15», KzLaw.Acts.Z960000027_.«a16», KzLaw.Acts.Z960000027_.«a17», KzLaw.Acts.Z960000027_.«a18», KzLaw.Acts.Z960000027_.«a19», KzLaw.Acts.Z960000027_.«a20», KzLaw.Acts.Z960000027_.«a21», KzLaw.Acts.Z960000027_.«a22», KzLaw.Acts.Z960000027_.«a23», KzLaw.Acts.Z960000027_.«a24», KzLaw.Acts.Z960000027_.«a25», KzLaw.Acts.Z960000027_.«a26», KzLaw.Acts.Z960000027_.«a27», KzLaw.Acts.Z960000027_.«a28», KzLaw.Acts.Z960000027_.«a29», KzLaw.Acts.Z960000027_.«a30», KzLaw.Acts.Z960000027_.«a31», KzLaw.Acts.Z960000027_.«a32», KzLaw.Acts.Z960000027_.«a33», KzLaw.Acts.Z960000027_.«a34», KzLaw.Acts.Z960000027_.«a35», KzLaw.Acts.Z960000027_.«a36», KzLaw.Acts.Z960000027_.«a37», KzLaw.Acts.Z960000027_.«a38», KzLaw.Acts.Z960000027_.«a39», KzLaw.Acts.Z960000027_.«a40», KzLaw.Acts.Z960000027_.«a41», KzLaw.Acts.Z960000027_.«a42», KzLaw.Acts.Z960000027_.«a43», KzLaw.Acts.Z960000027_.«a44», KzLaw.Acts.Z960000027_.«a45»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z960000027_
