import KzLaw.Clauses.C0
import KzLaw.Clauses.C1
import KzLaw.Clauses.C2
import KzLaw.Clauses.C3
import KzLaw.Clauses.C4
import KzLaw.Clauses.C5
import KzLaw.Clauses.C6
import KzLaw.Clauses.C7
import KzLaw.Clauses.C8
import KzLaw.Clauses.C9
import KzLaw.Clauses.C10
import KzLaw.Clauses.C11
import KzLaw.Clauses.C12
import KzLaw.Clauses.C13
import KzLaw.Clauses.C14
import KzLaw.Clauses.C15
import KzLaw.Clauses.C16
import KzLaw.Clauses.C17
import KzLaw.Clauses.C18
import KzLaw.Clauses.C19
import KzLaw.Clauses.C20
import KzLaw.Clauses.C21
import KzLaw.Clauses.C22
import KzLaw.Clauses.C23
import KzLaw.Clauses.C24
import KzLaw.Clauses.C25
import KzLaw.Clauses.C26
import KzLaw.Clauses.C27
import KzLaw.Clauses.C28
import KzLaw.Clauses.C29
import KzLaw.Clauses.C30
import KzLaw.Clauses.C31
import KzLaw.Clauses.C32
import KzLaw.Clauses.C33
import KzLaw.Clauses.C34
import KzLaw.Clauses.C35
import KzLaw.Clauses.C36
import KzLaw.Clauses.C37
import KzLaw.Clauses.C38
import KzLaw.Clauses.C39
import KzLaw.Clauses.C40
import KzLaw.Clauses.C41
import KzLaw.Clauses.C42
import KzLaw.Clauses.C43
import KzLaw.Clauses.C44
import KzLaw.Clauses.C45
import KzLaw.Clauses.C46
import KzLaw.Clauses.C47
import KzLaw.Clauses.C48
import KzLaw.Clauses.C49
import KzLaw.Clauses.C50
import KzLaw.Clauses.C51
import KzLaw.Clauses.C52
import KzLaw.Clauses.C53
import KzLaw.Clauses.C54
import KzLaw.Clauses.C55

namespace KzLaw.Clauses
set_option maxRecDepth 8000
set_option maxHeartbeats 18000000
noncomputable def registry := [C0.entries, C1.entries, C2.entries, C3.entries, C4.entries, C5.entries, C6.entries, C7.entries, C8.entries, C9.entries, C10.entries, C11.entries, C12.entries, C13.entries, C14.entries, C15.entries, C16.entries, C17.entries, C18.entries, C19.entries, C20.entries, C21.entries, C22.entries, C23.entries, C24.entries, C25.entries, C26.entries, C27.entries, C28.entries, C29.entries, C30.entries, C31.entries, C32.entries, C33.entries, C34.entries, C35.entries, C36.entries, C37.entries, C38.entries, C39.entries, C40.entries, C41.entries, C42.entries, C43.entries, C44.entries, C45.entries, C46.entries, C47.entries, C48.entries, C49.entries, C50.entries, C51.entries, C52.entries, C53.entries, C54.entries, C55.entries]
theorem verified : registry.all (fun es => es.all Entry.valid) = true := by
  simp only [registry,List.all_nil,List.all_cons,Bool.and_self,C0.verified, C1.verified, C2.verified, C3.verified, C4.verified, C5.verified, C6.verified, C7.verified, C8.verified, C9.verified, C10.verified, C11.verified, C12.verified, C13.verified, C14.verified, C15.verified, C16.verified, C17.verified, C18.verified, C19.verified, C20.verified, C21.verified, C22.verified, C23.verified, C24.verified, C25.verified, C26.verified, C27.verified, C28.verified, C29.verified, C30.verified, C31.verified, C32.verified, C33.verified, C34.verified, C35.verified, C36.verified, C37.verified, C38.verified, C39.verified, C40.verified, C41.verified, C42.verified, C43.verified, C44.verified, C45.verified, C46.verified, C47.verified, C48.verified, C49.verified, C50.verified, C51.verified, C52.verified, C53.verified, C54.verified, C55.verified]
theorem total : (registry.map List.length).sum = 6673 := by
  simp only [registry,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,C0.size, C1.size, C2.size, C3.size, C4.size, C5.size, C6.size, C7.size, C8.size, C9.size, C10.size, C11.size, C12.size, C13.size, C14.size, C15.size, C16.size, C17.size, C18.size, C19.size, C20.size, C21.size, C22.size, C23.size, C24.size, C25.size, C26.size, C27.size, C28.size, C29.size, C30.size, C31.size, C32.size, C33.size, C34.size, C35.size, C36.size, C37.size, C38.size, C39.size, C40.size, C41.size, C42.size, C43.size, C44.size, C45.size, C46.size, C47.size, C48.size, C49.size, C50.size, C51.size, C52.size, C53.size, C54.size, C55.size]
  <;> decide +kernel
end KzLaw.Clauses
