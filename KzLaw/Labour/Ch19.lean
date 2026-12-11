import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 19. Аттестация, рабочие места и медицинские осмотры (статьи 183-185) -/

noncomputable section
namespace KzLaw.Labour.Ch19
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

namespace Attestation
abbrev repsRefused := 0
def q : Question := { about := "провести аттестацию производственных объектов", measures := ["представители работников отказались участвовать в комиссии"], provs := [
  rd «a183» "1" .always must "Производственные объекты подлежат обязательной периодической аттестации",
  rd «a183» "6" (yes repsRefused) must "Отказ представителей работников от участия ... не является основанием для непроведения аттестации"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Attestation

namespace Results
def q : Question := { about := "календарных дней на отправку результатов аттестации в орган по труду", measures := [], provs := [
  rd «a183» "7" .always (.atMost 10) "в течение десяти календарных дней направляет сведения о результатах"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Results

namespace Coordinator
abbrev orgs := 0
def q : Question := { about := "генеральный подрядчик координирует охрану труда на стройплощадке", measures := ["организаций работают одновременно"], provs := [
  rd «a184» "6" (ge orgs 2) must "общую координацию работ ... осуществляет генеральный подрядчик"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Coordinator

namespace Preshift
abbrev hazard := 0
def q : Question := { about := "работник проходит предсменное медицинское освидетельствование", measures := ["работа с повышенной опасностью, машинами и механизмами (профессия из списка)"], provs := [
  rd «a185» "2" (yes hazard) must "должны проходить предсменное медицинское освидетельствование"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Preshift

def questions : List Question := [Attestation.q, Results.q, Coordinator.q, Preshift.q]

def skipped : List (String × String) := []

end KzLaw.Labour.Ch19
end
