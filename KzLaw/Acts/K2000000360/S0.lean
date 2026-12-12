import KzLaw.Kernel.Basic

namespace KzLaw.Acts.K2000000360
open KzLaw

/-- Статья 1. Основные понятия, используемые в настоящем Кодексе -/
noncomputable def «a1» : Art := ⟨"K2000000360", "1", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/2-1", .inForce), ("1/2-2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/5-1", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .excluded), ("1/14", .inForce), ("1/15", .inForce), ("1/16", .inForce), ("1/17", .inForce), ("1/18", .inForce), ("1/19", .inForce), ("1/20", .inForce), ("1/21", .inForce), ("1/22", .inForce), ("1/23", .inForce), ("1/24", .inForce), ("1/25", .inForce), ("1/26", .inForce), ("1/27", .inForce), ("1/28", .inForce), ("1/29", .inForce), ("1/30", .inForce), ("1/31", .inForce), ("1/32", .inForce), ("1/33", .inForce), ("1/34", .inForce), ("1/35", .inForce), ("1/36", .inForce), ("1/37", .inForce), ("1/38", .inForce), ("1/39", .inForce), ("1/40", .inForce), ("1/41", .inForce), ("1/42", .inForce), ("1/43", .inForce), ("1/44", .inForce), ("1/45", .inForce), ("1/46", .inForce), ("1/47", .inForce), ("1/48", .inForce), ("1/49", .inForce), ("1/50", .inForce), ("1/51", .inForce), ("1/52", .inForce), ("1/53", .inForce), ("1/54", .inForce), ("1/55", .inForce), ("1/56", .inForce), ("1/57", .inForce), ("1/58", .inForce), ("1/59", .inForce), ("1/60", .inForce), ("1/61", .inForce), ("1/62", .inForce), ("1/63", .inForce), ("1/64", .inForce), ("1/65", .inForce), ("1/66", .inForce), ("1/67", .inForce), ("1/68", .inForce), ("1/69", .inForce), ("1/70", .inForce), ("1/71", .inForce), ("1/72", .inForce), ("1/73", .inForce), ("1/74", .inForce), ("1/75", .inForce), ("1/76", .inForce), ("1/77", .inForce), ("1/78", .inForce), ("1/79", .inForce), ("1/80", .inForce), ("1/81", .inForce), ("1/82", .inForce), ("1/83", .inForce), ("1/84", .inForce), ("1/85", .inForce), ("1/86", .inForce), ("1/87", .inForce), ("1/88", .inForce), ("1/89", .inForce), ("1/90", .inForce), ("1/91", .inForce), ("1/92", .inForce), ("1/93", .inForce), ("1/94", .inForce), ("1/95", .inForce), ("1/96", .inForce), ("1/97", .inForce), ("1/98", .inForce), ("1/99", .inForce), ("1/100", .inForce), ("1/101", .inForce), ("1/102", .inForce), ("1/103", .inForce), ("1/104", .inForce), ("1/104-1", .inForce), ("1/104-2", .inForce), ("1/105", .inForce), ("1/106", .excluded), ("1/107", .inForce), ("1/108", .inForce), ("1/109", .inForce), ("1/110", .inForce), ("1/111", .inForce), ("1/112", .inForce), ("1/113", .inForce), ("1/114", .inForce), ("1/115", .inForce), ("1/116", .inForce), ("1/117", .inForce), ("1/118", .inForce), ("1/119", .inForce), ("1/120", .inForce), ("1/121", .inForce), ("1/121-1", .inForce), ("1/122", .inForce), ("1/123", .inForce), ("1/124", .inForce), ("1/125", .inForce), ("1/126", .inForce), ("1/127", .inForce), ("1/128", .inForce), ("1/129", .inForce), ("1/130", .inForce), ("1/131", .inForce), ("1/132", .inForce), ("1/133", .inForce), ("1/133-1", .inForce), ("1/134", .inForce), ("1/135", .inForce), ("1/135-1", .inForce), ("1/136", .inForce), ("1/137", .inForce), ("1/138", .inForce), ("1/139", .inForce), ("1/140", .inForce), ("1/141", .inForce), ("1/142", .inForce), ("1/143", .inForce), ("1/144", .inForce), ("1/145", .inForce), ("1/146", .inForce), ("1/147", .inForce), ("1/148", .inForce), ("1/149", .inForce), ("1/150", .inForce), ("1/151", .inForce), ("1/152", .inForce), ("1/153", .inForce), ("1/154", .inForce), ("1/155", .inForce), ("1/156", .inForce), ("1/157", .inForce), ("1/158", .inForce), ("1/159", .inForce), ("1/160", .inForce), ("1/161", .inForce), ("1/162", .inForce), ("1/163", .inForce), ("1/164", .inForce), ("1/165", .inForce), ("1/166", .inForce), ("1/167", .inForce), ("1/168", .inForce), ("1/169", .inForce), ("1/170", .inForce), ("1/171", .inForce), ("1/172", .inForce), ("1/173", .inForce), ("1/174", .inForce), ("1/175", .inForce), ("1/176", .inForce), ("1/177", .inForce), ("1/178", .inForce), ("1/179", .inForce), ("1/180", .inForce), ("1/181", .inForce), ("1/182", .excluded), ("1/183", .inForce), ("1/184", .inForce), ("1/185", .inForce), ("1/186", .inForce), ("1/187", .inForce), ("1/188", .inForce), ("1/189", .inForce), ("1/190", .inForce), ("1/191", .inForce), ("1/192", .inForce), ("1/193", .inForce), ("1/194", .inForce), ("1/195", .inForce), ("1/196", .inForce), ("1/197", .inForce), ("1/198", .inForce), ("1/199", .inForce), ("1/200", .inForce), ("1/201", .inForce), ("1/202", .inForce), ("1/203", .inForce), ("1/204", .inForce), ("1/205", .inForce), ("1/206", .inForce), ("1/207", .inForce), ("1/208", .inForce), ("1/208-1", .inForce), ("1/208-2", .inForce), ("1/209", .inForce), ("1/210", .inForce), ("1/211", .inForce), ("1/212", .inForce), ("1/213", .inForce), ("1/214", .inForce), ("1/215", .inForce), ("1/216", .inForce), ("1/217", .inForce), ("1/218", .inForce), ("1/219", .inForce), ("1/220", .inForce), ("1/221", .inForce), ("1/222", .inForce), ("1/223", .inForce), ("1/224", .inForce), ("1/225", .inForce), ("1/226", .inForce), ("1/227", .inForce), ("1/228", .inForce), ("1/229", .inForce), ("1/230", .inForce), ("1/231", .inForce), ("1/232", .inForce), ("1/233", .inForce), ("1/234", .inForce), ("1/235", .inForce), ("1/236", .inForce), ("1/236-1", .inForce), ("1/237", .inForce), ("1/238", .inForce), ("1/239", .inForce), ("1/240", .inForce), ("1/241", .inForce), ("1/242", .inForce), ("1/243", .inForce), ("1/244", .inForce), ("1/245", .inForce), ("1/246", .inForce), ("1/247", .inForce), ("1/248", .inForce), ("1/249", .inForce), ("1/250", .inForce), ("1/251", .inForce), ("1/252", .inForce), ("1/253", .inForce), ("1/254", .inForce), ("1/255", .inForce), ("1/256", .inForce), ("1/257", .inForce), ("1/258", .inForce), ("1/259", .inForce), ("1/260", .inForce), ("1/261", .excluded), ("1/262", .inForce), ("1/263", .inForce), ("1/264", .inForce), ("1/265", .inForce), ("1/266", .inForce), ("1/267", .inForce), ("1/268", .inForce), ("1/269", .inForce), ("1/270", .inForce), ("1/271", .inForce), ("1/272", .inForce), ("1/273", .inForce), ("1/274", .inForce), ("1/275", .inForce), ("1/276", .inForce), ("1/277", .inForce), ("1/278", .inForce), ("1/279", .inForce), ("1/280", .inForce), ("1/281", .inForce), ("1/282", .inForce), ("1/283", .inForce), ("1/284", .inForce), ("1/285", .inForce), ("1/286", .inForce), ("1/287", .inForce), ("1/288", .inForce), ("1/289", .inForce), ("1/290", .inForce), ("1/291", .inForce), ("1/292", .inForce), ("1/293", .inForce), ("1/294", .inForce), ("1/294-1", .inForce), ("1/294-2", .inForce), ("1/294-3", .inForce), ("1/295", .inForce), ("1/296", .inForce), ("1/297", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 2. Законодательство Республики Казахстан в области здравоохранения -/
noncomputable def «a2» : Art := ⟨"K2000000360", "2", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 3. Отношения, регулируемые настоящим Кодексом -/
noncomputable def «a3» : Art := ⟨"K2000000360", "3", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("3", .inForce)]⟩
/-- Статья 4. Цель и задача законодательства Республики Казахстан в области здравоохранения -/
noncomputable def «a4» : Art := ⟨"K2000000360", "4", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 5. Принципы законодательства Республики Казахстан в области здравоохранения -/
noncomputable def «a5» : Art := ⟨"K2000000360", "5", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/6", .inForce), ("0/7", .inForce), ("0/8", .inForce), ("0/9", .inForce), ("0/10", .inForce), ("0/11", .inForce), ("0/12", .inForce), ("0/13", .inForce), ("0/14", .inForce), ("0/15", .inForce), ("0/16", .inForce), ("0/17", .inForce), ("0/18", .inForce), ("0/19", .inForce), ("0/20", .inForce)]⟩
/-- Статья 6. Компетенция Правительства Республики Казахстан -/
noncomputable def «a6» : Art := ⟨"K2000000360", "6", .inForce, [("0/1", .inForce), ("0/2", .excluded), ("0/3", .excluded), ("0/4", .excluded), ("0/5", .excluded), ("0/6", .excluded), ("0/7", .excluded), ("0/8", .excluded), ("0/9", .excluded)]⟩
/-- Статья 7. Компетенция уполномоченного органа -/
noncomputable def «a7» : Art := ⟨"K2000000360", "7", .inForce, [("0/1", .inForce), ("0/1-1", .inForce), ("0/2", .inForce), ("0/3", .excluded), ("0/4", .inForce), ("0/5", .excluded), ("0/6", .inForce), ("0/7", .inForce), ("0/7-1", .inForce), ("0/8", .inForce), ("0/9", .inForce), ("0/9-1", .inForce), ("0/9-2", .inForce), ("0/10", .inForce), ("0/10-1", .inForce), ("0/11", .inForce), ("0/12", .inForce), ("0/13", .inForce), ("0/14", .inForce), ("0/15", .inForce), ("0/15-1", .inForce), ("0/15-2", .inForce), ("0/16", .excluded), ("0/17", .inForce), ("0/17-1", .inForce), ("0/17-2", .inForce), ("0/17-3", .inForce), ("0/17-4", .inForce), ("0/17-5", .inForce), ("0/17-6", .inForce), ("0/18", .inForce), ("0/19", .excluded), ("0/20", .inForce), ("0/21", .inForce), ("0/22", .inForce), ("0/23", .inForce), ("0/24", .excluded), ("0/25", .inForce), ("0/26", .inForce), ("0/27", .excluded), ("0/28", .inForce), ("0/29", .inForce), ("0/30", .inForce), ("0/30-1", .inForce), ("0/31", .inForce), ("0/31-1", .inForce), ("0/32", .inForce), ("0/33", .excluded), ("0/34", .inForce), ("0/35", .inForce), ("0/36", .inForce), ("0/37", .inForce), ("0/38", .inForce), ("0/39", .inForce), ("0/40", .inForce), ("0/41", .inForce), ("0/42", .inForce), ("0/43", .inForce), ("0/44", .inForce), ("0/45", .inForce), ("0/46", .inForce), ("0/47", .inForce), ("0/48", .inForce), ("0/49", .inForce), ("0/50", .inForce), ("0/51", .inForce), ("0/52", .inForce), ("0/53", .inForce), ("0/54", .inForce), ("0/55", .inForce), ("0/56", .inForce), ("0/57", .inForce), ("0/58", .inForce), ("0/59", .inForce), ("0/59-1", .inForce), ("0/59-2", .inForce), ("0/59-3", .inForce), ("0/59-4", .inForce), ("0/59-5", .inForce), ("0/59-6", .inForce), ("0/59-7", .inForce), ("0/60", .inForce), ("0/60-1", .inForce), ("0/61", .excluded), ("0/62", .inForce), ("0/63", .inForce), ("0/63-1", .inForce), ("0/63-2", .inForce), ("0/64", .inForce), ("0/65", .inForce), ("0/66", .inForce), ("0/67", .inForce), ("0/68", .inForce), ("0/69", .inForce), ("0/70", .inForce), ("0/71", .inForce), ("0/72", .inForce), ("0/73", .inForce), ("0/74", .inForce), ("0/74-1", .inForce), ("0/75", .inForce), ("0/76", .inForce), ("0/77", .inForce), ("0/78", .inForce), ("0/79", .inForce), ("0/80", .inForce), ("0/81", .inForce), ("0/82", .inForce), ("0/83", .inForce), ("0/84", .inForce), ("0/85", .inForce), ("0/86", .inForce), ("0/87", .inForce), ("0/88", .inForce), ("0/89", .inForce), ("0/90", .inForce), ("0/91", .inForce), ("0/92", .inForce), ("0/93", .inForce), ("0/94", .inForce), ("0/95", .inForce), ("0/96", .inForce), ("0/97", .excluded), ("0/98", .inForce), ("0/98-1", .inForce), ("0/99", .inForce), ("0/100", .inForce), ("0/101", .inForce), ("0/101-1", .inForce), ("0/101-2", .inForce), ("0/102", .inForce), ("0/103", .inForce), ("0/104", .inForce), ("0/104-1", .inForce), ("0/104-2", .inForce), ("0/104-3", .inForce), ("0/104-4", .inForce), ("0/105", .inForce)]⟩
/-- Статья 8. Компетенция государственного органа в сфере оказания медицинских услуг (помощи) -/
noncomputable def «a8» : Art := ⟨"K2000000360", "8", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/3-1", .inForce), ("0/4", .excluded), ("0/5", .inForce), ("0/6", .inForce), ("0/7", .inForce), ("0/8", .inForce), ("0/9", .inForce), ("0/10", .inForce), ("0/11", .inForce), ("0/12", .inForce), ("0/13", .inForce), ("0/14", .inForce), ("0/15", .inForce), ("0/16", .inForce), ("0/17", .inForce), ("0/18", .inForce), ("0/19", .excluded), ("0/20", .inForce), ("0/21", .inForce), ("0/22", .inForce), ("0/22-1", .inForce), ("0/23", .inForce)]⟩
/-- Статья 9. Компетенция государственного органа в сфере санитарно-эпидемиологического благополучия населения -/
noncomputable def «a9» : Art := ⟨"K2000000360", "9", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/5-1", .inForce), ("0/5-2", .inForce), ("0/5-3", .inForce), ("0/5-4", .inForce), ("0/6", .inForce), ("0/7", .excluded), ("0/8", .inForce), ("0/9", .excluded), ("0/10", .inForce), ("0/11", .inForce), ("0/12", .inForce), ("0/13", .inForce), ("0/14", .inForce), ("0/15", .inForce), ("0/16", .inForce), ("0/17", .inForce), ("0/18", .inForce), ("0/18-1", .inForce), ("0/19", .inForce), ("0/20", .excluded), ("0/21", .inForce), ("0/22", .inForce), ("0/23", .inForce), ("0/24", .inForce), ("0/24-1", .inForce), ("0/25", .inForce), ("0/26", .inForce), ("0/27", .inForce), ("0/28", .inForce), ("0/29", .inForce), ("0/30", .inForce), ("0/31", .inForce), ("0/32", .inForce), ("0/33", .inForce), ("0/34", .inForce), ("0/35", .inForce), ("0/36", .inForce), ("0/37", .inForce), ("0/38", .inForce), ("0/39", .inForce), ("0/40", .inForce), ("0/40-1", .inForce), ("0/40-2", .inForce), ("0/40-3", .inForce), ("0/40-4", .inForce), ("0/40-5", .inForce), ("0/41", .inForce)]⟩
/-- Статья 10. Компетенция государственного органа в сфере обращения лекарственных средств и медицинских изделий -/
noncomputable def «a10» : Art := ⟨"K2000000360", "10", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .excluded), ("0/5", .inForce), ("0/6", .inForce), ("0/7", .inForce), ("0/8", .inForce), ("0/9", .inForce), ("0/10", .inForce), ("0/11", .inForce), ("0/12", .inForce), ("0/13", .inForce), ("0/14", .inForce), ("0/15", .inForce), ("0/16", .inForce), ("0/17", .inForce), ("0/18", .inForce), ("0/19", .inForce), ("0/20", .inForce), ("0/21", .inForce), ("0/22", .inForce)]⟩
/-- Статья 11. Компетенция центральных исполнительных органов и иных центральных государственных органов, имеющих военно-медицинские (м -/
noncomputable def «a11» : Art := ⟨"K2000000360", "11", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("5/4", .inForce)]⟩
/-- Статья 12. Компетенция местных представительных и исполнительных органов областей, городов республиканского значения , столицы и ра -/
noncomputable def «a12» : Art := ⟨"K2000000360", "12", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/5-1", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/2-1", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/6-1", .inForce), ("2/7", .inForce), ("2/8", .inForce), ("2/9", .inForce), ("2/10", .inForce), ("2/11", .inForce), ("2/12", .inForce), ("2/13", .inForce), ("2/14", .inForce), ("2/15", .inForce), ("2/16", .inForce), ("2/17", .inForce), ("2/18", .inForce), ("2/19", .inForce), ("2/20", .inForce), ("2/21", .inForce), ("2/21-1", .inForce), ("2/21-2", .inForce), ("2/21-3", .inForce), ("2/22", .inForce), ("2/23", .inForce), ("2/24", .excluded), ("2/25", .inForce), ("2/26", .inForce), ("2/27", .inForce), ("2/28", .inForce), ("2/29", .inForce), ("2/30", .inForce), ("2/31", .inForce), ("2/32", .inForce), ("2/33", .inForce), ("2/34", .excluded), ("2/35", .inForce), ("2/36", .inForce), ("2/37", .inForce), ("2/38", .inForce), ("2/39", .inForce), ("2/40", .inForce), ("3", .inForce)]⟩
/-- Статья 13. Компетенция местных органов государственного управления здравоохранением областей, городов республиканского значения и с -/
noncomputable def «a13» : Art := ⟨"K2000000360", "13", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/6", .inForce), ("0/6-1", .inForce), ("0/7", .inForce), ("0/8", .inForce), ("0/8-1", .inForce), ("0/8-2", .inForce), ("0/8-3", .inForce), ("0/8-4", .inForce), ("0/8-5", .inForce), ("0/9", .inForce), ("0/10", .inForce), ("0/11", .inForce), ("0/12", .inForce), ("0/13", .inForce), ("0/14", .inForce), ("0/14-1", .inForce), ("0/15", .inForce), ("0/16", .inForce), ("0/17", .inForce), ("0/18", .inForce), ("0/19", .inForce), ("0/20", .inForce), ("0/21", .inForce), ("0/21-1", .inForce), ("0/21-2", .inForce), ("0/21-3", .inForce), ("0/21-4", .inForce), ("0/21-5", .inForce), ("0/21-6", .inForce), ("0/22", .inForce)]⟩
/-- Статья 14. Полномочия национального оператора в области здравоохранения -/
noncomputable def «a14» : Art := ⟨"K2000000360", "14", .inForce, []⟩
/-- Статья 15. Объединенная комиссия по качеству медицинских услуг -/
noncomputable def «a15» : Art := ⟨"K2000000360", "15", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 16. Межведомственное взаимодействие государственных органов и общественных объединений в области здравоохранения -/
noncomputable def «a16» : Art := ⟨"K2000000360", "16", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)]⟩
/-- Статья 17. Лицензирование деятельности в области здравоохранения -/
noncomputable def «a17» : Art := ⟨"K2000000360", "17", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 18. Лицензирование ввоза на территорию Республики Казахстан из государств, не являющихся членами Евразийского экономического -/
noncomputable def «a18» : Art := ⟨"K2000000360", "18", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 19. Разрешения в области здравоохранения -/
noncomputable def «a19» : Art := ⟨"K2000000360", "19", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("5/4", .inForce)]⟩
/-- Статья 20. Выдача санитарно-эпидемиологического заключения -/
noncomputable def «a20» : Art := ⟨"K2000000360", "20", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("4/4", .inForce)]⟩
/-- Статья 21. Выдача разрешения на обращение с патогенными биологическими агентами и приложения к нему -/
noncomputable def «a21» : Art := ⟨"K2000000360", "21", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("6/3", .inForce), ("7", .inForce), ("7/1", .inForce), ("7/2", .inForce), ("7/3", .inForce), ("7/4", .inForce), ("7/5", .inForce)]⟩
/-- Статья 22. Выдача свидетельства о государственной регистрации продукции -/
noncomputable def «a22» : Art := ⟨"K2000000360", "22", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("4/4", .inForce), ("4/5", .inForce), ("5", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("6/3", .inForce), ("7", .inForce), ("8", .inForce), ("8/1", .inForce), ("8/2", .inForce), ("9", .inForce)]⟩
/-- Статья 23. Выдача регистрационного удостоверения на лекарственное средство или медицинское изделие -/
noncomputable def «a23» : Art := ⟨"K2000000360", "23", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .excluded), ("1/6", .inForce), ("1/7", .inForce), ("1-1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("2/8", .inForce), ("2/9", .inForce), ("2/10", .inForce), ("2/11", .inForce), ("2/12", .inForce), ("2/13", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .excluded), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce), ("14", .inForce), ("15", .inForce), ("16", .inForce), ("16/1", .inForce), ("16/2", .inForce), ("17", .inForce), ("17/1", .inForce), ("17/2", .inForce)]⟩
/-- Статья 24. Уведомления в области здравоохранения -/
noncomputable def «a24» : Art := ⟨"K2000000360", "24", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce)]⟩
/-- Статья 25. Аккредитация в области здравоохранения -/
noncomputable def «a25» : Art := ⟨"K2000000360", "25", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .excluded), ("1/6", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 26. Аттестация на профессиональную компетентность специалистов в области здравоохранения -/
noncomputable def «a26» : Art := ⟨"K2000000360", "26", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 27. Сертификация специалиста и менеджера в области здравоохранения -/
noncomputable def «a27» : Art := ⟨"K2000000360", "27", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)]⟩
/-- Статья 28. Общие положения о государственном контроле и надзоре в области здравоохранения -/
noncomputable def «a28» : Art := ⟨"K2000000360", "28", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce)]⟩
/-- Статья 29. Порядок рассмотрения жалобы апелляционной комиссией -/
noncomputable def «a29» : Art := ⟨"K2000000360", "29", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)]⟩
/-- Статья 30. Государственный контроль и надзор в сфере оказания медицинских услуг (помощи) -/
noncomputable def «a30» : Art := ⟨"K2000000360", "30", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("4", .inForce), ("4-1", .inForce), ("5", .excluded), ("6", .inForce)]⟩
/-- Статья 31. Должностные лица, осуществляющие государственный контроль и надзор в сфере оказания медицинских услуг (помощи) -/
noncomputable def «a31» : Art := ⟨"K2000000360", "31", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)]⟩
/-- Статья 32. Права должностных лиц при осуществлении государственного контроля и надзора в сфере оказания медицинских услуг (помощи) -/
noncomputable def «a32» : Art := ⟨"K2000000360", "32", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/3-1", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("4", .inForce)]⟩
/-- Статья 33. Особый порядок проведения проверок при осуществлении государственного контроля в сфере оказания медицинских услуг (помощ -/
noncomputable def «a33» : Art := ⟨"K2000000360", "33", .excluded, []⟩
/-- Статья 34. Профилактический контроль в сфере оказания медицинских услуг (помощи) без посещения субъекта (объекта) контроля и надзор -/
noncomputable def «a34» : Art := ⟨"K2000000360", "34", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
/-- Статья 34-1. Расследование в сфере оказания медицинских услуг (помощи) -/
noncomputable def «a34-1» : Art := ⟨"K2000000360", "34-1", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4-1", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce)]⟩
/-- Статья 34-2. Меры оперативного реагирования и порядок их применения в сфере оказания медицинских услуг (помощи) -/
noncomputable def «a34-2» : Art := ⟨"K2000000360", "34-2", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce), ("14", .inForce), ("14/1", .inForce), ("14/2", .inForce), ("14/3", .inForce), ("14/4", .inForce), ("15", .inForce)]⟩
/-- Статья 35. Экспертиза качества медицинских услуг (помощи) -/
noncomputable def «a35» : Art := ⟨"K2000000360", "35", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/2-1", .inForce), ("4/3", .inForce), ("4/4", .inForce), ("5", .inForce)]⟩
/-- Статья 36. Государственный контроль и надзор в сфере санитарно-эпидемиологического благополучия населения -/
noncomputable def «a36» : Art := ⟨"K2000000360", "36", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3-1", .inForce), ("3-2", .inForce), ("4", .inForce), ("4-1", .inForce), ("4-2", .inForce), ("4-2/1", .inForce), ("4-2/2", .inForce), ("4-3", .inForce), ("4-4", .inForce), ("5", .excluded)]⟩
/-- Статья 37. Должностные лица, осуществляющие государственный контроль и надзор в сфере санитарно-эпидемиологического благополучия на -/
noncomputable def «a37» : Art := ⟨"K2000000360", "37", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)]⟩
/-- Статья 38. Права должностных лиц при осуществлении государственного контроля и надзора в сфере санитарно-эпидемиологического благоп -/
noncomputable def «a38» : Art := ⟨"K2000000360", "38", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/3-1", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/3-1", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("2/8", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce)]⟩
/-- Статья 39. Социальная защита должностных лиц, осуществляющих государственный контроль и надзор в сфере санитарно-эпидемиологическог -/
noncomputable def «a39» : Art := ⟨"K2000000360", "39", .inForce, []⟩
/-- Статья 40. Особый порядок проведения проверок при осуществлении государственного контроля и надзора в сфере санитарно-эпидемиологич -/
noncomputable def «a40» : Art := ⟨"K2000000360", "40", .excluded, []⟩
/-- Статья 41. Государственный контроль и надзор в сфере санитарно-эпидемиологического благополучия населения в виде внеплановой провер -/
noncomputable def «a41» : Art := ⟨"K2000000360", "41", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 42. Профилактический контроль в сфере санитарно-эпидемиологического благополучия населения с посещением субъекта (объекта) к -/
noncomputable def «a42» : Art := ⟨"K2000000360", "42", .inForce, []⟩
/-- Статья 42-1. Меры оперативного реагирования и порядок их применения в сфере санитарно-эпидемиологического благополучия населения -/
noncomputable def «a42-1» : Art := ⟨"K2000000360", "42-1", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce), ("14", .inForce), ("14/1", .inForce), ("14/2", .inForce), ("14/3", .inForce), ("15", .inForce)]⟩
/-- Статья 43. Контрольный закуп в сфере санитарно- эпидемиологического благополучия населения -/
noncomputable def «a43» : Art := ⟨"K2000000360", "43", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 44. Профилактический контроль в сфере санитарно-эпидемиологического благополучия населения без посещения субъекта (объекта)  -/
noncomputable def «a44» : Art := ⟨"K2000000360", "44", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("2/8", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("6", .inForce), ("6-1", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)]⟩
/-- Статья 45. Способы проведения профилактического контроля в сфере санитарно-эпидемиологического благополучия населения без посещения -/
noncomputable def «a45» : Art := ⟨"K2000000360", "45", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("7/1", .inForce), ("7/2", .inForce), ("7/3", .inForce), ("8", .inForce), ("9", .inForce)]⟩
/-- Статья 45-1. Расследования в сфере санитарно- эпидемиологического благополучия населения -/
noncomputable def «a45-1» : Art := ⟨"K2000000360", "45-1", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce)]⟩
/-- Статья 46. Санитарно-эпидемиологическая экспертиза -/
noncomputable def «a46» : Art := ⟨"K2000000360", "46", .inForce, [("1", .inForce), ("2", .inForce), ("2-1", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("4/4", .inForce)]⟩
/-- Статья 47. Порядок проведения санитарно-эпидемиологических лабораторных исследований -/
noncomputable def «a47» : Art := ⟨"K2000000360", "47", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 48. Санитарно-эпидемиологический аудит -/
noncomputable def «a48» : Art := ⟨"K2000000360", "48", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 49. Требования к аудиторам, осуществляющим деятельность по проведению санитарно-эпидемиологического аудита -/
noncomputable def «a49» : Art := ⟨"K2000000360", "49", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("5", .inForce)]⟩
/-- Статья 50. Процедура санитарно-эпидемиологического аудита -/
noncomputable def «a50» : Art := ⟨"K2000000360", "50", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce)]⟩
/-- Статья 51. Производственный контроль -/
noncomputable def «a51» : Art := ⟨"K2000000360", "51", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("5/4", .inForce), ("5/5", .inForce), ("5/6", .inForce), ("5/7", .inForce), ("5/8", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
/-- Статья 51-1. Общие положения проведения особого контроля и надзора -/
noncomputable def «a51-1» : Art := ⟨"K2000000360", "51-1", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("8/1", .inForce), ("8/2", .inForce), ("8/3", .inForce), ("8/4", .inForce), ("9", .inForce), ("9/1", .inForce), ("9/2", .inForce), ("9/3", .inForce), ("9/4", .inForce), ("9/5", .inForce), ("9/6", .inForce), ("9/7", .inForce), ("9/8", .inForce)]⟩
/-- Статья 51-2. Порядок организации плановых проверок -/
noncomputable def «a51-2» : Art := ⟨"K2000000360", "51-2", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 51-3. Порядок организации внеплановых проверок -/
noncomputable def «a51-3» : Art := ⟨"K2000000360", "51-3", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("2/8", .inForce), ("2/9", .inForce), ("2/10", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 51-4. Порядок организации мониторинга -/
noncomputable def «a51-4» : Art := ⟨"K2000000360", "51-4", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 51-5. Акт о назначении проверки, продлении сроков проверки субъекта (объекта) особого контроля и надзора, решение о проведении -/
noncomputable def «a51-5» : Art := ⟨"K2000000360", "51-5", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("7/1", .inForce), ("7/2", .inForce), ("7/3", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce)]⟩
/-- Статья 51-6. Сроки проведения проверки субъекта (объекта) особого контроля и надзора -/
noncomputable def «a51-6» : Art := ⟨"K2000000360", "51-6", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 51-7. Порядок оформления результатов проверки и мониторинга -/
noncomputable def «a51-7» : Art := ⟨"K2000000360", "51-7", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce), ("14", .inForce), ("15", .inForce), ("16", .inForce), ("17", .inForce), ("18", .inForce)]⟩
/-- Статья 51-8. Недействительность проверки или мониторинга -/
noncomputable def «a51-8» : Art := ⟨"K2000000360", "51-8", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 52. Государственный контроль в сфере обращения лекарственных средств и медицинских изделий -/
noncomputable def «a52» : Art := ⟨"K2000000360", "52", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce)]⟩
/-- Статья 53. Должностные лица, осуществляющие государственный контроль в сфере обращения лекарственных средств и медицинских изделий -/
noncomputable def «a53» : Art := ⟨"K2000000360", "53", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)]⟩
/-- Статья 54. Права должностных лиц при осуществлении государственного контроля в сфере обращения лекарственных средств и медицинских  -/
noncomputable def «a54» : Art := ⟨"K2000000360", "54", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce)]⟩
/-- Статья 55. Профилактический контроль в сфере обращения лекарственных средств и медицинских изделий без посещения субъекта (объекта) -/
noncomputable def «a55» : Art := ⟨"K2000000360", "55", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("10/1", .inForce), ("10/2", .inForce)]⟩
/-- Статья 56. Реклама в области здравоохранения -/
noncomputable def «a56» : Art := ⟨"K2000000360", "56", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("3/6", .inForce), ("3/7", .inForce), ("3/8", .inForce), ("3/9", .inForce), ("3/10", .inForce), ("3/11", .inForce), ("3/12", .inForce), ("3/13", .inForce), ("3/14", .inForce), ("3/15", .inForce), ("3/16", .inForce), ("3/17", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 57. Основополагающие принципы цифрового здравоохранения -/
noncomputable def «a57» : Art := ⟨"K2000000360", "57", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/6", .inForce)]⟩
/-- Статья 58. Основные понятия, используемые в настоящей главе -/
noncomputable def «a58» : Art := ⟨"K2000000360", "58", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/6", .inForce), ("0/7", .inForce), ("0/8", .inForce), ("0/9", .inForce), ("0/10", .inForce), ("0/11", .inForce), ("0/12", .inForce), ("0/13", .inForce), ("0/14", .inForce), ("0/15", .inForce), ("0/16", .inForce), ("0/16-1", .inForce), ("0/17", .inForce)]⟩
/-- Статья 59. Деятельность в области цифрового здравоохранения -/
noncomputable def «a59» : Art := ⟨"K2000000360", "59", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 59-1. Уполномоченная организация цифрового здравоохранения -/
noncomputable def «a59-1» : Art := ⟨"K2000000360", "59-1", .inForce, []⟩
/-- Статья 60. Взаимодействие объектов и субъектов цифрового здравоохранения -/
noncomputable def «a60» : Art := ⟨"K2000000360", "60", .inForce, [("1", .inForce), ("1-1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 61. Ответственность субъектов цифрового здравоохранения -/
noncomputable def «a61» : Art := ⟨"K2000000360", "61", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)]⟩
/-- Статья 62. Обеспечение защиты персональных медицинских данных физических лиц -/
noncomputable def «a62» : Art := ⟨"K2000000360", "62", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 63. Субъекты здравоохранения -/
noncomputable def «a63» : Art := ⟨"K2000000360", "63", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 64. Виды медицинской деятельности -/
noncomputable def «a64» : Art := ⟨"K2000000360", "64", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/6", .inForce), ("0/7", .inForce), ("0/8", .inForce), ("0/9", .inForce)]⟩
/-- Статья 65. Развитие инфраструктуры здравоохранения -/
noncomputable def «a65» : Art := ⟨"K2000000360", "65", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 66. Государственно-частное партнерство в области здравоохранения -/
noncomputable def «a66» : Art := ⟨"K2000000360", "66", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("7/1", .inForce), ("7/2", .inForce), ("7/3", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("10/1", .inForce), ("10/2", .inForce), ("10/3", .inForce), ("11", .inForce), ("11/1", .inForce), ("11/2", .inForce), ("11/3", .inForce), ("11/4", .inForce), ("11/5", .inForce), ("11/6", .inForce), ("12", .inForce)]⟩
/-- Статья 67. Источники финансового обеспечения системы здравоохранения -/
noncomputable def «a67» : Art := ⟨"K2000000360", "67", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/5-1", .inForce), ("0/6", .inForce), ("0/7", .inForce)]⟩
/-- Статья 68. Финансирование объемов медицинской помощи -/
noncomputable def «a68» : Art := ⟨"K2000000360", "68", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .inForce)]⟩
/-- Статья 69. Использование источников финансового обеспечения системы здравоохранения -/
noncomputable def «a69» : Art := ⟨"K2000000360", "69", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/4-1", .inForce), ("1/4-2", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("2", .inForce), ("2-1", .inForce), ("3", .inForce), ("4", .inForce), ("4-1", .inForce), ("5", .inForce), ("5-1", .inForce), ("5-2", .inForce), ("6", .inForce)]⟩
/-- Статья 70. Национальные счета здравоохранения -/
noncomputable def «a70» : Art := ⟨"K2000000360", "70", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("3", .inForce)]⟩
/-- Статья 71. Международное сотрудничество в области здравоохранения -/
noncomputable def «a71» : Art := ⟨"K2000000360", "71", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 72. Приоритетные направления международного сотрудничества в области здравоохранения -/
noncomputable def «a72» : Art := ⟨"K2000000360", "72", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/6", .inForce), ("0/7", .inForce), ("0/8", .inForce), ("0/9", .inForce), ("0/10", .inForce), ("0/11", .inForce)]⟩
/-- Статья 73. Экономические и правовые основы международного сотрудничества в области здравоохранения -/
noncomputable def «a73» : Art := ⟨"K2000000360", "73", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)]⟩
/-- Статья 74. Приоритетные направления охраны общественного здоровья -/
noncomputable def «a74» : Art := ⟨"K2000000360", "74", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)]⟩
/-- Статья 75. Статистическое наблюдение в области общественного здравоохранения -/
noncomputable def «a75» : Art := ⟨"K2000000360", "75", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 76. Гарантия обеспечения прав в области здравоохранения -/
noncomputable def «a76» : Art := ⟨"K2000000360", "76", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce)]⟩
/-- Статья 77. Права граждан Республики Казахстан -/
noncomputable def «a77» : Art := ⟨"K2000000360", "77", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce), ("1/16", .inForce), ("1/17", .inForce), ("1/18", .inForce), ("1/19", .inForce), ("1/20", .inForce), ("1/21", .inForce), ("1/22", .inForce), ("1/23", .inForce), ("1-1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce)]⟩
/-- Статья 78. Права детей -/
noncomputable def «a78» : Art := ⟨"K2000000360", "78", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6-1", .inForce), ("7", .inForce), ("8", .inForce)]⟩
/-- Статья 79. Права граждан Республики Казахстан и семьи в сфере охраны репродуктивных прав -/
noncomputable def «a79» : Art := ⟨"K2000000360", "79", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 80. Обязанности граждан Республики Казахстан -/
noncomputable def «a80» : Art := ⟨"K2000000360", "80", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/6", .inForce), ("0/7", .inForce), ("0/8", .inForce)]⟩
/-- Статья 81. Права и обязанности беременных женщин и матерей в сфере охраны здоровья -/
noncomputable def «a81» : Art := ⟨"K2000000360", "81", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("3/6", .inForce), ("3/7", .inForce), ("3/8", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("5", .inForce)]⟩
/-- Статья 82. Обязанности индивидуальных предпринимателей и юридических лиц по охране здоровья работников -/
noncomputable def «a82» : Art := ⟨"K2000000360", "82", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce), ("2", .inForce)]⟩
/-- Статья 83. Права и обязанности кандасов, иностранцев, лиц без гражданства и иных лиц -/
noncomputable def «a83» : Art := ⟨"K2000000360", "83", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 84. Профилактика заболеваний и формирование здорового образа жизни -/
noncomputable def «a84» : Art := ⟨"K2000000360", "84", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 85. Проведение профилактических прививок -/
noncomputable def «a85» : Art := ⟨"K2000000360", "85", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce)]⟩
/-- Статья 86. Медицинский осмотр -/
noncomputable def «a86» : Art := ⟨"K2000000360", "86", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce)]⟩
/-- Статья 87. Скрининговые исследования -/
noncomputable def «a87» : Art := ⟨"K2000000360", "87", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 88. Динамическое наблюдение -/
noncomputable def «a88» : Art := ⟨"K2000000360", "88", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 89. Экспертиза временной нетрудоспособности -/
noncomputable def «a89» : Art := ⟨"K2000000360", "89", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 90. Первая помощь -/
noncomputable def «a90» : Art := ⟨"K2000000360", "90", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 91. Дошкольная и школьная медицина -/
noncomputable def «a91» : Art := ⟨"K2000000360", "91", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("2/8", .inForce), ("2/9", .inForce), ("2/10", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 92. Особенности предоставления услуг по охране репродуктивного и психического здоровья несовершеннолетним в возрасте от деся -/
noncomputable def «a92» : Art := ⟨"K2000000360", "92", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 93. Система государственной санитарно-эпидемиологической службы -/
noncomputable def «a93» : Art := ⟨"K2000000360", "93", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce)]⟩
/-- Статья 94. Государственное санитарно-эпидемиологическое нормирование -/
noncomputable def «a94» : Art := ⟨"K2000000360", "94", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 95. Санитарно-эпидемиологические требования -/
noncomputable def «a95» : Art := ⟨"K2000000360", "95", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce), ("1/16", .inForce), ("1/17", .inForce), ("1/18", .inForce), ("1/19", .inForce), ("1/20", .inForce), ("1/21", .inForce), ("1/22", .inForce), ("1/23", .inForce), ("1/24", .inForce), ("1/25", .inForce), ("1/26", .inForce), ("1/27", .inForce), ("1/28", .inForce), ("1/29", .inForce), ("1/30", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce)]⟩
/-- Статья 95-1. Коллекции патогенных и промышленных микроорганизмов -/
noncomputable def «a95-1» : Art := ⟨"K2000000360", "95-1", .inForce, []⟩
/-- Статья 96. Гигиеническое обучение населения -/
noncomputable def «a96» : Art := ⟨"K2000000360", "96", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce)]⟩
/-- Статья 97. Требования к лицам, осуществляющим деятельность по гигиеническому обучению -/
noncomputable def «a97» : Art := ⟨"K2000000360", "97", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce)]⟩
/-- Статья 98. Профилактика туберкулеза -/
noncomputable def «a98» : Art := ⟨"K2000000360", "98", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("2", .inForce)]⟩
/-- Статья 99. Профилактика ВИЧ-инфекции -/
noncomputable def «a99» : Art := ⟨"K2000000360", "99", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("2", .inForce)]⟩
/-- Статья 100. Обращение медицинских отходов -/
noncomputable def «a100» : Art := ⟨"K2000000360", "100", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 101. Требования к лицам, осуществляющим деятельность по сбору, транспортировке, хранению, обезвреживанию, захоронению и (или) -/
noncomputable def «a101» : Art := ⟨"K2000000360", "101", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 102. Санитарно-противоэпидемические, санитарно-профилактические мероприятия -/
noncomputable def «a102» : Art := ⟨"K2000000360", "102", .inForce, [("1", .inForce), ("2", .inForce), ("2-1", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 103. Санитарная охрана территории Республики Казахстан -/
noncomputable def «a103» : Art := ⟨"K2000000360", "103", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 104. Условия введения ограничительных мероприятий, в том числе карантина, в случае угрозы возникновения эпидемий, инфекционны -/
noncomputable def «a104» : Art := ⟨"K2000000360", "104", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6-1", .inForce), ("7", .inForce), ("7/1", .inForce), ("7/2", .inForce), ("7/3", .inForce), ("7/4", .inForce), ("7/5", .inForce), ("7/6", .inForce), ("7/7", .inForce), ("7/8", .inForce), ("7/9", .inForce)]⟩
/-- Статья 105. Регистрация случаев инфекционных, паразитарных заболеваний и (или) отравлений, неблагоприятных проявлений после иммуниза -/
noncomputable def «a105» : Art := ⟨"K2000000360", "105", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .excluded), ("6", .excluded)]⟩
/-- Статья 106. Регистрация случаев профессиональных заболеваний и (или) отравлений -/
noncomputable def «a106» : Art := ⟨"K2000000360", "106", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .excluded), ("6", .excluded), ("7", .excluded), ("8", .excluded), ("9", .excluded), ("10", .excluded)]⟩
/-- Статья 107. Дезинфекция, дезинсекция и дератизация -/
noncomputable def «a107» : Art := ⟨"K2000000360", "107", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 108. Профилактика неинфекционных заболеваний, в том числе профессиональных заболеваний, и травматизма -/
noncomputable def «a108» : Art := ⟨"K2000000360", "108", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce)]⟩
/-- Статья 108-1. Профилактика и ограничение потребления энергетических напитков -/
noncomputable def «a108-1» : Art := ⟨"K2000000360", "108-1", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("5", .inForce)]⟩
/-- Статья 109. Профилактика зависимости от психоактивных веществ -/
noncomputable def «a109» : Art := ⟨"K2000000360", "109", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/3-1", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce)]⟩
/-- Статья 110. Профилактика и ограничение потребления табачных изделий, в том числе изделий с нагреваемым табаком, табака для кальяна,  -/
noncomputable def «a110» : Art := ⟨"K2000000360", "110", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("2/8", .inForce), ("2/9", .inForce), ("2/10", .inForce), ("2/11", .inForce), ("2/12", .inForce), ("2/13", .inForce), ("2/14", .inForce), ("2/15", .inForce), ("2/16", .inForce), ("2/17", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("5/4", .inForce), ("5/5", .inForce), ("5/6", .inForce), ("5/7", .inForce), ("5/8", .inForce), ("5/9", .inForce), ("5/10", .inForce), ("5/11", .inForce), ("5/12", .inForce), ("5/13", .inForce), ("5/14", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("12/1", .inForce), ("12/2", .inForce), ("12/3", .inForce), ("13", .inForce), ("14", .inForce), ("15", .inForce), ("15/1", .inForce), ("15/2", .inForce), ("15/3", .inForce), ("16", .inForce), ("17", .inForce), ("18", .inForce), ("18/1", .inForce), ("18/2", .inForce)]⟩
/-- Статья 111. Профилактика железодефицитных состояний -/
noncomputable def «a111» : Art := ⟨"K2000000360", "111", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce)]⟩
/-- Статья 112. Профилактика йододефицитных заболеваний -/
noncomputable def «a112» : Art := ⟨"K2000000360", "112", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("4/4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 113. Здоровье населения и окружающая среда -/
noncomputable def «a113» : Art := ⟨"K2000000360", "113", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)]⟩
/-- Статья 114. Санитарно-эпидемиологический мониторинг -/
noncomputable def «a114» : Art := ⟨"K2000000360", "114", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("7/1", .inForce), ("7/2", .inForce), ("7/3", .inForce), ("7/4", .inForce), ("7/5", .inForce), ("7/6", .inForce), ("7/7", .inForce), ("7/8", .inForce), ("8", .inForce), ("9", .inForce), ("9/1", .inForce), ("9/2", .inForce), ("10", .inForce), ("11", .inForce)]⟩
/-- Статья 115. Организация медицинской помощи -/
noncomputable def «a115» : Art := ⟨"K2000000360", "115", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("2/8", .inForce), ("2/9", .inForce), ("2/10", .inForce), ("2/11", .inForce), ("3", .inForce)]⟩
/-- Статья 116. Уровни оказания медицинской помощи -/
noncomputable def «a116» : Art := ⟨"K2000000360", "116", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce)]⟩
/-- Статья 117. Формы медицинской помощи -/
noncomputable def «a117» : Art := ⟨"K2000000360", "117", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce)]⟩
/-- Статья 118. Условия оказания медицинской помощи -/
noncomputable def «a118» : Art := ⟨"K2000000360", "118", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 119. Особенности организации медицинской помощи на уровне сельского здравоохранения -/
noncomputable def «a119» : Art := ⟨"K2000000360", "119", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 120. Виды медицинской помощи -/
noncomputable def «a120» : Art := ⟨"K2000000360", "120", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/6", .inForce)]⟩
/-- Статья 121. Скорая медицинская помощь -/
noncomputable def «a121» : Art := ⟨"K2000000360", "121", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 122. Доврачебная медицинская помощь -/
noncomputable def «a122» : Art := ⟨"K2000000360", "122", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 123. Первичная медико-санитарная помощь -/
noncomputable def «a123» : Art := ⟨"K2000000360", "123", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 124. Специализированная, в том числе высокотехнологичная, медицинская помощь -/
noncomputable def «a124» : Art := ⟨"K2000000360", "124", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 125. Медицинская реабилитация -/
noncomputable def «a125» : Art := ⟨"K2000000360", "125", .inForce, [("1", .inForce), ("2", .inForce), ("2-1", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 126. Паллиативная медицинская помощь -/
noncomputable def «a126» : Art := ⟨"K2000000360", "126", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 127. Сестринская деятельность -/
noncomputable def «a127» : Art := ⟨"K2000000360", "127", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 128. Интегрированная модель оказания медицинской помощи -/
noncomputable def «a128» : Art := ⟨"K2000000360", "128", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 129. Особенности оказания дистанционных медицинских услуг -/
noncomputable def «a129» : Art := ⟨"K2000000360", "129", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 130. Лабораторная диагностика -/
noncomputable def «a130» : Art := ⟨"K2000000360", "130", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 131. Патологоанатомическая диагностика -/
noncomputable def «a131» : Art := ⟨"K2000000360", "131", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)]⟩
/-- Статья 132. Традиционная медицина. Целительство -/
noncomputable def «a132» : Art := ⟨"K2000000360", "132", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 133. Оценка технологий здравоохранения -/
noncomputable def «a133» : Art := ⟨"K2000000360", "133", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 134. Права пациентов -/
noncomputable def «a134» : Art := ⟨"K2000000360", "134", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 135. Обязанности пациентов -/
noncomputable def «a135» : Art := ⟨"K2000000360", "135", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce)]⟩
/-- Статья 136. Право на отказ от медицинской помощи -/
noncomputable def «a136» : Art := ⟨"K2000000360", "136", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 137. Оказание медицинской помощи без согласия пациента -/
noncomputable def «a137» : Art := ⟨"K2000000360", "137", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 138. Требования к разработке стандартов организации оказания медицинской помощи -/
noncomputable def «a138» : Art := ⟨"K2000000360", "138", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("3", .inForce)]⟩
/-- Статья 139. Военно-медицинское (медицинское) обеспечение военнослужащих, кандидатов в космонавты, космонавтов, сотрудников специальн -/
noncomputable def «a139» : Art := ⟨"K2000000360", "139", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 140. Военно-врачебная экспертиза -/
noncomputable def «a140» : Art := ⟨"K2000000360", "140", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 141. Судебно-медицинская, судебно-психиатрическая и судебно-наркологическая экспертизы -/
noncomputable def «a141» : Art := ⟨"K2000000360", "141", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 142. Оказание медицинской помощи отдельным категориям государственных служащих и граждан Республики Казахстан -/
noncomputable def «a142» : Art := ⟨"K2000000360", "142", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 142-1. Медицинское освидетельствование государственных служащих на предмет употребления наркотических средств, психотропных вещ -/
noncomputable def «a142-1» : Art := ⟨"K2000000360", "142-1", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 143. Оказание медицинской помощи лицам, задержанным, заключенным под стражу, помещенным в специальные учреждения, содержащимс -/
noncomputable def «a143» : Art := ⟨"K2000000360", "143", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 144. Оказание медицинской помощи спортсменам и тренерам -/
noncomputable def «a144» : Art := ⟨"K2000000360", "144", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 145. Порядок хирургического вмешательства, переливания крови, ее компонентов и применения инвазивных методов диагностики -/
noncomputable def «a145» : Art := ⟨"K2000000360", "145", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 146. Вспомогательные репродуктивные методы и технологии -/
noncomputable def «a146» : Art := ⟨"K2000000360", "146", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 147. Клонирование -/
noncomputable def «a147» : Art := ⟨"K2000000360", "147", .inForce, []⟩
/-- Статья 148. Донорство половых клеток, тканей репродуктивных органов -/
noncomputable def «a148» : Art := ⟨"K2000000360", "148", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 149. Использование контрацепции -/
noncomputable def «a149» : Art := ⟨"K2000000360", "149", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 150. Искусственное прерывание беременности -/
noncomputable def «a150» : Art := ⟨"K2000000360", "150", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 151. Хирургическая стерилизация -/
noncomputable def «a151» : Art := ⟨"K2000000360", "151", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 152. Химическая кастрация -/
noncomputable def «a152» : Art := ⟨"K2000000360", "152", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 153. Определение биологической смерти, необратимой гибели головного мозга. Условия продолжения, прекращения искусственных мер -/
noncomputable def «a153» : Art := ⟨"K2000000360", "153", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce)]⟩
/-- Статья 154. Эвтаназия -/
noncomputable def «a154» : Art := ⟨"K2000000360", "154", .inForce, []⟩
/-- Статья 155. Анатомический дар -/
noncomputable def «a155» : Art := ⟨"K2000000360", "155", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 156. Изменение половой принадлежности -/
noncomputable def «a156» : Art := ⟨"K2000000360", "156", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 157. Оказание медицинской помощи лицам, больным туберкулезом -/
noncomputable def «a157» : Art := ⟨"K2000000360", "157", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 158. Основание и порядок направления лиц, больных туберкулезом, на принудительное лечение -/
noncomputable def «a158» : Art := ⟨"K2000000360", "158", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
/-- Статья 159. Социальная и правовая защита лиц, больных или переболевших туберкулезом -/
noncomputable def «a159» : Art := ⟨"K2000000360", "159", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 160. Оказание медицинской помощи лицам, зараженным ВИЧ-инфекцией -/
noncomputable def «a160» : Art := ⟨"K2000000360", "160", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 161. Социальная и правовая защита лиц, зараженных ВИЧ-инфекцией -/
noncomputable def «a161» : Art := ⟨"K2000000360", "161", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 162. Обследование на ВИЧ-инфекцию -/
noncomputable def «a162» : Art := ⟨"K2000000360", "162", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 163. Права лиц с психическими, поведенческими расстройствами (заболеваниями) -/
noncomputable def «a163» : Art := ⟨"K2000000360", "163", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce)]⟩
/-- Статья 164. Защита прав и интересов лиц с психическими, поведенческими расстройствами (заболеваниями) -/
noncomputable def «a164» : Art := ⟨"K2000000360", "164", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 165. Организация медицинской помощи в области психического здоровья лицам с психическими, поведенческими расстройствами (забо -/
noncomputable def «a165» : Art := ⟨"K2000000360", "165", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)]⟩
/-- Статья 166. Психиатрическое освидетельствование -/
noncomputable def «a166» : Art := ⟨"K2000000360", "166", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce)]⟩
/-- Статья 167. Оказание медицинской помощи лицам с психическими, поведенческими расстройствами (заболеваниями) -/
noncomputable def «a167» : Art := ⟨"K2000000360", "167", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)]⟩
/-- Статья 168. Госпитализация в стационар организации, оказывающей медицинскую помощь в области психического здоровья лицам с психическ -/
noncomputable def «a168» : Art := ⟨"K2000000360", "168", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)]⟩
/-- Статья 169. Выписка из стационара организации, оказывающей медицинскую помощь в области психического здоровья лицам с психическими,  -/
noncomputable def «a169» : Art := ⟨"K2000000360", "169", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 170. Принудительные меры медицинского характера в отношении лица с психическими, поведенческими расстройствами (заболеваниями -/
noncomputable def «a170» : Art := ⟨"K2000000360", "170", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
/-- Статья 171. Принудительные меры медицинского характера в отношении лица с психическими, поведенческими расстройствами (заболеваниями -/
noncomputable def «a171» : Art := ⟨"K2000000360", "171", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("4/4", .inForce), ("4/5", .inForce), ("4/6", .inForce), ("4/7", .inForce), ("4/8", .inForce), ("4/9", .inForce), ("4/10", .inForce), ("4/11", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("5/4", .inForce), ("5/5", .inForce), ("5/6", .inForce)]⟩
/-- Статья 172. Оформление лица с психическим, поведенческим расстройством (заболеванием), связанным с употреблением психоактивных вещес -/
noncomputable def «a172» : Art := ⟨"K2000000360", "172", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 173. Организация принудительного лечения лица с психическим, поведенческим расстройством (заболеванием), связанным с употребл -/
noncomputable def «a173» : Art := ⟨"K2000000360", "173", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
/-- Статья 174. Выписка лица с психическим, поведенческим расстройством (заболеванием), связанным с употреблением психоактивных веществ, -/
noncomputable def «a174» : Art := ⟨"K2000000360", "174", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 175. Меры обеспечения безопасности при оказании медицинской помощи в области психического здоровья -/
noncomputable def «a175» : Art := ⟨"K2000000360", "175", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 176. Динамическое наблюдение за лицами с психическими, поведенческими расстройствами (заболеваниями) -/
noncomputable def «a176» : Art := ⟨"K2000000360", "176", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 176-1. Консультативное наблюдение за лицом с психическими, поведенческими расстройствами (заболеваниями) -/
noncomputable def «a176-1» : Art := ⟨"K2000000360", "176-1", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 177. Оказание медицинской помощи при орфанных заболеваниях -/
noncomputable def «a177» : Art := ⟨"K2000000360", "177", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("4", .inForce)]⟩
/-- Статья 178. Центры временной адаптации и детоксикации -/
noncomputable def «a178» : Art := ⟨"K2000000360", "178", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 179. Основания помещения лиц в центры временной адаптации и детоксикации -/
noncomputable def «a179» : Art := ⟨"K2000000360", "179", .inForce, []⟩
/-- Статья 180. Прием и регистрация лиц, помещаемых в центры временной адаптации и детоксикации -/
noncomputable def «a180» : Art := ⟨"K2000000360", "180", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 181. Режим содержания в центрах временной адаптации и детоксикации -/
noncomputable def «a181» : Art := ⟨"K2000000360", "181", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 182. Права и обязанности лиц, помещаемых в центры временной адаптации и детоксикации -/
noncomputable def «a182» : Art := ⟨"K2000000360", "182", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)]⟩
/-- Статья 183. Освобождение лиц, помещенных в центры временной адаптации и детоксикации -/
noncomputable def «a183» : Art := ⟨"K2000000360", "183", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 184. Национальный превентивный механизм -/
noncomputable def «a184» : Art := ⟨"K2000000360", "184", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 185. Координационный совет -/
noncomputable def «a185» : Art := ⟨"K2000000360", "185", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("3", .inForce)]⟩
/-- Статья 186. Требования к участникам национального превентивного механизма -/
noncomputable def «a186» : Art := ⟨"K2000000360", "186", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce)]⟩
/-- Статья 187. Права участника национального превентивного механизма -/
noncomputable def «a187» : Art := ⟨"K2000000360", "187", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce)]⟩
/-- Статья 188. Обязанности участника национального превентивного механизма -/
noncomputable def «a188» : Art := ⟨"K2000000360", "188", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 189. Прекращение полномочий участника национального превентивного механизма -/
noncomputable def «a189» : Art := ⟨"K2000000360", "189", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/6", .inForce), ("0/7", .inForce)]⟩
/-- Статья 190. Виды и периодичность превентивных посещений -/
noncomputable def «a190» : Art := ⟨"K2000000360", "190", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)]⟩
/-- Статья 191. Порядок превентивных посещений -/
noncomputable def «a191» : Art := ⟨"K2000000360", "191", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 192. Ежегодный консолидированный доклад участников национального превентивного механизма -/
noncomputable def «a192» : Art := ⟨"K2000000360", "192", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .inForce)]⟩
/-- Статья 193. Конфиденциальность -/
noncomputable def «a193» : Art := ⟨"K2000000360", "193", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 194. Взаимодействие уполномоченных государственных органов с участниками национального превентивного механизма -/
noncomputable def «a194» : Art := ⟨"K2000000360", "194", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 195. Объемы медицинской помощи -/
noncomputable def «a195» : Art := ⟨"K2000000360", "195", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce)]⟩
/-- Статья 196. Гарантированный объем бесплатной медицинской помощи -/
noncomputable def «a196» : Art := ⟨"K2000000360", "196", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("3/6", .inForce), ("3/7", .inForce), ("3/8", .inForce), ("3/9", .inForce), ("3/10", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("5", .inForce)]⟩
/-- Статья 197. Принципы формирования гарантированного объема бесплатной медицинской помощи и медицинской помощи в системе обязательного -/
noncomputable def «a197» : Art := ⟨"K2000000360", "197", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 198. Цели оказания медицинской помощи в рамках гарантированного объема бесплатной медицинской помощи и медицинской помощи в с -/
noncomputable def «a198» : Art := ⟨"K2000000360", "198", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/6", .inForce)]⟩
/-- Статья 199. Минимальные социальные стандарты в сфере здравоохранения -/
noncomputable def «a199» : Art := ⟨"K2000000360", "199", .inForce, []⟩
/-- Статья 200. Медицинская помощь в системе обязательного социального медицинского страхования -/
noncomputable def «a200» : Art := ⟨"K2000000360", "200", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .inForce)]⟩
/-- Статья 201. Медицинская помощь в рамках добровольного медицинского страхования -/
noncomputable def «a201» : Art := ⟨"K2000000360", "201", .inForce, []⟩
/-- Статья 201-1. Медицинская помощь в рамках вмененного медицинского страхования -/
noncomputable def «a201-1» : Art := ⟨"K2000000360", "201-1", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("6", .inForce)]⟩
/-- Статья 202. Медицинская помощь, предоставляемая за счет оказания платных услуг и иных источников -/
noncomputable def «a202» : Art := ⟨"K2000000360", "202", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("3/6", .inForce), ("3/7", .inForce), ("3/8", .inForce), ("3/9", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)]⟩
/-- Статья 203. Донорство, заготовка крови, ее компонентов и производство препаратов крови -/
noncomputable def «a203» : Art := ⟨"K2000000360", "203", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce)]⟩
/-- Статья 204. Организации здравоохранения и иные организации, осуществляющие деятельность в сфере донорства, заготовки крови, ее компо -/
noncomputable def «a204» : Art := ⟨"K2000000360", "204", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("4", .inForce)]⟩
/-- Статья 205. Обеспечение безопасности и качества донорской крови, ее компонентов и препаратов -/
noncomputable def «a205» : Art := ⟨"K2000000360", "205", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 206. Права и обязанности доноров крови и ее компонентов -/
noncomputable def «a206» : Art := ⟨"K2000000360", "206", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("3", .inForce)]⟩
/-- Статья 207. Медицинское обследование донора -/
noncomputable def «a207» : Art := ⟨"K2000000360", "207", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 208. Гарантии, предоставляемые донору, права и обязанности работодателей и организаций по развитию донорства крови и ее компо -/
noncomputable def «a208» : Art := ⟨"K2000000360", "208", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("10/1", .inForce), ("10/2", .inForce), ("10/3", .inForce), ("10/4", .inForce), ("11", .inForce)]⟩
/-- Статья 209. Трансплантация органов (части органа) и (или) тканей (части ткани) и условия их изъятия -/
noncomputable def «a209» : Art := ⟨"K2000000360", "209", .inForce, [("1", .inForce), ("2", .inForce), ("2-1", .inForce), ("2-2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("4/4", .inForce), ("4/5", .inForce), ("4/6", .inForce), ("5", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("6/3", .inForce), ("6/4", .inForce), ("7", .inForce), ("8", .inForce)]⟩
/-- Статья 210. Порядок трансплантации органов (части органа) и (или) тканей (части ткани) от прижизненного донора -/
noncomputable def «a210» : Art := ⟨"K2000000360", "210", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 211. Координация и сопровождение трансплантации органов (части органа) и (или) тканей (части ткани) -/
noncomputable def «a211» : Art := ⟨"K2000000360", "211", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 212. Порядок трансплантации органов (части органа) и (или) тканей (части ткани) от посмертного донора -/
noncomputable def «a212» : Art := ⟨"K2000000360", "212", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 213. Права донора и реципиента органов (части органа) и (или) тканей (части ткани) -/
noncomputable def «a213» : Art := ⟨"K2000000360", "213", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("3", .inForce)]⟩
/-- Статья 214. Обязанности работодателей и руководителей организаций по созданию условий, обеспечивающих развитие донорства органов (ча -/
noncomputable def «a214» : Art := ⟨"K2000000360", "214", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 215. Регистр доноров гемопоэтических стволовых клеток (костного мозга) -/
noncomputable def «a215» : Art := ⟨"K2000000360", "215", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 216. Трансплантация искусственных органов (части органа) и (или) тканей (части ткани) -/
noncomputable def «a216» : Art := ⟨"K2000000360", "216", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 217. Основания для ввоза, вывоза органов (части органа) и (или) тканей (части ткани) человека, гемопоэтических стволовых клет -/
noncomputable def «a217» : Art := ⟨"K2000000360", "217", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("6/3", .inForce), ("6/4", .inForce), ("6/5", .inForce), ("6/6", .inForce), ("6/7", .inForce), ("7", .inForce), ("8", .inForce)]⟩
/-- Статья 218. Основания для ввоза, вывоза крови и ее компонентов, образцов биологических материалов человека -/
noncomputable def «a218» : Art := ⟨"K2000000360", "218", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("2/8", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 219. Порядок ввоза, вывоза органов (части органа) и (или) тканей (части ткани) человека, крови и ее компонентов -/
noncomputable def «a219» : Art := ⟨"K2000000360", "219", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 220. Субъекты образовательной деятельности в области здравоохранения и условия ее осуществления -/
noncomputable def «a220» : Art := ⟨"K2000000360", "220", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce)]⟩
/-- Статья 221. Особенности образовательной деятельности в области здравоохранения -/
noncomputable def «a221» : Art := ⟨"K2000000360", "221", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 221-1. Интернатура -/
noncomputable def «a221-1» : Art := ⟨"K2000000360", "221-1", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 222. Резидентура -/
noncomputable def «a222» : Art := ⟨"K2000000360", "222", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 223. Оценка обучающихся, выпускников по программам медицинского образования и специалистов в области здравоохранения -/
noncomputable def «a223» : Art := ⟨"K2000000360", "223", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 224. Профессиональная клятва медицинского работника Республики Казахстан -/
noncomputable def «a224» : Art := ⟨"K2000000360", "224", .inForce, []⟩
/-- Статья 225. Субъекты научной деятельности -/
noncomputable def «a225» : Art := ⟨"K2000000360", "225", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 226. Управление научной деятельностью -/
noncomputable def «a226» : Art := ⟨"K2000000360", "226", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce)]⟩
/-- Статья 227. Биомедицинские исследования -/
noncomputable def «a227» : Art := ⟨"K2000000360", "227", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("5/4", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("6/3", .inForce), ("6/4", .inForce), ("6/5", .inForce), ("6/6", .inForce), ("6/7", .inForce), ("6/8", .inForce), ("7", .inForce), ("7/1", .inForce), ("7/2", .inForce), ("7/3", .inForce), ("7/4", .inForce), ("8", .inForce), ("8/1", .inForce), ("8/2", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce)]⟩
/-- Статья 228. Комиссии по биоэтике -/
noncomputable def «a228» : Art := ⟨"K2000000360", "228", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("3/6", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("6/3", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)]⟩
/-- Статья 229. Биобанки -/
noncomputable def «a229» : Art := ⟨"K2000000360", "229", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 230. Виды фармацевтической деятельности -/
noncomputable def «a230» : Art := ⟨"K2000000360", "230", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/6", .inForce), ("0/7", .inForce), ("0/8", .inForce)]⟩
/-- Статья 231. Производство лекарственных средств и медицинских изделий -/
noncomputable def «a231» : Art := ⟨"K2000000360", "231", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)]⟩
/-- Статья 232. Изготовление лекарственных препаратов и медицинских изделий -/
noncomputable def «a232» : Art := ⟨"K2000000360", "232", .inForce, []⟩
/-- Статья 233. Оптовая и розничная реализация лекарственных средств и медицинских изделий -/
noncomputable def «a233» : Art := ⟨"K2000000360", "233", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("4/4", .inForce), ("4/5", .inForce), ("4/6", .inForce), ("4-1", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 234. Система сферы обращения лекарственных средств и медицинских изделий -/
noncomputable def «a234» : Art := ⟨"K2000000360", "234", .excluded, []⟩
/-- Статья 235. Разработка лекарственных средств и медицинских изделий -/
noncomputable def «a235» : Art := ⟨"K2000000360", "235", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 236. Доклинические (неклинические) исследования лекарственных средств и исследования (испытания) оценки биологического действ -/
noncomputable def «a236» : Art := ⟨"K2000000360", "236", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 237. Технические испытания медицинских изделий -/
noncomputable def «a237» : Art := ⟨"K2000000360", "237", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 238. Клинические исследования лекарственных средств, медицинских изделий и клинико-лабораторные испытания медицинских изделий -/
noncomputable def «a238» : Art := ⟨"K2000000360", "238", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 239. Экспертиза лекарственных средств и медицинских изделий -/
noncomputable def «a239» : Art := ⟨"K2000000360", "239", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("4/4", .inForce), ("4/5", .inForce), ("4/6", .inForce), ("4/7", .inForce), ("4/8", .inForce), ("4/9", .inForce), ("4/10", .inForce), ("4/11", .inForce), ("4/12", .inForce), ("4/13", .inForce), ("4/14", .inForce), ("4/15", .inForce), ("4/16", .inForce), ("4/17", .inForce)]⟩
/-- Статья 240. Государственная фармакопея Республики Казахстан -/
noncomputable def «a240» : Art := ⟨"K2000000360", "240", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
/-- Статья 241. Оценка качества лекарственных средств и медицинских изделий, зарегистрированных в Республике Казахстан -/
noncomputable def «a241» : Art := ⟨"K2000000360", "241", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 242. Маркировка лекарственных средств и медицинских изделий -/
noncomputable def «a242» : Art := ⟨"K2000000360", "242", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 243. Применение лекарственных средств передовой терапии -/
noncomputable def «a243» : Art := ⟨"K2000000360", "243", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("6/3", .inForce), ("7", .inForce)]⟩
/-- Статья 244. Фармацевтический инспекторат по надлежащим фармацевтическим практикам -/
noncomputable def «a244» : Art := ⟨"K2000000360", "244", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)]⟩
/-- Статья 245. Государственное регулирование цен на лекарственные средства и медицинские изделия -/
noncomputable def «a245» : Art := ⟨"K2000000360", "245", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 246. Закуп лекарственных средств и медицинских изделий, предназначенных для оказания минимального, базового и дополнительного -/
noncomputable def «a246» : Art := ⟨"K2000000360", "246", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce)]⟩
/-- Статья 247. Единый дистрибьютор -/
noncomputable def «a247» : Art := ⟨"K2000000360", "247", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/6", .inForce), ("0/7", .inForce), ("0/8", .inForce), ("0/9", .inForce)]⟩
/-- Статья 248. Принципы закупа лекарственных средств и медицинских изделий единым дистрибьютором -/
noncomputable def «a248» : Art := ⟨"K2000000360", "248", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce)]⟩
/-- Статья 249. Полномочия единого оператора -/
noncomputable def «a249» : Art := ⟨"K2000000360", "249", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce), ("0/6", .inForce), ("0/7", .inForce)]⟩
/-- Статья 250. Хранение, транспортировка и уничтожение лекарственных средств и медицинских изделий -/
noncomputable def «a250» : Art := ⟨"K2000000360", "250", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 251. Порядок ввоза лекарственных средств и медицинских изделий на территорию Республики Казахстан -/
noncomputable def «a251» : Art := ⟨"K2000000360", "251", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("3/6", .inForce), ("3/7", .inForce), ("3/8", .inForce), ("3/9", .inForce), ("3/10", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 252. Лица, которым разрешен ввоз лекарственных средств и медицинских изделий на территорию Республики Казахстан -/
noncomputable def «a252» : Art := ⟨"K2000000360", "252", .inForce, [("0/1", .inForce), ("0/2", .inForce), ("0/3", .inForce), ("0/4", .inForce), ("0/5", .inForce)]⟩
/-- Статья 253. Ввоз лекарственных средств и медицинских изделий, а также биологического материала доклинических (неклинических) и клини -/
noncomputable def «a253» : Art := ⟨"K2000000360", "253", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce)]⟩
/-- Статья 254. Взаимодействие уполномоченного органа и уполномоченного органа в сфере таможенного дела -/
noncomputable def «a254» : Art := ⟨"K2000000360", "254", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 255. Порядок вывоза лекарственных средств и медицинских изделий, а также биологического материала доклинических (неклинически -/
noncomputable def «a255» : Art := ⟨"K2000000360", "255", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce)]⟩
/-- Статья 256. Монтаж, ремонт, техническое и метрологическое обслуживание медицинской техники -/
noncomputable def «a256» : Art := ⟨"K2000000360", "256", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 257. Общие требования к эффективности, безопасности и качеству медицинских изделий -/
noncomputable def «a257» : Art := ⟨"K2000000360", "257", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 258. Классификация безопасности и переклассификация безопасности медицинских изделий в зависимости от степени потенциального  -/
noncomputable def «a258» : Art := ⟨"K2000000360", "258", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
/-- Статья 259. Приостановление, запрещение или изъятие из обращения либо ограничение применения лекарственных средств и медицинских изд -/
noncomputable def «a259» : Art := ⟨"K2000000360", "259", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("2", .inForce)]⟩
/-- Статья 260. Фальсифицированные, контрафактные лекарственные средства и медицинские изделия -/
noncomputable def «a260» : Art := ⟨"K2000000360", "260", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 261. Фармаконадзор и мониторинг безопасности, качества и эффективности медицинских изделий -/
noncomputable def «a261» : Art := ⟨"K2000000360", "261", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
/-- Статья 262. Информация о лекарственных средствах и медицинских изделиях -/
noncomputable def «a262» : Art := ⟨"K2000000360", "262", .inForce, []⟩
/-- Статья 263. Казахстанский национальный лекарственный формуляр -/
noncomputable def «a263» : Art := ⟨"K2000000360", "263", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .excluded)]⟩
/-- Статья 264. Рациональное использование лекарственных средств -/
noncomputable def «a264» : Art := ⟨"K2000000360", "264", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 265. Этика продвижения лекарственных средств и медицинских изделий -/
noncomputable def «a265» : Art := ⟨"K2000000360", "265", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("4", .inForce)]⟩
/-- Статья 266. Национальная система учета кадровых ресурсов в области здравоохранения -/
noncomputable def «a266» : Art := ⟨"K2000000360", "266", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 267. Особенности отраслевой системы квалификаций в области здравоохранения -/
noncomputable def «a267» : Art := ⟨"K2000000360", "267", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce)]⟩
/-- Статья 268. Принципы реализации кадровой политики в области здравоохранения -/
noncomputable def «a268» : Art := ⟨"K2000000360", "268", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce)]⟩
/-- Статья 269. Непрерывное профессиональное развитие работников системы здравоохранения -/
noncomputable def «a269» : Art := ⟨"K2000000360", "269", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
/-- Статья 270. Статус медицинских и фармацевтических работников и их права -/
noncomputable def «a270» : Art := ⟨"K2000000360", "270", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/3-1", .inForce), ("1/3-2", .inForce), ("1/3-3", .inForce), ("1/3-4", .inForce), ("1/3-5", .inForce), ("1/3-6", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("2", .excluded), ("3", .inForce), ("4", .inForce), ("5", .excluded)]⟩
/-- Статья 270-1. Страхование профессиональной ответственности медицинских работников -/
noncomputable def «a270-1» : Art := ⟨"K2000000360", "270-1", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 270-2. Независимая экспертная комиссия. Заключение независимой экспертной комиссии -/
noncomputable def «a270-2» : Art := ⟨"K2000000360", "270-2", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce)]⟩
/-- Статья 270-3. Анализ фактов наступления медицинского инцидента и страховых случаев -/
noncomputable def «a270-3» : Art := ⟨"K2000000360", "270-3", .inForce, [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce)]⟩
/-- Статья 270-4. Минимальные размеры страховых премий (взносов) и размеры страховых выплат по договору сострахования профессиональной отв -/
noncomputable def «a270-4» : Art := ⟨"K2000000360", "270-4", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("4", .inForce)]⟩
/-- Статья 271. Обязанности медицинских и фармацевтических работников -/
noncomputable def «a271» : Art := ⟨"K2000000360", "271", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce)]⟩
/-- Статья 272. Социальные гарантии. Социальная защита медицинских и фармацевтических работников -/
noncomputable def «a272» : Art := ⟨"K2000000360", "272", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("3", .inForce), ("3-1", .inForce), ("3-2", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce)]⟩
/-- Статья 273. Тайна медицинского работника -/
noncomputable def «a273» : Art := ⟨"K2000000360", "273", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("4/4", .inForce), ("4/5", .inForce), ("4/6", .inForce), ("4/7", .inForce), ("4/8", .inForce), ("4/9", .inForce), ("4/10", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("6", .inForce), ("7", .inForce)]⟩
/-- Статья 274. Кодекс чести медицинских и фармацевтических работников Республики Казахстан -/
noncomputable def «a274» : Art := ⟨"K2000000360", "274", .inForce, [("1", .inForce), ("2", .inForce)]⟩
/-- Статья 275. Ответственность за нарушение законодательства Республики Казахстан в области здравоохранения -/
noncomputable def «a275» : Art := ⟨"K2000000360", "275", .inForce, []⟩
/-- Статья 276. Порядок введения в действие настоящего Кодекса -/
noncomputable def «a276» : Art := ⟨"K2000000360", "276", .inForce, [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .excluded), ("1-1", .inForce), ("2", .excluded), ("3", .excluded), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("1", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce)]⟩

end KzLaw.Acts.K2000000360
