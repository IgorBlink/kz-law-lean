import KzLaw.Kernel.Basic

namespace KzLaw.Acts.Z950002688_
open KzLaw

/-- Статья 1. Статус Правительства Республики Казахстан -/
noncomputable def «a1» : Art := ⟨"Z950002688_", "1", .inForce, []⟩
/-- Статья 2. Правовая основа деятельности Правительства Республики -/
noncomputable def «a2» : Art := ⟨"Z950002688_", "2", .inForce, []⟩
/-- Статья 3. Образование, структура и состав Правительства Республики Казахстан -/
noncomputable def «a3» : Art := ⟨"Z950002688_", "3", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 3-1. Присяга члена Правительства Республики Казахстан -/
noncomputable def «a3-1» : Art := ⟨"Z950002688_", "3-1", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 4. Срок полномочий Правительства Республики -/
noncomputable def «a4» : Art := ⟨"Z950002688_", "4", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 5. Отставка Правительства Республики -/
noncomputable def «a5» : Art := ⟨"Z950002688_", "5", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 6. Прекращение полномочий Правительства Республики по инициативе Президента Республики -/
noncomputable def «a6» : Art := ⟨"Z950002688_", "6", .inForce, [("1", .inForce), ("2", .inForce), ("2-1", .inForce)]⟩
/-- Статья 7.  -/
noncomputable def «a7» : Art := ⟨"Z950002688_", "7", .excluded, []⟩
/-- Статья 8. Ограничения, связанные с нахождением в составе Правительства Республики -/
noncomputable def «a8» : Art := ⟨"Z950002688_", "8", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce)]⟩
/-- Статья 9. Компетенция Правительства Республики -/
noncomputable def «a9» : Art := ⟨"Z950002688_", "9", .inForce, [("0/1", .inForce), ("0/2", .excluded), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/5-1", .inForce), ("0/5-2", .inForce), ("0/5-3", .inForce), ("0/6", .inForce), ("0/7", .excluded), ("0/8", .inForce), ("0/9", .inForce), ("0/10", .inForce), ("0/10-1", .inForce), ("0/11", .inForce), ("0/12", .inForce), ("0/13", .inForce), ("0/14", .inForce), ("0/15", .inForce), ("0/16", .inForce)]⟩
/-- Статья 10. Акты Правительства Республики -/
noncomputable def «a10» : Art := ⟨"Z950002688_", "10", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5-1", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 11. Подотчетность и ответственность Правительства Республики -/
noncomputable def «a11» : Art := ⟨"Z950002688_", "11", .inForce, [("1", .inForce), ("2", .inForce), ("3", .excluded), ("4", .inForce)]⟩
/-- Статья 12. Отношения с Президентом Республики -/
noncomputable def «a12» : Art := ⟨"Z950002688_", "12", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .excluded), ("3", .excluded)]⟩
/-- Статья 13. Отношения с Парламентом Республики -/
noncomputable def «a13» : Art := ⟨"Z950002688_", "13", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce)]⟩
/-- Статья 14. Отношения с министерствами -/
noncomputable def «a14» : Art := ⟨"Z950002688_", "14", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce)]⟩
/-- Статья 15.  -/
noncomputable def «a15» : Art := ⟨"Z950002688_", "15", .excluded, []⟩
/-- Статья 16. Отношения с местными исполнительными органами -/
noncomputable def «a16» : Art := ⟨"Z950002688_", "16", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce)]⟩
/-- Статья 17. Отношения Правительства Республики с иными государственными органами, финансируемыми из республиканского бюджета -/
noncomputable def «a17» : Art := ⟨"Z950002688_", "17", .inForce, []⟩
/-- Статья 18. Заседания Правительства Республики -/
noncomputable def «a18» : Art := ⟨"Z950002688_", "18", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 19. Премьер-Министр Республики -/
noncomputable def «a19» : Art := ⟨"Z950002688_", "19", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("2", .inForce)]⟩
/-- Статья 20. Заместители Премьер-Министра и иные члены Правительства Республики -/
noncomputable def «a20» : Art := ⟨"Z950002688_", "20", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("3", .inForce)]⟩
/-- Статья 21. (Статья 21 исключена - Конституционным законом РК от 6 мая 1999 г. N 379) -/
noncomputable def «a21» : Art := ⟨"Z950002688_", "21", .excluded, []⟩
/-- Статья 21-1. Ответственный секретарь министерства -/
noncomputable def «a21-1» : Art := ⟨"Z950002688_", "21-1", .excluded, []⟩
/-- Статья 22. Министерство Республики -/
noncomputable def «a22» : Art := ⟨"Z950002688_", "22", .inForce, [("1", .inForce), ("2", .inForce), ("2-1", .inForce), ("2-2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 23. Центральный исполнительный орган, не входящий в состав Правительства -/
noncomputable def «a23» : Art := ⟨"Z950002688_", "23", .excluded, []⟩
/-- Статья 24. Ведомство центрального исполнительного органа -/
noncomputable def «a24» : Art := ⟨"Z950002688_", "24", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 25. Информационно-аналитическое и организационно-правовое обеспечение деятельности Премьер-Министра и Правительства Республи -/
noncomputable def «a25» : Art := ⟨"Z950002688_", "25", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 26. Консультативно-совещательные органы при Правительстве Республики -/
noncomputable def «a26» : Art := ⟨"Z950002688_", "26", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 27. Порядок вступления в силу настоящего Конституционного закона -/
noncomputable def «a27» : Art := ⟨"Z950002688_", "27", .inForce, []⟩

end KzLaw.Acts.Z950002688_
