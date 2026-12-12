import KzLaw.PercentageData

/-! Evidence from dated editions. These proofs concern the specified
mathematical tests. They do not choose the governing text. -/
namespace KzLaw.Percentages
open KzLaw.Percent KzLaw.PercentageData
set_option maxHeartbeats 8000000
set_option maxRecDepth 8000

def gasRu : Rule := ⟨.lt,1,10⟩
def gasKk : Rule := ⟨.ge,1,10⟩
def railRu : Rule := ⟨.lt,75,1⟩
def railKk : Rule := ⟨.ge,75,1⟩
def feeRu : Rule := ⟨.rate,1,125⟩
def feeKk : Rule := ⟨.rate,2,25⟩

theorem witnesses :
    comparisons.map (fun p => (p.ru,p.kk)) =
    [(⟨.lt,30,1⟩,⟨.lt,30,1⟩),(⟨.ge,70,1⟩,⟨.ge,70,1⟩),
     (⟨.gt,75,1⟩,⟨.gt,75,1⟩),(⟨.gt,70,1⟩,⟨.gt,70,1⟩),
     (feeRu,feeKk),(railRu,railKk),(gasRu,gasKk)] := by decide +kernel

theorem archive_links :
    allTests.length = 1330 ∧
    (comparisons.map fun p => allTests[p.archiveRow]?) =
    [some ⟨.lt,30,1⟩,some ⟨.ge,50,1⟩,some ⟨.gt,50,1⟩,some ⟨.gt,50,1⟩,
     some feeRu,some railRu,some gasRu] := by decide +kernel

theorem three_differences :
    (comparisons.filter fun p => p.ru != p.kk).map Pair.archiveRow = [306,707,1033] :=
  by decide +kernel

/-- Gas law art 14(7)(4). Test only the share condition of the exception. -/
theorem gas (part base : Nat) (hb : 0 < base) :
    gasRu.check part base = (gasKk.check part base).map (!·) :=
  (complement 1 10 part base (by decide) hb).1

/-- Railway Transport Act art 5-2(2). The input is the retained holding
after a disposal. The predicates denote triggers of a prohibition. -/
theorem rail (part base : Nat) (hb : 0 < base) :
    railRu.check part base = (railKk.check part base).map (!·) :=
  (complement 75 1 part base (by decide) hb).1

theorem exact_boundary :
    gasRu.check 1 1000 = some false ∧ gasKk.check 1 1000 = some true ∧
    railRu.check 75 100 = some false ∧ railKk.check 75 100 = some true ∧
    gasRu.check 9 10000 = some true ∧ gasKk.check 9 10000 = some false ∧
    railRu.check 74 100 = some true ∧ railKk.check 74 100 = some false := by decide +kernel

/-- Article 58(1) of the Social Code. All amounts below use 1/12500 of
the input money unit. No rounding. Use the January MCI and the relevant
accounts at the start of the month. -/
def cap (mci accounts : Nat) := 500 * (mci * accounts)
def russian (assets mci accounts : Nat) := min assets (cap mci accounts)
def kazakh (assets mci accounts : Nat) := min (10*assets) (cap mci accounts)

theorem rate_units (assets : Nat) :
    feeRu.amount assets = some (assets,12500) ∧
    feeKk.amount assets = some (2*assets,2500) ∧
    (2*assets)*12500 = (10*assets)*2500 := by
  refine ⟨?_,?_,?_⟩
  · simp [feeRu,Rule.amount]
  · simp [feeKk,Rule.amount,Nat.mul_comm]
  · omega

theorem cap_units (mci accounts : Nat) :
    cap mci accounts * 100 = 4 * (mci * accounts) * 12500 := by
  unfold cap
  omega

theorem same_fee (assets mci accounts : Nat) :
    russian assets mci accounts = kazakh assets mci accounts ↔
    assets = 0 ∨ cap mci accounts ≤ assets := by
  unfold russian kazakh
  omega

theorem tenfold (assets mci accounts : Nat) (h : 10*assets ≤ cap mci accounts) :
    kazakh assets mci accounts = 10 * russian assets mci accounts := by
  unfold russian kazakh
  omega

theorem partial_cap (assets mci accounts : Nat)
    (low : assets < cap mci accounts) (high : cap mci accounts < 10 * assets) :
    russian assets mci accounts < kazakh assets mci accounts ∧
    kazakh assets mci accounts < 10 * russian assets mci accounts := by
  unfold russian kazakh
  omega

theorem capped_example :
    russian 1000000 4000 1 = 80*12500 ∧ kazakh 1000000 4000 1 = 160*12500 ∧
    russian 2000000 4000 1 = 160*12500 ∧ kazakh 2000000 4000 1 = 160*12500 :=
  by decide +kernel

end KzLaw.Percentages
