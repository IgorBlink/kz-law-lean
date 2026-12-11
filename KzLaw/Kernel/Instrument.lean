/-! An open record of the operative instruction at the head of a document.
Ratifying a treaty is different from bringing it into force. An instruction to amend a
law does not say when any edit becomes effective. No default effect is assumed. -/
namespace KzLaw.Instrument
inductive Action where
  | ratify | join | denounce | amend | repeal | suspend | enact | budget | transfer
  deriving Repr, DecidableEq

structure Entry where
  id : String
  topic : Action
  instruction : Option Action
  ruCapture : Nat
  kkCapture : Option Nat
  deriving Repr

def Entry.consistent (e : Entry) : Bool :=
  !e.id.isEmpty && decide (0 < e.ruCapture) &&
  match e.instruction with
  | none => true
  | some i => decide (i = e.topic)

theorem known (es : List Entry) (h : es.all Entry.consistent = true) (e : Entry)
    (he : e ∈ es) (a : Action) (ha : e.instruction = some a) : a = e.topic := by
  have ok := List.all_eq_true.mp h e he
  simp [Entry.consistent,ha] at ok
  exact ok.2
end KzLaw.Instrument
