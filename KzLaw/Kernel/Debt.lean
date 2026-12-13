import KzLaw.Kernel.Basic

/-! Divisible money debt in one denomination. Amounts already applied
to principal are supplied by the caller. No allocation to interest or
other components, no currency rounding, and no treatment of enforcement. -/
namespace KzLaw.Debt

inductive Regime where
  | equal | joint | secondary
  deriving DecidableEq, Repr

/-- An established special rule displaces a default. None of the three
defaults can be inferred from failure to establish its preconditions. -/
inductive Basis where
  | openIssue | ordinary | enterprise | agreedJoint | agreedSecondary
  deriving DecidableEq, Repr

def regime (b : Basis) (facts : Bool) : Option Regime :=
  if facts then
    match b with
    | .openIssue => none
    | .ordinary => some .equal
    | .enterprise | .agreedJoint => some .joint
    | .agreedSecondary => some .secondary
  else none

theorem default_difference :
    regime .ordinary true = some .equal ∧ regime .enterprise true = some .joint ∧
    regime .openIssue true = none := by decide

theorem unconfirmed (b : Basis) : regime b false = none := rfl

/-- Credit at most the remaining balance. An excess tender is returned as
an unmatched amount, without assigning a legal treatment to it. -/
structure Settlement where
  credited : Nat
  remainder : Nat
  excess : Nat
  deriving DecidableEq, Repr

def applyPayment (due tender : Nat) : Settlement :=
  ⟨min due tender,due-tender,tender-due⟩

theorem conservation (d t : Nat) :
    (applyPayment d t).credited + (applyPayment d t).remainder = d ∧
    (applyPayment d t).credited + (applyPayment d t).excess = t := by
  simp only [applyPayment]
  omega

theorem discharged (d t : Nat) : (applyPayment d t).remainder = 0 ↔ d ≤ t := by
  simp [applyPayment,Nat.sub_eq_zero_iff_le]

theorem no_double_recovery (d a b : Nat) :
    (applyPayment d a).credited + (applyPayment (applyPayment d a).remainder b).credited ≤ d := by
  simp only [applyPayment]
  omega

theorem order (d a b : Nat) :
    (applyPayment (applyPayment d a).remainder b).remainder =
      (applyPayment (applyPayment d b).remainder a).remainder := by
  simp only [applyPayment]
  omega

def receipts : Nat → List Nat → Nat
  | _,[] => 0
  | d,t::ts => (applyPayment d t).credited + receipts (applyPayment d t).remainder ts

theorem total (d : Nat) (ts : List Nat) : receipts d ts = min d ts.sum := by
  induction ts generalizing d with
  | nil => simp [receipts]
  | cons t ts ih =>
    rw [receipts,ih,List.sum_cons]
    simp only [applyPayment]
    omega

/-- Fraction of a monetary unit. Denominators are always positive in
admitted cases. No implicit floor division in the legal model. -/
structure Amount where
  num : Nat
  den : Nat
  deriving DecidableEq, Repr

/-- Under equal shares the input is the amount credited to this debtor's
share. Under joint or secondary liability it is the amount satisfied
against the one debt. Secondary claims require an unsatisfied demand. -/
def ceiling (b : Basis) (confirmed unmet : Bool) (d n paid : Nat) : Option Amount := do
  let r ← regime b confirmed
  if n < 2 ∨ d = 0 then none else
  match r with
  | .equal => if paid*n ≤ d then some ⟨d-paid*n,n⟩ else none
  | .joint => if paid ≤ d then some ⟨d-paid,1⟩ else none
  | .secondary => if unmet && decide (paid < d) then some ⟨d-paid,1⟩ else none

theorem secondary_needs_demand (d n p : Nat) :
    ceiling .agreedSecondary true false d n p = none := by
  simp [ceiling,regime]

theorem full_satisfaction (d n : Nat) (hn : 2 ≤ n) (hd : 0 < d) :
    ceiling .agreedJoint true false d n d = some ⟨0,1⟩ ∧
    ceiling .agreedSecondary true true d n d = none := by
  simp [ceiling,regime,Nat.not_lt.mpr hn,Nat.ne_of_gt hd]

theorem separate_share (d n p : Nat) (hn : 2 ≤ n) (hd : 0 < d) (hp : p*n ≤ d) :
    ceiling .ordinary true false d n p = some ⟨d-p*n,n⟩ ∧ d-p*n+p*n = d := by
  simp [ceiling,regime,Nat.not_lt.mpr hn,Nat.ne_of_gt hd,hp,Nat.sub_add_cancel]

/-- One debtor satisfied the entire joint debt. An equal starting share
belongs to the payer as well. The other debtors each face one share. -/
def recourse (solePayer scope : Bool) (d n : Nat) : Option Amount :=
  if solePayer && scope && decide (n ≥ 2 ∧ d > 0) then some ⟨d,n⟩ else none

/-- Exactly one other debtor contributed q (at most d/n). The payer and
the n-2 others share that debtor's shortfall. This is a final burden,
not an extra reimbursement on top of the original share. -/
def afterShortfall (solePayer scope : Bool) (d n q : Nat) : Option Amount := do
  let _ ← recourse solePayer scope d n
  if q*n ≤ d then some ⟨d-q,n-1⟩ else none

theorem no_recourse_without_payment (d n q : Nat) (s : Bool) :
    recourse false s d n = none ∧ afterShortfall false s d n q = none := by
  simp [recourse,afterShortfall]

theorem conserved (d n q : Nat) (s p : Bool) (a : Amount)
    (h : afterShortfall p s d n q = some a) :
    0 < a.den ∧ a.den = n-1 ∧ a.num + q = d ∧ p = true ∧ s = true := by
  simp only [afterShortfall,recourse] at h
  split at h
  · rename_i hp
    simp only [Bool.and_eq_true,decide_eq_true_eq] at hp
    simp only [Option.bind_eq_bind,Option.bind_some] at h
    split at h
    · have h1 : q ≤ q*n := by
        simpa using Nat.mul_le_mul_left q (show 1 ≤ n by omega)
      cases h
      change 0 < n-1 ∧ n-1 = n-1 ∧ d-q+q = d ∧ p = true ∧ s = true
      exact ⟨by omega,rfl,by omega,hp.1.1,hp.1.2⟩
    · contradiction
  · contradiction

/-- Clear denominators to show (d-q)/(n-1) equals the initial share
d/n plus one of n-1 equal parts of the unpaid share (d/n-q). -/
theorem redistribution (d n q : Nat) (hn : 2 ≤ n) (hq : q*n ≤ d) :
    (d-q)*n = d*(n-1) + (d-q*n) := by
  rw [Nat.sub_mul,Nat.mul_sub,Nat.mul_one]
  have h1 : d ≤ d*n := by simpa using Nat.mul_le_mul_left d (show 1 ≤ n by omega)
  omega

theorem boundaries :
    ceiling .ordinary true false 300 3 0 = some ⟨300,3⟩ ∧
    ceiling .enterprise true false 300 3 80 = some ⟨220,1⟩ ∧
    ceiling .agreedSecondary true false 300 3 80 = none ∧
    afterShortfall true true 300 3 0 = some ⟨300,2⟩ ∧
    afterShortfall true true 300 3 40 = some ⟨260,2⟩ ∧
    afterShortfall true true 300 3 101 = none := by decide +kernel

end KzLaw.Debt
