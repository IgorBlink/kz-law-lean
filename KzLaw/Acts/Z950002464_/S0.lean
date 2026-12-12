import KzLaw.Kernel.Basic

namespace KzLaw.Acts.Z950002464_
open KzLaw

/-- Статья 1. Отношения, регулируемые настоящим Конституционным законом -/
noncomputable def «a1» : Art := ⟨"Z950002464_", "1", .inForce, []⟩
/-- Статья 2. Свобода выборов -/
noncomputable def «a2» : Art := ⟨"Z950002464_", "2", .inForce, []⟩
/-- Статья 3. Принципы избирательного права -/
noncomputable def «a3» : Art := ⟨"Z950002464_", "3", .inForce, [("1", .inForce), ("2", .excluded), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 4. Всеобщее избирательное право -/
noncomputable def «a4» : Art := ⟨"Z950002464_", "4", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce)]⟩
/-- Статья 5. Равное избирательное право -/
noncomputable def «a5» : Art := ⟨"Z950002464_", "5", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 6. Прямое избирательное право -/
noncomputable def «a6» : Art := ⟨"Z950002464_", "6", .inForce, []⟩
/-- Статья 7. Косвенное избирательное право -/
noncomputable def «a7» : Art := ⟨"Z950002464_", "7", .excluded, []⟩
/-- Статья 8. Тайное голосование -/
noncomputable def «a8» : Art := ⟨"Z950002464_", "8", .inForce, []⟩
/-- Статья 9. Избирательные системы -/
noncomputable def «a9» : Art := ⟨"Z950002464_", "9", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 10. Избирательные органы, их система и срок полномочий -/
noncomputable def «a10» : Art := ⟨"Z950002464_", "10", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/2-1", .inForce), ("2/3", .excluded), ("2/4", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
/-- Статья 11. Центральная избирательная комиссия Республики Казахстан -/
noncomputable def «a11» : Art := ⟨"Z950002464_", "11", .inForce, [("1", .inForce), ("2", .inForce), ("3", .excluded), ("4", .inForce), ("4-1", .inForce), ("5", .inForce)]⟩
/-- Статья 12. Полномочия Центральной избирательной комиссии Республики Казахстан -/
noncomputable def «a12» : Art := ⟨"Z950002464_", "12", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/2-1", .inForce), ("0/2-2", .excluded), ("0/3", .excluded), ("0/3-1", .excluded), ("0/4", .inForce), ("0/5", .inForce), ("0/6", .inForce), ("0/6-1", .inForce), ("0/6-2", .inForce), ("0/7", .inForce), ("0/8", .inForce), ("0/9", .inForce), ("0/10", .inForce), ("0/10-1", .inForce), ("0/11", .inForce), ("0/12", .inForce), ("0/13", .excluded), ("0/14", .inForce), ("0/15", .inForce), ("0/16", .inForce), ("0/16-1", .inForce), ("0/16-2", .inForce), ("0/16-3", .inForce), ("0/16-4", .inForce), ("0/16-5", .inForce), ("0/16-6", .inForce), ("0/16-7", .inForce), ("0/16-8", .inForce), ("0/16-9", .inForce), ("0/16-10", .inForce), ("0/16-11", .inForce), ("0/16-12", .inForce), ("0/16-13", .inForce), ("0/17", .inForce)]⟩
/-- Статья 13. Территориальные избирательные комиссии -/
noncomputable def «a13» : Art := ⟨"Z950002464_", "13", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .excluded), ("4", .inForce)]⟩
/-- Статья 14. Полномочия территориальной избирательной комиссии -/
noncomputable def «a14» : Art := ⟨"Z950002464_", "14", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/2-1", .inForce), ("0/2-2", .inForce), ("0/2-3", .inForce), ("0/3", .inForce), ("0/3-1", .inForce), ("0/4", .inForce), ("0/4-1", .inForce), ("0/5", .excluded), ("0/6", .inForce), ("0/6-1", .inForce), ("0/7", .inForce), ("0/8", .inForce), ("0/8-1", .inForce), ("0/9", .inForce), ("0/9-1", .inForce), ("0/10", .inForce), ("0/11", .inForce), ("0/11-1", .inForce), ("0/11-2", .inForce), ("0/11-3", .inForce), ("0/12", .inForce)]⟩
/-- Статья 15. Окружные избирательные комиссии -/
noncomputable def «a15» : Art := ⟨"Z950002464_", "15", .excluded, []⟩
/-- Статья 15-1. Окружные избирательные комиссии -/
noncomputable def «a15-1» : Art := ⟨"Z950002464_", "15-1", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 16. Полномочия окружной избирательной комиссии -/
noncomputable def «a16» : Art := ⟨"Z950002464_", "16", .excluded, []⟩
/-- Статья 16-1. Полномочия окружной избирательной комиссии -/
noncomputable def «a16-1» : Art := ⟨"Z950002464_", "16-1", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/6", .inForce), ("0/7", .inForce), ("0/8", .inForce), ("0/9", .inForce), ("0/10", .inForce), ("0/11", .inForce)]⟩
/-- Статья 17. Участковые избирательные комиссии -/
noncomputable def «a17» : Art := ⟨"Z950002464_", "17", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce)]⟩
/-- Статья 18. Полномочия участковых избирательных комиссий -/
noncomputable def «a18» : Art := ⟨"Z950002464_", "18", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/4-1", .inForce), ("0/5", .inForce), ("0/6", .inForce), ("0/7", .inForce), ("0/8", .inForce), ("0/9", .inForce), ("0/9-1", .inForce), ("0/10", .inForce)]⟩
/-- Статья 19. Статус члена избирательной комиссии -/
noncomputable def «a19» : Art := ⟨"Z950002464_", "19", .inForce, [("1", .inForce), ("2", .inForce), ("2-1", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("5/4", .inForce), ("5/5", .inForce), ("5/6", .inForce), ("5/7", .inForce), ("5/8", .inForce), ("5/9", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("6/3", .inForce), ("6/4", .inForce), ("6/5", .inForce), ("6/6", .inForce), ("6/7", .inForce), ("6-1", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)]⟩
/-- Статья 20. Организация деятельности избирательных комиссий и обжалование их действий. Гласность в деятельности избирательных комисс -/
noncomputable def «a20» : Art := ⟨"Z950002464_", "20", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("12/1", .inForce), ("12/2", .inForce), ("12/3", .inForce), ("12/4", .inForce)]⟩
/-- Статья 20-1. Наблюдатели политических партий, иных аккредитованных общественных объединений, некоммерческих организаций Республики Ка -/
noncomputable def «a20-1» : Art := ⟨"Z950002464_", "20-1", .inForce, [("1", .inForce), ("1-1", .inForce), ("1-1/1", .inForce), ("1-1/2", .inForce), ("1-1/1", .inForce), ("1-1/2", .inForce), ("1-1/3", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("2/8", .inForce), ("2/9", .inForce), ("2/10", .inForce), ("2/11", .inForce), ("2/12", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("3/6", .inForce), ("3/7", .inForce), ("3/8", .inForce), ("4", .inForce)]⟩
/-- Статья 20-2. Наблюдатели иностранных государств и международных организаций, представители иностранных средств массовой информации -/
noncomputable def «a20-2» : Art := ⟨"Z950002464_", "20-2", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("6/3", .inForce), ("6/4", .inForce), ("6/5", .inForce), ("6/6", .inForce), ("6/7", .inForce), ("7", .inForce), ("7/1", .inForce), ("7/2", .inForce), ("7/3", .inForce), ("7/4", .inForce), ("7/5", .inForce), ("7/6", .inForce), ("8", .inForce), ("9", .inForce)]⟩
/-- Статья 21. Избирательные округа и их система -/
noncomputable def «a21» : Art := ⟨"Z950002464_", "21", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 22. Образование и пересмотр границ избирательных округов -/
noncomputable def «a22» : Art := ⟨"Z950002464_", "22", .inForce, [("1", .inForce), ("2", .inForce), ("2-1", .inForce), ("3", .excluded)]⟩
/-- Статья 23. Образование избирательных участков -/
noncomputable def «a23» : Art := ⟨"Z950002464_", "23", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .excluded), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 24. Списки избирателей и порядок их составления -/
noncomputable def «a24» : Art := ⟨"Z950002464_", "24", .inForce, [("1", .inForce), ("2", .excluded), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .excluded), ("10", .inForce)]⟩
/-- Статья 25. Включение в списки избирателей -/
noncomputable def «a25» : Art := ⟨"Z950002464_", "25", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .excluded), ("3", .inForce)]⟩
/-- Статья 26. Ознакомление со списками избирателей -/
noncomputable def «a26» : Art := ⟨"Z950002464_", "26", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 26-1. Формирование списка избирателей для голосования -/
noncomputable def «a26-1» : Art := ⟨"Z950002464_", "26-1", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 27. Предвыборная агитация -/
noncomputable def «a27» : Art := ⟨"Z950002464_", "27", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("4/4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("6", .inForce), ("7", .inForce), ("7-1", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)]⟩
/-- Статья 28. Право на проведение предвыборной агитации -/
noncomputable def «a28» : Art := ⟨"Z950002464_", "28", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)]⟩
/-- Статья 29. Предвыборная программа кандидата, политической партии -/
noncomputable def «a29» : Art := ⟨"Z950002464_", "29", .inForce, []⟩
/-- Статья 30. Инициативные группы -/
noncomputable def «a30» : Art := ⟨"Z950002464_", "30", .excluded, []⟩
/-- Статья 31. Доверенные лица -/
noncomputable def «a31» : Art := ⟨"Z950002464_", "31", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 32. Прекращение предвыборной агитации -/
noncomputable def «a32» : Art := ⟨"Z950002464_", "32", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 33. Государственное финансирование выборов -/
noncomputable def «a33» : Art := ⟨"Z950002464_", "33", .inForce, [("1", .inForce), ("1-1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2-1", .inForce), ("2-1/1", .inForce), ("2-1/2", .inForce), ("2-1/3", .inForce), ("2-1/4", .inForce), ("2-1/5", .inForce), ("2-2", .inForce), ("3", .inForce), ("4", .excluded)]⟩
/-- Статья 34. Негосударственное финансирование выборов -/
noncomputable def «a34» : Art := ⟨"Z950002464_", "34", .inForce, [("1", .inForce), ("1-1", .inForce), ("2", .excluded), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)]⟩
/-- Статья 35. Финансирование избирательных мероприятий избирательными комиссиями -/
noncomputable def «a35» : Art := ⟨"Z950002464_", "35", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 36. Контроль за расходованием средств, выделенных на проведение избирательной кампании -/
noncomputable def «a36» : Art := ⟨"Z950002464_", "36", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 37. Избирательный бюллетень -/
noncomputable def «a37» : Art := ⟨"Z950002464_", "37", .inForce, [("1", .inForce), ("1-1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .excluded), ("5", .inForce)]⟩
/-- Статья 38. Время и место голосования -/
noncomputable def «a38» : Art := ⟨"Z950002464_", "38", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .excluded)]⟩
/-- Статья 39. Помещение для голосования -/
noncomputable def «a39» : Art := ⟨"Z950002464_", "39", .inForce, [("1", .inForce), ("1-1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 40. Открытие голосования -/
noncomputable def «a40» : Art := ⟨"Z950002464_", "40", .inForce, [("1", .inForce), ("2", .excluded), ("3", .excluded), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce)]⟩
/-- Статья 41. Организация голосования -/
noncomputable def «a41» : Art := ⟨"Z950002464_", "41", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6-1", .inForce), ("7", .excluded), ("8", .excluded), ("9", .inForce)]⟩
/-- Статья 42. Проведение голосования -/
noncomputable def «a42» : Art := ⟨"Z950002464_", "42", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce), ("3", .inForce), ("3-1", .inForce), ("4", .inForce), ("5", .excluded)]⟩
/-- Статья 43. Подсчет голосов на избирательном участке (пункте голосования) -/
noncomputable def «a43» : Art := ⟨"Z950002464_", "43", .inForce, [("1", .inForce), ("2", .excluded), ("3", .inForce), ("3-1", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("4-1", .inForce), ("4-1/1", .inForce), ("4-1/2", .inForce), ("4-1/2-1", .inForce), ("4-1/3", .inForce), ("4-1/4", .inForce), ("4-1/5", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("5/4", .inForce), ("6", .excluded), ("7", .inForce), ("7-1", .inForce), ("8", .inForce), ("8-1", .inForce), ("8-2", .excluded), ("9", .inForce)]⟩
/-- Статья 44. Установление и опубликование итогов выборов -/
noncomputable def «a44» : Art := ⟨"Z950002464_", "44", .inForce, [("1", .inForce), ("1-1", .inForce), ("2", .inForce), ("2-1", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("5", .inForce), ("6", .excluded)]⟩
/-- Статья 45. Регистрация Президента, депутатов Курултая, маслихатов, акима и членов иных органов местного самоуправления -/
noncomputable def «a45» : Art := ⟨"Z950002464_", "45", .inForce, []⟩
/-- Статья 46. Удостоверение и нагрудный знак Президента, депутата Курултая, маслихатов, удостоверение акима и члена иного органа местн -/
noncomputable def «a46» : Art := ⟨"Z950002464_", "46", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce)]⟩
/-- Статья 47. Гарантии деятельности кандидатов в ходе избирательной кампании -/
noncomputable def «a47» : Art := ⟨"Z950002464_", "47", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 48. Деятельность государственных органов по обеспечению свободы выборов -/
noncomputable def «a48» : Art := ⟨"Z950002464_", "48", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2-1", .inForce), ("3", .inForce)]⟩
/-- Статья 49. Обжалование и отмена решений и действий в ходе избирательной кампании -/
noncomputable def «a49» : Art := ⟨"Z950002464_", "49", .inForce, []⟩
/-- Статья 50. Ответственность за нарушение законодательства Республики Казахстан о выборах -/
noncomputable def «a50» : Art := ⟨"Z950002464_", "50", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("2/8", .inForce), ("2/9", .inForce), ("2/10", .inForce), ("2/11", .inForce), ("2/12", .inForce), ("2/13", .inForce), ("2/14", .inForce), ("2/14-1", .inForce), ("2/15", .inForce), ("2/16", .inForce), ("2/17", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 50-1. Электронная избирательная система -/
noncomputable def «a50-1» : Art := ⟨"Z950002464_", "50-1", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 50-2. Требования к электронной избирательной системе -/
noncomputable def «a50-2» : Art := ⟨"Z950002464_", "50-2", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 50-3. Помещение для голосования с использованием электронной избирательной системы -/
noncomputable def «a50-3» : Art := ⟨"Z950002464_", "50-3", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 50-4. Электронный избирательный бюллетень -/
noncomputable def «a50-4» : Art := ⟨"Z950002464_", "50-4", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 50-5. Организация электронного голосования -/
noncomputable def «a50-5» : Art := ⟨"Z950002464_", "50-5", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 50-6. Подсчет голосов при использовании электронной избирательной системы -/
noncomputable def «a50-6» : Art := ⟨"Z950002464_", "50-6", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 50-7. Установление итогов выборов при использовании электронной избирательной системы -/
noncomputable def «a50-7» : Art := ⟨"Z950002464_", "50-7", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 50-8. Обжалование результатов голосования с использованием электронной избирательной системы -/
noncomputable def «a50-8» : Art := ⟨"Z950002464_", "50-8", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 50-9. Хранение устройств для записи данных о голосовании -/
noncomputable def «a50-9» : Art := ⟨"Z950002464_", "50-9", .inForce, []⟩
/-- Статья 51. Выборы Президента Республики Казахстан -/
noncomputable def «a51» : Art := ⟨"Z950002464_", "51", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 51-1. Внеочередные выборы Президента Республики Казахстан -/
noncomputable def «a51-1» : Art := ⟨"Z950002464_", "51-1", .excluded, []⟩
/-- Статья 52. Внеочередные выборы Президента Республики Казахстан -/
noncomputable def «a52» : Art := ⟨"Z950002464_", "52", .excluded, []⟩
/-- Статья 53. Объявление выборов Президента Республики Казахстан -/
noncomputable def «a53» : Art := ⟨"Z950002464_", "53", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 54. Требования, предъявляемые к кандидату в Президенты Республики Казахстан -/
noncomputable def «a54» : Art := ⟨"Z950002464_", "54", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 55. Выдвижение кандидатов в Президенты Республики Казахстан -/
noncomputable def «a55» : Art := ⟨"Z950002464_", "55", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("4", .excluded), ("5", .inForce)]⟩
/-- Статья 56. Сбор подписей в поддержку кандидата в Президенты Республики Казахстан -/
noncomputable def «a56» : Art := ⟨"Z950002464_", "56", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/1-1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("4/4", .inForce), ("4/5", .inForce), ("5", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("7", .inForce), ("8", .inForce)]⟩
/-- Статья 57. Доверенные лица кандидата в Президенты Республики Казахстан -/
noncomputable def «a57» : Art := ⟨"Z950002464_", "57", .excluded, []⟩
/-- Статья 58. Размер избирательного фонда кандидата в Президенты Республики Казахстан -/
noncomputable def «a58» : Art := ⟨"Z950002464_", "58", .inForce, [("0/1", .inForce), ("0/2", .inForce)]⟩
/-- Статья 59. Регистрация кандидатов в Президенты Республики Казахстан -/
noncomputable def «a59» : Art := ⟨"Z950002464_", "59", .inForce, [("1", .inForce), ("2", .inForce), ("2-1", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("5/4", .inForce), ("5/4-1", .excluded), ("5/4-2", .inForce), ("5/5", .inForce), ("5/6", .inForce), ("6", .excluded), ("7", .inForce), ("7/1", .inForce), ("7/2", .inForce), ("7/3", .inForce), ("7/3-1", .inForce), ("8", .inForce)]⟩
/-- Статья 60. Снятие кандидатуры, отмена решения о выдвижении кандидатом -/
noncomputable def «a60» : Art := ⟨"Z950002464_", "60", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 61. Выдвижение кандидатов в Президенты Республики Казахстан вместо выбывших после окончания срока регистрации -/
noncomputable def «a61» : Art := ⟨"Z950002464_", "61", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 62. Подсчет голосов на выборах Президента Республики Казахстан -/
noncomputable def «a62» : Art := ⟨"Z950002464_", "62", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 63. Повторное голосование -/
noncomputable def «a63» : Art := ⟨"Z950002464_", "63", .inForce, [("1", .inForce), ("2", .inForce), ("3", .excluded)]⟩
/-- Статья 64. Повторные выборы -/
noncomputable def «a64» : Art := ⟨"Z950002464_", "64", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 65. Установление и опубликование итогов выборов Президента Республики Казахстан -/
noncomputable def «a65» : Art := ⟨"Z950002464_", "65", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .excluded), ("3", .inForce)]⟩
/-- Статья 66. Регистрация избранного Президента Республики Казахстан -/
noncomputable def «a66» : Art := ⟨"Z950002464_", "66", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .inForce)]⟩
/-- Статья 66-1. Проведение внеочередных выборов Президента Республики Казахстан -/
noncomputable def «a66-1» : Art := ⟨"Z950002464_", "66-1", .excluded, []⟩
/-- Статья 67. Проведение внеочередных выборов Президента Республики Казахстан -/
noncomputable def «a67» : Art := ⟨"Z950002464_", "67", .excluded, []⟩
/-- Статья 68. Рассмотрение Конституционным Судом Республики Казахстан вопроса о правильности проведения выборов Президента Республики  -/
noncomputable def «a68» : Art := ⟨"Z950002464_", "68", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 85. Назначение выборов депутатов Курултая -/
noncomputable def «a85» : Art := ⟨"Z950002464_", "85", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .excluded), ("2", .inForce), ("3", .inForce), ("3-1", .excluded), ("4", .excluded), ("5", .inForce)]⟩
/-- Статья 86. Требования, предъявляемые к кандидатам в депутаты Курултая -/
noncomputable def «a86» : Art := ⟨"Z950002464_", "86", .inForce, []⟩
/-- Статья 87. Выдвижение кандидатов в депутаты Курултая -/
noncomputable def «a87» : Art := ⟨"Z950002464_", "87", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .excluded), ("5", .inForce), ("6", .excluded)]⟩
/-- Статья 88. Избирательный взнос -/
noncomputable def «a88» : Art := ⟨"Z950002464_", "88", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .excluded)]⟩
/-- Статья 89. Регистрация кандидатов в депутаты Курултая -/
noncomputable def «a89» : Art := ⟨"Z950002464_", "89", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("3/6", .inForce), ("4", .inForce), ("4-1", .excluded), ("4-2", .excluded), ("4-3", .excluded), ("5", .excluded), ("6", .inForce), ("6/1", .inForce), ("6/2", .excluded), ("6/3", .inForce), ("6/4", .inForce), ("6/5", .inForce), ("6/6", .excluded), ("7", .inForce), ("8", .inForce)]⟩
/-- Статья 90. Снятие кандидатуры, отмена решения о выдвижении кандидатом в депутаты Курултая -/
noncomputable def «a90» : Art := ⟨"Z950002464_", "90", .inForce, [("1", .inForce), ("1-1", .excluded), ("2", .excluded)]⟩
/-- Статья 91. Доверенные лица кандидата в депутаты Мажилиса -/
noncomputable def «a91» : Art := ⟨"Z950002464_", "91", .excluded, []⟩
/-- Статья 92. Размер избирательного фонда кандидата в депутаты Мажилиса -/
noncomputable def «a92» : Art := ⟨"Z950002464_", "92", .excluded, []⟩
/-- Статья 92-1. Размер избирательного фонда политической партии -/
noncomputable def «a92-1» : Art := ⟨"Z950002464_", "92-1", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .excluded)]⟩
/-- Статья 93. Выдвижение кандидатов в депутаты Мажилиса вместо выбывших после окончания срока регистрации -/
noncomputable def «a93» : Art := ⟨"Z950002464_", "93", .excluded, []⟩
/-- Статья 93-1. Порядок проведения сессии Ассамблеи народа Казахстана по выборам депутатов Мажилиса -/
noncomputable def «a93-1» : Art := ⟨"Z950002464_", "93-1", .excluded, []⟩
/-- Статья 93-2. Выдвижение кандидатов в депутаты Мажилиса Парламента вместо выбывших после окончания срока регистрации -/
noncomputable def «a93-2» : Art := ⟨"Z950002464_", "93-2", .excluded, []⟩
/-- Статья 94. Подсчет голосов на выборах депутатов Курултая -/
noncomputable def «a94» : Art := ⟨"Z950002464_", "94", .inForce, [("1", .inForce), ("1-1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 94-1. Подсчет голосов на выборах депутатов Мажилиса, избираемых Ассамблеей народа Казахстана -/
noncomputable def «a94-1» : Art := ⟨"Z950002464_", "94-1", .excluded, []⟩
/-- Статья 95. Повторное голосование при выборах депутатов Курултая -/
noncomputable def «a95» : Art := ⟨"Z950002464_", "95", .inForce, [("1", .inForce), ("2", .inForce), ("3", .excluded)]⟩
/-- Статья 96. Повторные выборы депутатов Курултая -/
noncomputable def «a96» : Art := ⟨"Z950002464_", "96", .inForce, [("1", .inForce), ("2", .excluded), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 97. Установление и опубликование итогов выборов депутатов Курултая -/
noncomputable def «a97» : Art := ⟨"Z950002464_", "97", .inForce, [("1", .inForce), ("2", .excluded), ("3", .inForce)]⟩
/-- Статья 97-1. Распределение депутатских мандатов по итогам голосования по партийным спискам -/
noncomputable def «a97-1» : Art := ⟨"Z950002464_", "97-1", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 98. Регистрация депутатов Курултая -/
noncomputable def «a98» : Art := ⟨"Z950002464_", "98", .inForce, []⟩
/-- Статья 99. Проведение внеочередных выборов депутатов Курултая -/
noncomputable def «a99» : Art := ⟨"Z950002464_", "99", .inForce, [("1", .inForce), ("2", .excluded)]⟩
/-- Статья 100. Рассмотрение Конституционным Судом вопроса о правильности проведения выборов депутатов Курултая -/
noncomputable def «a100» : Art := ⟨"Z950002464_", "100", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .excluded)]⟩
/-- Статья 101. Назначение выборов депутатов маслихатов -/
noncomputable def «a101» : Art := ⟨"Z950002464_", "101", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .excluded), ("1/4", .inForce), ("2", .inForce), ("3", .inForce), ("3-1", .inForce), ("4", .excluded), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 102. Требования, предъявляемые к депутатам маслихатов -/
noncomputable def «a102» : Art := ⟨"Z950002464_", "102", .inForce, []⟩
/-- Статья 103. Выдвижение кандидатов в депутаты маслихатов -/
noncomputable def «a103» : Art := ⟨"Z950002464_", "103", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce), ("3-1", .inForce), ("4", .inForce), ("5", .inForce), ("5-1", .inForce), ("5-1/1", .inForce), ("5-1/2", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
/-- Статья 104. Регистрация кандидатов в депутаты маслихатов -/
noncomputable def «a104» : Art := ⟨"Z950002464_", "104", .inForce, [("1", .inForce), ("1-1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("3/6", .inForce), ("3-1", .inForce), ("3-1/1", .inForce), ("3-1/2", .inForce), ("3-1/3", .inForce), ("3-1/4", .inForce), ("3-1/5", .inForce), ("3-1/1", .inForce), ("3-1/2", .inForce), ("3-1/3", .inForce), ("3-1/4", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("6/3", .inForce), ("6/4", .inForce), ("6-1", .inForce), ("6-1/1", .inForce), ("6-1/2", .inForce), ("6-1/3", .inForce), ("6-1/4", .inForce), ("7", .inForce), ("8", .inForce)]⟩
/-- Статья 105. Снятие кандидатуры, отмена решения о выдвижении кандидатом в депутаты маслихата -/
noncomputable def «a105» : Art := ⟨"Z950002464_", "105", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 106. Размер избирательного фонда политической партии, кандидата в депутаты маслихата -/
noncomputable def «a106» : Art := ⟨"Z950002464_", "106", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce)]⟩
/-- Статья 107. Выдвижение партийных списков кандидатов, кандидатов в депутаты маслихатов вместо выбывших после окончания срока регистра -/
noncomputable def «a107» : Art := ⟨"Z950002464_", "107", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 108. Подсчет голосов при выборах депутата маслихата -/
noncomputable def «a108» : Art := ⟨"Z950002464_", "108", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 109. Повторное голосование при выборах депутата маслихата -/
noncomputable def «a109» : Art := ⟨"Z950002464_", "109", .excluded, []⟩
/-- Статья 109-1. Повторное голосование при выборах депутата маслихата -/
noncomputable def «a109-1» : Art := ⟨"Z950002464_", "109-1", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 110. Повторные выборы депутатов маслихатов -/
noncomputable def «a110» : Art := ⟨"Z950002464_", "110", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .excluded)]⟩
/-- Статья 111. Установление и опубликование итогов выборов депутатов маслихатов -/
noncomputable def «a111» : Art := ⟨"Z950002464_", "111", .inForce, [("1", .inForce), ("2", .excluded), ("3", .inForce)]⟩
/-- Статья 111-1. Распределение депутатских мандатов по итогам голосования по партийным спискам -/
noncomputable def «a111-1» : Art := ⟨"Z950002464_", "111-1", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 112. Регистрация депутатов маслихатов -/
noncomputable def «a112» : Art := ⟨"Z950002464_", "112", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 113. Проведение внеочередных выборов депутатов маслихатов и выборов депутатов вместо выбывших -/
noncomputable def «a113» : Art := ⟨"Z950002464_", "113", .inForce, []⟩
/-- Статья 113-1. Назначение выборов акима -/
noncomputable def «a113-1» : Art := ⟨"Z950002464_", "113-1", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 113-2. Требования, предъявляемые к акиму -/
noncomputable def «a113-2» : Art := ⟨"Z950002464_", "113-2", .inForce, []⟩
/-- Статья 113-3. Выдвижение кандидата в акимы -/
noncomputable def «a113-3» : Art := ⟨"Z950002464_", "113-3", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 113-4. Сбор подписей в поддержку кандидата в акимы -/
noncomputable def «a113-4» : Art := ⟨"Z950002464_", "113-4", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/1-1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("5/4", .inForce), ("5/5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)]⟩
/-- Статья 113-5. Регистрация кандидатов в акимы -/
noncomputable def «a113-5» : Art := ⟨"Z950002464_", "113-5", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("5/4", .inForce), ("5/5", .inForce), ("5/6", .inForce), ("5/7", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("6/3", .inForce), ("6/4", .inForce), ("6/5", .inForce), ("6/6", .inForce), ("7", .inForce), ("7/1", .inForce), ("7/2", .inForce), ("7/3", .inForce), ("7/4", .inForce), ("7/5", .inForce), ("7/6", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("11/1", .inForce), ("11/2", .inForce), ("11/3", .inForce), ("11/4", .inForce), ("11/5", .inForce), ("11/6", .inForce), ("11/7", .inForce), ("11/8", .inForce), ("12", .inForce), ("13", .inForce), ("14", .inForce)]⟩
/-- Статья 113-6. Снятие кандидатуры, отмена решения о выдвижении кандидатом в акимы -/
noncomputable def «a113-6» : Art := ⟨"Z950002464_", "113-6", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 113-7. Выдвижение кандидатов в акимы после окончания срока регистрации -/
noncomputable def «a113-7» : Art := ⟨"Z950002464_", "113-7", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 113-8. Подсчет голосов при выборах акима -/
noncomputable def «a113-8» : Art := ⟨"Z950002464_", "113-8", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 113-9. Повторное голосование при выборах акима, повторные выборы акима -/
noncomputable def «a113-9» : Art := ⟨"Z950002464_", "113-9", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 113-10. Установление и опубликование итогов выборов акима -/
noncomputable def «a113-10» : Art := ⟨"Z950002464_", "113-10", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 113-11. Регистрация акима -/
noncomputable def «a113-11» : Art := ⟨"Z950002464_", "113-11", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 113-12. Инициирование отзыва депутата маслихата, избранного по одномандатному территориальному избирательному округу -/
noncomputable def «a113-12» : Art := ⟨"Z950002464_", "113-12", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 113-13. Порядок инициирования отзыва депутата маслихата, избранного по одномандатному территориальному избирательному округу, и  -/
noncomputable def «a113-13» : Art := ⟨"Z950002464_", "113-13", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 113-14. Порядок и сроки сбора подписей -/
noncomputable def «a113-14» : Art := ⟨"Z950002464_", "113-14", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 113-15. Порядок и сроки проведения голосования -/
noncomputable def «a113-15» : Art := ⟨"Z950002464_", "113-15", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 113-16. Порядок голосования по отзыву депутата маслихата, избранного по одномандатному территориальному избирательному округу -/
noncomputable def «a113-16» : Art := ⟨"Z950002464_", "113-16", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 114. Назначение выборов в органы местного самоуправления -/
noncomputable def «a114» : Art := ⟨"Z950002464_", "114", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 115. Требования, предъявляемые к членам органов местного самоуправления -/
noncomputable def «a115» : Art := ⟨"Z950002464_", "115", .inForce, []⟩
/-- Статья 116. Избирательные округа и избирательные комиссии при выборах членов органов местного самоуправления -/
noncomputable def «a116» : Art := ⟨"Z950002464_", "116", .inForce, [("0/1", .inForce), ("0/2", .excluded), ("0/3", .inForce)]⟩
/-- Статья 117. Выдвижение кандидатов в члены органов местного самоуправления -/
noncomputable def «a117» : Art := ⟨"Z950002464_", "117", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)]⟩
/-- Статья 118. Регистрация кандидатов в члены органов местного самоуправления -/
noncomputable def «a118» : Art := ⟨"Z950002464_", "118", .inForce, [("1", .inForce), ("1-1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .excluded), ("2/5", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .excluded), ("3/4", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("6/3", .inForce), ("6/3-1", .inForce), ("7", .inForce), ("8", .inForce)]⟩
/-- Статья 119. Снятие кандидатуры, отмена решения о выдвижении кандидатом в члены органа местного самоуправления -/
noncomputable def «a119» : Art := ⟨"Z950002464_", "119", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 120. Доверенные лица кандидата в члены органа местного самоуправления -/
noncomputable def «a120» : Art := ⟨"Z950002464_", "120", .excluded, []⟩
/-- Статья 121. Выдвижение кандидатов в члены органов местного самоуправления вместо выбывших после окончания срока регистрации -/
noncomputable def «a121» : Art := ⟨"Z950002464_", "121", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 122. Подсчет голосов при выборах члена органа местного самоуправления -/
noncomputable def «a122» : Art := ⟨"Z950002464_", "122", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 123. Дополнительные выборы членов органов местного самоуправления -/
noncomputable def «a123» : Art := ⟨"Z950002464_", "123", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 124. Повторные выборы членов органов местного самоуправления -/
noncomputable def «a124» : Art := ⟨"Z950002464_", "124", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .excluded)]⟩
/-- Статья 125. Установление и опубликование итогов выборов членов органов местного самоуправления -/
noncomputable def «a125» : Art := ⟨"Z950002464_", "125", .inForce, [("1", .inForce), ("1-1", .inForce), ("2", .inForce)]⟩
/-- Статья 126. Регистрация членов органов местного самоуправления -/
noncomputable def «a126» : Art := ⟨"Z950002464_", "126", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 127. Проведение выборов членов органов местного самоуправления вместо выбывших -/
noncomputable def «a127» : Art := ⟨"Z950002464_", "127", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 128. Назначение выборов депутатов Парламента первого созыва -/
noncomputable def «a128» : Art := ⟨"Z950002464_", "128", .excluded, []⟩
/-- Статья 129. Порядок избрания депутатов Сената Парламента нового созыва при проведении внеочередных выборов -/
noncomputable def «a129» : Art := ⟨"Z950002464_", "129", .excluded, []⟩
/-- Статья 130. Сроки выборов депутатов маслихатов -/
noncomputable def «a130» : Art := ⟨"Z950002464_", "130", .excluded, []⟩
/-- Статья 130-1. Сроки выборов депутатов маслихатов -/
noncomputable def «a130-1» : Art := ⟨"Z950002464_", "130-1", .inForce, []⟩
/-- Статья 131. Сроки избрания членов иных органов местного самоуправления -/
noncomputable def «a131» : Art := ⟨"Z950002464_", "131", .inForce, []⟩
/-- Статья 132. Особенности контроля за расходованием средств республиканского бюджета при выборах Парламента первого созыва -/
noncomputable def «a132» : Art := ⟨"Z950002464_", "132", .excluded, []⟩
/-- Статья 133. Вступление в силу и действие настоящего Конституционного закона -/
noncomputable def «a133» : Art := ⟨"Z950002464_", "133", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("2", .inForce)]⟩

end KzLaw.Acts.Z950002464_
