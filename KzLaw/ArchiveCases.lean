import KzLaw.Addresses

/-! Архивная налоговая компиляция T090000099_.
Проверяется обращение к файлам, без вывода о юридической силе. -/
namespace KzLaw.ArchiveCases
open KzLaw.Addresses
set_option maxRecDepth 30000
set_option maxHeartbeats 18000000
def pages := a_T090000099_
def printedAt (k : String) :=
  (pages.filter (fun p => p.fileKey == k)).map (·.printed)
def keysFor (a : String) :=
  (pages.filter (fun p => p.printed == a)).map Page.fileKey

theorem file_11_2 :
    printedAt "11-2" = ["11"] ∧
    keysFor "11-2" = ["11-2-2","11-2-3","11-2-4"] ∧
    resolve pages "11-2" "" "" = .many := by decide +kernel

theorem file_48_2 :
    printedAt "48-2" = ["48"] ∧
    keysFor "48-2" = ["48-2-2","48-2-3","48-2-4"] ∧
    resolve pages "48-2" "" "" = .many := by decide +kernel

theorem repeated :
    pages.length = 3443 ∧ (keysFor "12").length = 36 ∧
    resolve pages "12" "" "" = .many := by decide +kernel

end KzLaw.ArchiveCases
