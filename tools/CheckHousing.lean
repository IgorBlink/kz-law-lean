import KzLaw.Housing22
open KzLaw.Housing22

def main (args : List String) : IO Unit := do
  unless original.toList.map Char.toNat == x && second.toList.map Char.toNat == y &&
      displaced.toList.map Char.toNat == moved do throw (IO.userError "Различаются коды символов")
  unless evidenceCheck do throw (IO.userError "Не совпали координаты")
  match args with
  | [] => IO.println "Проверены встроенные строки. Архивы не переданы."
  | [law,lex] =>
    let first ← read (law ++ "/ru/zakony/1997/Z970000094_.md") [1011,1013,1015,1017]
    let other ← read (lex ++ "/законы/1997/94-о-жилищных-отношениях/преамбула.md") [405,406,407,408]
    unless first == original :: remaining && other == second :: remaining do
      throw (IO.userError "Сверьте версии двух архивов и положение четырёх абзацев")
    IO.println "Четыре абзаца сверены в обеих копиях. В трёх текст совпадает."
  | _ => throw (IO.userError "Usage: lake env lean --run tools/CheckHousing.lean [LawCodex/kz lexifina/kazakhstan-law]")
  IO.println "Статья 22 · 323 символа · 14 символов сместились с индекса 91 на 268 и полностью восстанавливаются."
