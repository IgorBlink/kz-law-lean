#!/bin/bash
# What the proofs rest on. Fails if any Lean file uses sorry or native_decide, or declares an axiom; then prints, for one
# theorem of each layer (layer 1: structure and references; layer 2: the Labour Code's rules), the axioms it depends on (expected: none, or only propext / Classical.choice / Quot.sound).
# Adapted from lexifina/lean-us-law tools/audit.sh (CC0).
set -e
cd "$(dirname "$0")/.."
export PATH=$HOME/.elan/bin:$PATH
if grep -rnE '\bsorry\b|native_decide|^\s*axiom\s|implemented_by|@\[extern' --include=*.lean KzLaw KzLaw.lean Logic Logic.lean; then
  echo "FAIL: forbidden construct found"; exit 1
fi
echo "no sorry, native_decide, axiom, implemented_by or extern in $(find KzLaw Logic -name '*.lean' | wc -l | tr -d ' ') files"
dir=$(mktemp -d)
trap 'rm -f "$dir/Audit.lean" "$dir/axioms.txt"; rmdir "$dir"' EXIT
out="$dir/Audit.lean"
f=$(ls KzLaw/Refs/*/R0.lean | head -1); ns=$(grep -m1 '^namespace ' "$f" | cut -d' ' -f2); m=$(echo "${f%.lean}" | tr / .)
{ echo "import KzLaw.ParentCases"; echo "import KzLaw.MciCases"; echo "import KzLaw.TransferCases"; echo "import KzLaw.FilingCases"; echo "import KzLaw.PriorityCases"; echo "import KzLaw.CitationCases"; echo "import KzLaw.AgeCases"; echo "import KzLaw.Affiliates"; echo "import KzLaw.VAT"; echo "import KzLaw.Care"; echo "import KzLaw.Percentages"; echo "import KzLaw.Ombudsman"; echo "import KzLaw.Amnesty"; echo "import KzLaw.ArticleEnds"; echo "import KzLaw.Tax"; echo "import KzLaw.DealVotes"; echo "import KzLaw.Wages"; echo "import KzLaw.Teachers"; echo "import KzLaw.Powers"; echo "import KzLaw.Kernel.Publication"; echo "import KzLaw.Constitution"; echo "import KzLaw.ArchiveCases"; echo "import KzLaw.PersonalInsolvency"; echo "import KzLaw.BudgetCases"; echo "import KzLaw.Acts.K1500000414"; echo "import $m"; echo "import KzLaw.Faults.F0"; echo "import KzLaw.Checks"; echo "import KzLaw.Tables"; echo "import KzLaw.Insurance"; echo "import KzLaw.Family"; echo "import KzLaw.Timeline"; echo "import KzLaw.Revisions"; echo "import KzLaw.Screening"; echo "import KzLaw.VersionCases"; echo "import KzLaw.Lists"; echo "import KzLaw.Business"; echo "import KzLaw.Conditions"; echo "import KzLaw.Passenger"; echo "import KzLaw.Repeats"; echo "import KzLaw.Coverage"; echo "import KzLaw.Replacement"; echo "import KzLaw.Clauses"; echo "import KzLaw.Exchange"; echo "import KzLaw.Deadlines"; echo "import KzLaw.TimeCases"; echo "import KzLaw.Sanctions"; echo "import KzLaw.SanctionCases"; echo "import KzLaw.PersonPairs"; echo "import KzLaw.SubjectCases"; echo "import KzLaw.Housing22"; echo "import KzLaw.GateEdits"; echo "import KzLaw.OperatingDay"; echo "import KzLaw.RevisedTimes"; echo "import KzLaw.Definitions.D0"; echo "import KzLaw.Fragments.F0"
  echo "import KzLaw.EditionCases"
  echo "import KzLaw.StartCases"
  echo "import KzLaw.ParallelCases"
  echo "import KzLaw.InsertionCases"
  echo "import KzLaw.ModalCases"
  echo "import KzLaw.ElectionCases"
  echo "import KzLaw.ProcedureCases"
  echo "import KzLaw.GroupedCases"
  echo "import KzLaw.TriggerCases"
  echo "import KzLaw.ObligationCases"
  echo "import KzLaw.ClemencyCases"
  echo "import KzLaw.EnumerationCases"
  echo "import KzLaw.TreatyCases"
  echo "import KzLaw.HeadingReadings"
  echo "#print axioms KzLaw.Acts.K1500000414.own"; echo "#print axioms $ns.r0_ok"; echo "#print axioms KzLaw.Faults.F0.all_ok"
  echo "#print axioms KzLaw.Ref.all_sound"
  python3 tools/audit_budget.py
  python3 tools/audit_addresses.py
  python3 tools/audit_powers.py
  python3 tools/audit_votes.py
  python3 tools/audit_tax.py
  awk '/^theorem / {print "#print axioms KzLaw.Percent." $2}' KzLaw/Kernel/Percent.lean
  for proof in KzLaw/PercentageData/P*.lean; do
    module=$(basename "$proof" .lean)
    echo "#print axioms KzLaw.PercentageData.$module.checked"
  done
  awk '/^theorem / {print "#print axioms KzLaw.Restrictions." $2}' KzLaw/Kernel/Restrictions.lean
  for proof in KzLaw/Restrictions/R*.lean; do
    module=$(basename "$proof" .lean)
    echo "#print axioms KzLaw.Restrictions.$module.checked"
  done
  awk '/^theorem / {print "#print axioms KzLaw.ScopeList." $2}' KzLaw/Kernel/ScopeList.lean
  for proof in KzLaw/ScopeData/S*.lean; do
    module=$(basename "$proof" .lean)
    echo "#print axioms KzLaw.ScopeData.$module.checked"
  done
  awk '/^theorem / {print "#print axioms KzLaw.Occurrences." $2}' KzLaw/Kernel/Occurrences.lean
  for proof in KzLaw/OccurrenceData/G*.lean; do
    module=$(basename "$proof" .lean)
    echo "#print axioms KzLaw.OccurrenceData.$module.checked"
  done
  awk '/^theorem / {print "#print axioms KzLaw.Age." $2}' KzLaw/Kernel/Age.lean
  for proof in KzLaw/AgeData/A*.lean; do
    module=$(basename "$proof" .lean)
    echo "#print axioms KzLaw.AgeData.$module.checked"
  done
  awk '/^theorem / {print "#print axioms KzLaw.Citation." $2}' KzLaw/Kernel/Citation.lean
  awk '/^theorem / {print "#print axioms KzLaw.Priority." $2}' KzLaw/Kernel/Priority.lean
  awk '/^theorem / {print "#print axioms KzLaw.Filing." $2}' KzLaw/Kernel/Filing.lean
  for proof in KzLaw/FilingData/F*.lean; do
    module=$(basename "$proof" .lean)
    echo "#print axioms KzLaw.FilingData.$module.checked"
  done
  awk '/^theorem / {print "#print axioms KzLaw.Transfer." $2}' KzLaw/Kernel/Transfer.lean
  awk '/^theorem / {print "#print axioms KzLaw.Mci." $2}' KzLaw/Kernel/Mci.lean
  for proof in KzLaw/MciData/M*.lean; do
    module=$(basename "$proof" .lean)
    echo "#print axioms KzLaw.MciData.$module.checked"
  done
  awk '/^theorem / {print "#print axioms KzLaw.Parent." $2}' KzLaw/Kernel/Parent.lean
  for proof in KzLaw/ParentData/P*.lean; do
    module=$(basename "$proof" .lean)
    echo "#print axioms KzLaw.ParentData.$module.checked"
  done
  awk '/^theorem / {print "#print axioms KzLaw.Starts." $2}' KzLaw/Kernel/Starts.lean
  awk '/^theorem / {print "#print axioms KzLaw.Parallel." $2}' KzLaw/Kernel/Parallel.lean
  awk '/^theorem / {print "#print axioms KzLaw.Insert." $2}' KzLaw/Kernel/Insert.lean
  for f in KzLaw/Insertions/I*.lean; do
    awk -v module="$(basename "$f" .lean)" '/^theorem / {print "#print axioms KzLaw.Insertions." module "." $2}' "$f"
  done
  awk '/^theorem / {print "#print axioms KzLaw.Modal." $2}' KzLaw/Kernel/Modal.lean
  for f in KzLaw/Modalities/M*.lean; do
    awk -v module="$(basename "$f" .lean)" '/^theorem / {print "#print axioms KzLaw.Modalities." module "." $2}' "$f"
  done
  awk '/^theorem / {print "#print axioms KzLaw.Carveout." $2}' KzLaw/Kernel/Carveout.lean
  for f in KzLaw/Carveouts/C*.lean; do
    awk -v module="$(basename "$f" .lean)" '/^theorem / {print "#print axioms KzLaw.Carveouts." module "." $2}' "$f"
  done
  awk '/^theorem / {print "#print axioms KzLaw.Procedure." $2}' KzLaw/Kernel/Procedure.lean
  for f in KzLaw/Procedures/P*.lean; do
    awk -v module="$(basename "$f" .lean)" '/^theorem / {print "#print axioms KzLaw.Procedures." module "." $2}' "$f"
  done
  awk '/^theorem / {print "#print axioms KzLaw.Grouped." $2}' KzLaw/Kernel/Grouped.lean
  for f in KzLaw/Grouped/G*.lean; do
    awk -v module="$(basename "$f" .lean)" '/^theorem / {print "#print axioms KzLaw.Grouped." module "." $2}' "$f"
  done
  awk '/^theorem / {print "#print axioms KzLaw.Trigger." $2}' KzLaw/Kernel/Trigger.lean
  for f in KzLaw/Triggers/T*.lean; do
    awk -v module="$(basename "$f" .lean)" '/^theorem / {print "#print axioms KzLaw.Triggers." module "." $2}' "$f"
  done
  awk '/^theorem / {print "#print axioms KzLaw.Obligation." $2}' KzLaw/Kernel/Obligation.lean
  awk '/^theorem / {print "#print axioms KzLaw.Debt." $2}' KzLaw/Kernel/Debt.lean
  for f in KzLaw/Obligations/O*.lean; do
    awk -v module="$(basename "$f" .lean)" '/^theorem / {print "#print axioms KzLaw.Obligations." module "." $2}' "$f"
  done
  awk '/^theorem / {print "#print axioms KzLaw.Clemency." $2}' KzLaw/Kernel/Clemency.lean
  awk '/^theorem / {print "#print axioms KzLaw.Historical." $2}' KzLaw/Historical.lean
  awk '/^theorem / {print "#print axioms KzLaw.Treaty." $2}' KzLaw/Kernel/Treaty.lean
  awk '/^theorem / {print "#print axioms KzLaw.HeadingReadings." $2}' KzLaw/Kernel/Heading.lean
  awk '/^theorem / {print "#print axioms KzLaw.Enumeration." $2}' KzLaw/Kernel/Enumeration.lean
  for f in KzLaw/Enumerations/E*.lean; do
    awk -v module="$(basename "$f" .lean)" '/^theorem / {print "#print axioms KzLaw.Enumerations." module "." $2}' "$f"
  done
  for module in EnumerationCases TreatyData TreatyCases HeadingReadings ClemencyCases ObligationCases TriggerCases GroupReview InsuranceReferences GroupedCases ProcedureCases ElectionCases ModalCases InsertionCases ParallelData ParallelCases StartCases StartData Series EditionCases ParentCases ParentData MciCases MciData TransferCases TransferData FilingCases PriorityCases PriorityData CitationReview CitationCases ArticleEnds Headings Amnesty Ombudsman Percentages Care VAT OccurrenceData Affiliates AgeData AgeCases; do
    awk -v module="$module" '/^theorem / {print "#print axioms KzLaw." module "." $2}' "KzLaw/$module.lean"
  done
  for t in KzLaw.Insolvency.locations KzLaw.Insolvency.leads KzLaw.Insolvency.two_hundred \
      KzLaw.Insolvency.divergence KzLaw.Insolvency.exactly_index KzLaw.Insolvency.previous_year \
      KzLaw.Insolvency.confirmed KzLaw.Insolvency.cutoff KzLaw.Insolvency.each_contract \
      KzLaw.Insolvency.long_case KzLaw.Insolvency.aid_limited KzLaw.Insolvency.partition \
      KzLaw.Insolvency.only_listed KzLaw.Insolvency.ordinary_disjoint KzLaw.Insolvency.overlap \
      KzLaw.Insolvency.uncovered KzLaw.Insolvency.independent KzLaw.Insolvency.separate_data \
      KzLaw.Insolvency.shorter KzLaw.Insolvency.retained KzLaw.Insolvency.changed_reference \
      KzLaw.Insolvency.different_waits KzLaw.Alternatives.all_completions KzLaw.Alternatives.no_completion \
      KzLaw.Alternatives.totals KzLaw.Alternatives.only_explicit KzLaw.Alternatives.one_not_many; do echo "#print axioms $t"; done
  awk -F, 'NR>1 {print "#print axioms KzLaw.Coverage." $2 "." $3}' results/atlas.csv
  for t in KzLaw.PersonPairs.witnesses KzLaw.Subjects.local_only KzLaw.Subjects.located KzLaw.Subjects.requires_both KzLaw.Subjects.legal_excluded_here KzLaw.Subjects.wrong_act \
      KzLaw.Subjects.all_steps KzLaw.SubjectCases.sites KzLaw.SubjectCases.headwords KzLaw.SubjectCases.large_iff KzLaw.SubjectCases.volume_iff \
      KzLaw.SubjectCases.volume_gap KzLaw.SubjectCases.equipment KzLaw.SubjectCases.aggregate_example KzLaw.SubjectCases.edge KzLaw.SubjectCases.power_qualification \
      KzLaw.SubjectCases.investor_alternative KzLaw.SubjectCases.station_example KzLaw.SubjectCases.veteran_iff KzLaw.SubjectCases.at_one_time KzLaw.SubjectCases.former_witness \
      KzLaw.SubjectCases.cannot_splice KzLaw.SubjectCases.two_readings KzLaw.SubjectCases.accessible KzLaw.SubjectCases.driver_not_counted KzLaw.SubjectCases.company_buys \
      KzLaw.SubjectCases.intention KzLaw.SubjectCases.exchange_iff KzLaw.SubjectCases.borrower KzLaw.SubjectCases.heat_resale KzLaw.Housing22.sites \
      KzLaw.Housing22.permutation KzLaw.Housing22.geometry KzLaw.Housing22.exact_difference KzLaw.Housing22.separate_exceptions KzLaw.Housing22.child_own_basis \
      KzLaw.Housing22.other_relative KzLaw.Housing22.exclusive_bases KzLaw.Housing22.scope_of_costs KzLaw.Housing22.owner_included KzLaw.Housing22.former_member \
      KzLaw.Housing22.minor_excluded_here KzLaw.Subjects.R0.checked KzLaw.Subjects.R1.checked KzLaw.Subjects.R2.checked KzLaw.Subjects.R3.checked \
      KzLaw.Subjects.R4.checked KzLaw.Subjects.R5.checked KzLaw.Subjects.R6.checked KzLaw.Subjects.R7.checked KzLaw.Subjects.R8.checked \
      KzLaw.Subjects.R9.checked KzLaw.Subjects.R10.checked KzLaw.Subjects.R11.checked KzLaw.Subjects.R12.checked KzLaw.Subjects.R13.checked \
      KzLaw.Subjects.R14.checked KzLaw.Subjects.R15.checked KzLaw.Subjects.R16.checked KzLaw.Subjects.R17.checked KzLaw.Subjects.R18.checked \
      KzLaw.Subjects.R19.checked KzLaw.Subjects.R20.checked KzLaw.Subjects.R21.checked KzLaw.Subjects.R22.checked KzLaw.Subjects.R23.checked \
      KzLaw.Subjects.R24.checked KzLaw.Subjects.R25.checked KzLaw.Subjects.R26.checked KzLaw.Subjects.R27.checked KzLaw.Subjects.R28.checked \
      KzLaw.Subjects.R29.checked KzLaw.Subjects.R30.checked KzLaw.Subjects.R31.checked KzLaw.Subjects.R32.checked KzLaw.Subjects.R33.checked \
      KzLaw.Subjects.R34.checked KzLaw.Subjects.R35.checked KzLaw.Subjects.R36.checked KzLaw.Subjects.R37.checked KzLaw.Subjects.R38.checked \
      KzLaw.Subjects.R39.checked KzLaw.Subjects.R40.checked KzLaw.Subjects.R41.checked KzLaw.Subjects.R42.checked KzLaw.Subjects.R43.checked \
      KzLaw.Subjects.R44.checked KzLaw.Subjects.R45.checked KzLaw.Subjects.R46.checked KzLaw.Subjects.R47.checked KzLaw.Subjects.R48.checked \
      KzLaw.Subjects.R49.checked KzLaw.Subjects.R50.checked KzLaw.Subjects.R51.checked KzLaw.Subjects.R52.checked KzLaw.Subjects.R53.checked \
      KzLaw.Subjects.R54.checked KzLaw.Subjects.R55.checked KzLaw.Subjects.R56.checked KzLaw.Subjects.R57.checked KzLaw.Subjects.R58.checked \
      KzLaw.Subjects.R59.checked KzLaw.Subjects.R60.checked KzLaw.Subjects.R61.checked KzLaw.Subjects.R62.checked KzLaw.Subjects.R63.checked \
      KzLaw.Subjects.R64.checked KzLaw.Subjects.R65.checked KzLaw.Subjects.R66.checked KzLaw.Subjects.R67.checked KzLaw.Subjects.R68.checked \
      KzLaw.Exceptions.meet_clear KzLaw.Exceptions.either_clear KzLaw.Exceptions.sources_disagree KzLaw.Exceptions.independent_refusal KzLaw.Exceptions.two_sources KzLaw.Exceptions.no_default KzLaw.Exceptions.local_only KzLaw.Exceptions.no_scope KzLaw.Exceptions.separate_questions KzLaw.Exceptions.direct_iff KzLaw.Exceptions.different_iff KzLaw.Exceptions.narrower KzLaw.Exceptions.need_legislation KzLaw.Exceptions.source KzLaw.Exceptions.verified KzLaw.Exceptions.total KzLaw.Exceptions.agreements KzLaw.GateCases.treaties KzLaw.GateCases.labour KzLaw.GateCases.same_input KzLaw.GateCases.civil KzLaw.GateCases.without_consent KzLaw.GateCases.consent_alone KzLaw.GateCases.identity_matters KzLaw.GateCases.old_payment KzLaw.GateCases.notice_not_proof KzLaw.GateCases.proof_not_notice KzLaw.GateCases.independent KzLaw.GateCases.debt KzLaw.GateEdits.sites KzLaw.GateEdits.openings KzLaw.GateEdits.switches KzLaw.GateEdits.unchanged_operator KzLaw.GateEdits.timings KzLaw.GateEdits.without_difference \
      KzLaw.Sanctions.band_iff KzLaw.Sanctions.cap KzLaw.Sanctions.located KzLaw.Sanctions.no_imputation KzLaw.Sanctions.window_iff KzLaw.SanctionCases.thousands KzLaw.SanctionCases.weights KzLaw.SanctionCases.sender KzLaw.SanctionCases.accounting KzLaw.SanctionCases.verb KzLaw.SanctionCases.branches KzLaw.SanctionCases.overlap KzLaw.SanctionCases.covered KzLaw.SanctionCases.differences KzLaw.SanctionCases.everywhere_else KzLaw.SanctionCases.sender_boundary KzLaw.SanctionCases.endpoints KzLaw.SanctionCases.separate KzLaw.SanctionCases.minor KzLaw.SanctionCases.extra_limit KzLaw.SanctionCases.exists_fourth KzLaw.SanctionCases.floor_wins KzLaw.SanctionCases.both_readings KzLaw.SanctionCases.percent_may_exceed KzLaw.Sanctions.verified KzLaw.Sanctions.totals \
      KzLaw.OperatingDay.consensus_iff KzLaw.OperatingDay.confined KzLaw.OperatingDay.both KzLaw.OperatingDay.payment_sources KzLaw.OperatingDay.answer KzLaw.OperatingDay.unspecified KzLaw.OperatingDay.changes KzLaw.OperatingDay.boundary KzLaw.OperatingDay.exception KzLaw.OperatingDay.consequences KzLaw.OperatingDay.cutoff \
      KzLaw.RevisedTimes.refs KzLaw.RevisedTimes.starts KzLaw.RevisedTimes.unchanged KzLaw.RevisedTimes.selection KzLaw.RevisedTimes.no_spill KzLaw.RevisedTimes.no_knowledge KzLaw.RevisedTimes.different_parties KzLaw.RevisedTimes.report_difference KzLaw.RevisedTimes.petition_example \
      KzLaw.Deadlines.next_not_same KzLaw.Deadlines.roll_adjacent KzLaw.TimeCases.same_end_iff KzLaw.Deadlines.wrong_unit KzLaw.Deadlines.wrong_measure KzLaw.Deadlines.answer KzLaw.Deadlines.boundary KzLaw.Deadlines.notice KzLaw.Deadlines.sourced KzLaw.Deadlines.work_iff KzLaw.Deadlines.unique_day KzLaw.Deadlines.no_guess KzLaw.Deadlines.never_earlier KzLaw.Deadlines.merge KzLaw.Deadlines.clamp KzLaw.Deadlines.leap KzLaw.Deadlines.advance_separate KzLaw.Deadlines.example_work KzLaw.Deadlines.checked KzLaw.Deadlines.total KzLaw.TimeCases.sources KzLaw.TimeCases.anchors KzLaw.TimeCases.exact_difference KzLaw.TimeCases.no_tie_breaker KzLaw.TimeCases.adjust_iff KzLaw.TimeCases.weekend KzLaw.TimeCases.referral KzLaw.TimeCases.registered_now KzLaw.TimeCases.friday KzLaw.TimeCases.cap KzLaw.TimeCases.feasible KzLaw.TimeCases.early_copy KzLaw.TimeCases.late_copy KzLaw.TimeCases.boundary_cases KzLaw.TimeCases.independent KzLaw.TimeCases.compatible \
      KzLaw.Clauses.located KzLaw.Clauses.scope_iff KzLaw.Clauses.breach_iff KzLaw.Clauses.uncovered KzLaw.Clauses.exception KzLaw.Clauses.no_default KzLaw.Clauses.opposed KzLaw.Clauses.verified KzLaw.Clauses.total KzLaw.Exchange.sources KzLaw.Exchange.wording KzLaw.Exchange.amendment KzLaw.Exchange.relaxed KzLaw.Exchange.changed KzLaw.Exchange.alternate KzLaw.Exchange.necessary KzLaw.Exchange.stock_test KzLaw.Exchange.split_iff KzLaw.Exchange.same_event KzLaw.Exchange.extension KzLaw.Exchange.gap_size KzLaw.Exchange.thirty KzLaw.Exchange.witness KzLaw.Exchange.divergence \
      KzLaw.Sources.stop_iff KzLaw.Sources.start_iff KzLaw.Sources.together KzLaw.Sources.before KzLaw.Sources.unrelated KzLaw.Additional.checked KzLaw.Additional.totals KzLaw.Additional.linked KzLaw.Replacement.transitions KzLaw.Replacement.named KzLaw.Replacement.references KzLaw.Replacement.trace KzLaw.Replacement.all_expired KzLaw.Replacement.retained KzLaw.Replacement.partial_point KzLaw.Replacement.boundary KzLaw.Coverage.first KzLaw.Coverage.none_left KzLaw.Coverage.all_articles KzLaw.Siblings.witness0 KzLaw.Siblings.witness1 KzLaw.Siblings.witness2 KzLaw.Repeats.separate KzLaw.Repeats.same_words KzLaw.Repeats.idempotent KzLaw.Lists.folded KzLaw.Business.labour_link KzLaw.Business.check_link KzLaw.Business.annual_link KzLaw.Business.staff_effect KzLaw.Business.classic_overlap KzLaw.Lists.parent_child KzLaw.Lists.some_iff KzLaw.Lists.every_passes KzLaw.Lists.every_fails \
      KzLaw.Lists.no_invention KzLaw.Lists.wrong_arity KzLaw.Lists.breach_iff KzLaw.Lists.sourced \
      KzLaw.Lists.totals KzLaw.Business.traced KzLaw.Business.exclusions KzLaw.Business.locations \
      KzLaw.Business.employment KzLaw.Business.completeChecklist KzLaw.Business.strict KzLaw.Business.no_hiding \
      KzLaw.Business.monthly KzLaw.Business.total_bound KzLaw.Business.edges KzLaw.Business.same_total \
      KzLaw.Business.no_annual_substitute KzLaw.Business.conservation KzLaw.Business.monthly_example \
      KzLaw.Paragraph.safe KzLaw.Paragraphs.totals KzLaw.VersionCases.power KzLaw.VersionCases.duplicate KzLaw.VersionCases.not_a_key \
      KzLaw.Conditions.admitted KzLaw.Conditions.excepted KzLaw.Conditions.open_test KzLaw.Conditions.other_basis \
      KzLaw.Conditions.absent_iff KzLaw.Conditions.attributed_iff KzLaw.Conditions.trace KzLaw.Conditions.checked \
      KzLaw.Conditions.totals KzLaw.Conditions.refined_checked KzLaw.Passenger.sources KzLaw.Passenger.lists \
      KzLaw.Passenger.water KzLaw.Passenger.road_extra KzLaw.Passenger.general_disjoint KzLaw.Passenger.overlap \
      KzLaw.Passenger.gap_between_texts KzLaw.Passenger.strict_matches KzLaw.Passenger.choice_supported KzLaw.Passenger.one_adult \
      KzLaw.VersionCases.finance KzLaw.VersionCases.sixty KzLaw.VersionCases.resolved KzLaw.VersionCases.before_after KzLaw.VersionCases.kazakh \
      KzLaw.Amendment.restricted KzLaw.Amendment.conflict KzLaw.Amendment.justified KzLaw.Amendments.checked0 KzLaw.Amendments.count \
      KzLaw.Screening.traces KzLaw.Screening.scope KzLaw.Screening.locations KzLaw.Screening.address_live \
      KzLaw.Screening.cap KzLaw.Screening.synchronized KzLaw.Screening.transition KzLaw.Screening.change_alone \
      KzLaw.Revisions.revised_iff KzLaw.Revisions.trace KzLaw.Notice.agrees_on_evidence KzLaw.Notices.count \
      KzLaw.Timeline.taxOpening KzLaw.Timeline.twoStops KzLaw.Timeline.noSingleStop KzLaw.Timeline.disagreement \
      KzLaw.Authority.requires_both KzLaw.Authority.code_over_statute KzLaw.Effect.fixed_only KzLaw.Boundaries.checked \
      KzLaw.Effect.missing_publication KzLaw.Effect.half_open KzLaw.Commencement.checked0 \
      KzLaw.Definition.isolated KzLaw.Definitions.D0.checked KzLaw.Family.exception_iff KzLaw.Family.livingAway KzLaw.Family.eligible_iff KzLaw.Family.monotone \
      KzLaw.Bilingual.rates KzLaw.Bilingual.premiums KzLaw.Insurance.bounded KzLaw.Insurance.tenOverlaps \
      KzLaw.Tables.landAudit KzLaw.Tables.progressive KzLaw.Tables.twoObjects KzLaw.Tables.conserved KzLaw.Tables.suspension_iff \
      KzLaw.Checks.tax510 KzLaw.Checks.taxStep KzLaw.Checks.budgetCompatible KzLaw.Fragment.source \
      KzLaw.Fragments.F0.sourced KzLaw.Labour.Supplement.Balance.sound KzLaw.Labour.Ch07.Maternity.gap \
      KzLaw.Labour.covered KzLaw.Labour.Ch06.Weekly.sound KzLaw.Labour.Ch06.MinorHours.gap \
      KzLaw.Labour.Ch04a.Transfer.literal_inconsistent KzLaw.Labour.Ch04b.Extend.resolved KzLaw.Labour.Cross.RotationPregnant.inconsistent \
      KzLaw.Labour.Cross.SeasonSick.always_sick KzLaw.Labour.Question.sound_of_check Logic.GLaw.consistent_iff; do
    echo "#print axioms $t"; done; } > "$out"
sed 's/^/  /' "$out"
lake env lean "$out" > "$dir/axioms.txt" || { cat "$dir/axioms.txt"; exit 1; }
cat "$dir/axioms.txt"
python3 - "$dir/axioms.txt" "$out" <<'PYTHON'
import re,sys
s=open(sys.argv[1]).read()
requested=re.findall(r'^#print axioms (.+)$',open(sys.argv[2]).read(),re.M)
reported=re.findall(r"^'(.+?)' (?:depends on axioms:|does not depend on any axioms)",s,re.M)
assert len(requested)==len(set(requested))==5044
assert requested==reported, (len(requested),len(reported))
for names in re.findall(r'depends on axioms: \[(.*?)\]',s,re.S):
    assert set(re.split(r',\s*',names)) <= {'propext','Classical.choice','Quot.sound'}, names
PYTHON
