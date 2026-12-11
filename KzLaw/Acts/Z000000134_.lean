import KzLaw.Acts.Z000000134_.S0

/-! Об амнистии в связи с десятой годовщиной принятия Декларации о государственном суверенитете Республики Казахстан (law, 2000-12-29); consolidated text as captured 2020-02-18:
https://web.archive.org/web/20200218090124/https://adilet.zan.kz/rus/docs/Z000000134_ -/

namespace KzLaw.Acts.Z000000134_
open KzLaw

noncomputable def act : Act := ⟨"Z000000134_", .inForce, [KzLaw.Acts.Z000000134_.«a1», KzLaw.Acts.Z000000134_.«a2», KzLaw.Acts.Z000000134_.«a3», KzLaw.Acts.Z000000134_.«a4», KzLaw.Acts.Z000000134_.«a5», KzLaw.Acts.Z000000134_.«a6», KzLaw.Acts.Z000000134_.«a7», KzLaw.Acts.Z000000134_.«a8», KzLaw.Acts.Z000000134_.«a9», KzLaw.Acts.Z000000134_.«a10», KzLaw.Acts.Z000000134_.«a11», KzLaw.Acts.Z000000134_.«a12», KzLaw.Acts.Z000000134_.«a13», KzLaw.Acts.Z000000134_.«a14», KzLaw.Acts.Z000000134_.«a15», KzLaw.Acts.Z000000134_.«a16», KzLaw.Acts.Z000000134_.«a17», KzLaw.Acts.Z000000134_.«a18», KzLaw.Acts.Z000000134_.«a19», KzLaw.Acts.Z000000134_.«a20», KzLaw.Acts.Z000000134_.«a21», KzLaw.Acts.Z000000134_.«a22», KzLaw.Acts.Z000000134_.«a23», KzLaw.Acts.Z000000134_.«a24», KzLaw.Acts.Z000000134_.«a25»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z000000134_
