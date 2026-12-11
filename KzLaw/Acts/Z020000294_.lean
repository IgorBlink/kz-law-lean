import KzLaw.Acts.Z020000294_.S0

/-! Об амнистии в связи с десятилетием независимости Республики Казахстан (law, 2002-02-19); consolidated text as captured 2019-10-29:
https://web.archive.org/web/20191029001633/https://adilet.zan.kz/rus/docs/Z020000294_ -/

namespace KzLaw.Acts.Z020000294_
open KzLaw

noncomputable def act : Act := ⟨"Z020000294_", .inForce, [KzLaw.Acts.Z020000294_.«a1», KzLaw.Acts.Z020000294_.«a2», KzLaw.Acts.Z020000294_.«a3», KzLaw.Acts.Z020000294_.«a4», KzLaw.Acts.Z020000294_.«a5», KzLaw.Acts.Z020000294_.«a6», KzLaw.Acts.Z020000294_.«a7», KzLaw.Acts.Z020000294_.«a8», KzLaw.Acts.Z020000294_.«a9», KzLaw.Acts.Z020000294_.«a10», KzLaw.Acts.Z020000294_.«a11», KzLaw.Acts.Z020000294_.«a12», KzLaw.Acts.Z020000294_.«a13», KzLaw.Acts.Z020000294_.«a14», KzLaw.Acts.Z020000294_.«a15», KzLaw.Acts.Z020000294_.«a16», KzLaw.Acts.Z020000294_.«a17», KzLaw.Acts.Z020000294_.«a18», KzLaw.Acts.Z020000294_.«a19», KzLaw.Acts.Z020000294_.«a20», KzLaw.Acts.Z020000294_.«a21», KzLaw.Acts.Z020000294_.«a22», KzLaw.Acts.Z020000294_.«a23», KzLaw.Acts.Z020000294_.«a24», KzLaw.Acts.Z020000294_.«a25», KzLaw.Acts.Z020000294_.«a26», KzLaw.Acts.Z020000294_.«a27», KzLaw.Acts.Z020000294_.«a28»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z020000294_
