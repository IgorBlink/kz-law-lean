import KzLaw.Labour

/- Stable prefix notation. Each comparison carries the measure index and threshold. -/
open KzLaw.Labour Logic
set_option maxRecDepth 16000
set_option maxHeartbeats 20000000
set_option pp.maxSteps 10000000
set_option pp.deepTerms true
set_option pp.proofs true

def encode : GCond → List Nat
  | .always => [0]
  | .under i k => [1,i,k]
  | .atLeast i k => [2,i,k]
  | .both a b => 3 :: (encode a ++ encode b)
  | .either a b => 4 :: (encode a ++ encode b)
  | .neg a => 5 :: encode a

def result : Out → String × Nat
  | .norm .must => ("must", 0)
  | .norm .mustNot => ("mustNot", 0)
  | .norm .may => ("may", 0)
  | .norm .mayNot => ("mayNot", 0)
  | .atLeast n => ("min", n)
  | .atMost n => ("max", n)
  | .value n => ("value", n)

def serialize (q : Question) :=
  (q.about, q.measures, q.provs.map fun p =>
    (p.art.num, p.path, p.words, encode p.rule.cond, (result p.rule.out).1, (result p.rule.out).2))

#reduce allQuestions.map serialize
