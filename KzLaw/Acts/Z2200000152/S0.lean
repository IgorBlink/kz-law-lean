import KzLaw.Kernel.Basic

namespace KzLaw.Acts.Z2200000152
open KzLaw

/-- Статья 1. Лица, в отношении которых применяется амнистия -/
noncomputable def «a1» : Art := ⟨"Z2200000152", "1", .inForce, []⟩
/-- Статья 2. Лица, в отношении которых не применяется амнистия -/
noncomputable def «a2» : Art := ⟨"Z2200000152", "2", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/6", .inForce), ("0/7", .inForce), ("0/8", .inForce)]⟩
/-- Статья 3. Условия, порядок применения амнистии и меры по реализации настоящего Закона -/
noncomputable def «a3» : Art := ⟨"Z2200000152", "3", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 4. Порядок введения в действие настоящего Закона -/
noncomputable def «a4» : Art := ⟨"Z2200000152", "4", .inForce, []⟩

end KzLaw.Acts.Z2200000152
