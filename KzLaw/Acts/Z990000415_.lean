import KzLaw.Acts.Z990000415_.S0

/-! Об амнистии в связи с Годом единства и преемственности поколений (law, 1999-07-13); consolidated text as captured 2025-11-28:
https://web.archive.org/web/20251128021224/https://adilet.zan.kz/rus/docs/Z990000415_ -/

namespace KzLaw.Acts.Z990000415_
open KzLaw

noncomputable def act : Act := ⟨"Z990000415_", .inForce, [KzLaw.Acts.Z990000415_.«a1», KzLaw.Acts.Z990000415_.«a2», KzLaw.Acts.Z990000415_.«a3», KzLaw.Acts.Z990000415_.«a4», KzLaw.Acts.Z990000415_.«a5», KzLaw.Acts.Z990000415_.«a6», KzLaw.Acts.Z990000415_.«a7», KzLaw.Acts.Z990000415_.«a8», KzLaw.Acts.Z990000415_.«a9», KzLaw.Acts.Z990000415_.«a10», KzLaw.Acts.Z990000415_.«a11», KzLaw.Acts.Z990000415_.«a12», KzLaw.Acts.Z990000415_.«a13», KzLaw.Acts.Z990000415_.«a14», KzLaw.Acts.Z990000415_.«a15», KzLaw.Acts.Z990000415_.«a16», KzLaw.Acts.Z990000415_.«a17», KzLaw.Acts.Z990000415_.«a18», KzLaw.Acts.Z990000415_.«a19», KzLaw.Acts.Z990000415_.«a20», KzLaw.Acts.Z990000415_.«a21», KzLaw.Acts.Z990000415_.«a22», KzLaw.Acts.Z990000415_.«a23», KzLaw.Acts.Z990000415_.«a24», KzLaw.Acts.Z990000415_.«a25», KzLaw.Acts.Z990000415_.«a26», KzLaw.Acts.Z990000415_.«a27», KzLaw.Acts.Z990000415_.«a28», KzLaw.Acts.Z990000415_.«a29», KzLaw.Acts.Z990000415_.«a30», KzLaw.Acts.Z990000415_.«a31», KzLaw.Acts.Z990000415_.«a32», KzLaw.Acts.Z990000415_.«a33», KzLaw.Acts.Z990000415_.«a34», KzLaw.Acts.Z990000415_.«a35», KzLaw.Acts.Z990000415_.«a36», KzLaw.Acts.Z990000415_.«a37», KzLaw.Acts.Z990000415_.«a38»]⟩

/-- Every article of the act belongs to it. -/
theorem own : act.own = true := by decide +kernel

end KzLaw.Acts.Z990000415_
