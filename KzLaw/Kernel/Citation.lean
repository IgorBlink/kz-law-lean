import KzLaw.Kernel.Fault

/-! Examine numbered children in a single article. No reference is rewritten.
An alternative parent is a search result, never an interpretation of intent. -/
namespace KzLaw.Citation

def components (p : String) : List String :=
  (p.toList.splitOn '/').map String.ofList

/-- Keep one entry per live occurrence, even if the address is repeated. -/
def parents (a : Art) (leaf : String) : List String :=
  if a.status != .inForce then [] else
    a.subs.filterMap fun (path, status) =>
      if status != .inForce then none else
        match components path with
        | [p, n] => if n == leaf then some p else none
        | _ => none

/-- Match all requested numbers in the same parent. Distinct parent names
are returned in order of first appearance under the first number. -/
def common (a : Art) (items : List String) : List String :=
  match items with
  | [] => []
  | n :: ns => (parents a n).eraseDups.filter fun p =>
    ns.all fun m => (parents a m).contains p

theorem common_sound {a : Art} {n p : String} {ns : List String}
    (h : p ∈ common a (n :: ns)) {m : String} (hm : m ∈ ns) :
    p ∈ parents a m := by
  simp only [common, List.mem_filter, List.all_eq_true] at h
  simpa using h.2 m hm

/-- Stable classification, keyed by the original fault identity.
An inactive target never receives suggestions based on incidental digits. -/
def review (f : Fault) : String × String × List String :=
  let nearby := fun (a : Art) (p : String) =>
    parents a ((components p).getLast?.getD "")
  match f.evidence with
  | .missingArt .. => (f.id, "article", [])
  | .missing a p => (f.id, "unit", nearby a p)
  | .gap a _ p _ => (f.id, "gap", nearby a p)
  | .inactive .. | .repealedAct .. => (f.id, "inactive", [])
  | .levelSlip a p _ => (f.id, "level", nearby a p)

end KzLaw.Citation
