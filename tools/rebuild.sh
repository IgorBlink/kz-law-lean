#!/usr/bin/env bash
# Run in a clean checkout. No network access. The two arguments are pinned source repositories.
set -euo pipefail
export PATH="$HOME/.elan/bin:$PATH"
cd "$(dirname "$0")/.."
law=${1:?path to LawCodex/kz}
lex=${2:?path to lexifina/kazakhstan-law}
python3 tools/parse.py "$law/ru" build
python3 tools/refs.py build
python3 tools/gen_lean.py build .
python3 tools/article_ends.py
python3 tools/fragments.py
python3 tools/schedules.py
python3 tools/definitions.py
python3 tools/catalog.py "$law" "$lex"
python3 tools/sources.py "$lex" "$law"
python3 tools/headings.py "$law" "$lex"
python3 tools/heading_readings.py "$law"
python3 tools/treaties.py "$law"
python3 tools/treaty_sources.py "$law"
python3 tools/addresses.py "$lex"
python3 tools/occurrences.py "$law" "$lex"
python3 tools/occurrence_sources.py "$law"
python3 tools/powers.py "$law"
python3 tools/bilingual.py "$law"
python3 tools/instruments.py "$law"
python3 tools/effects.py "$law"
python3 tools/publications.py "$lex"
python3 tools/notice.py "$law"
python3 tools/amendments.py "$law"
python3 tools/rules.py "$law"
python3 tools/conditions.py "$law"
python3 tools/scope_lists.py "$law"
python3 tools/vat_sources.py "$law" "$lex"
python3 tools/clauses.py "$law"
python3 tools/deadlines.py "$law"
python3 tools/clock_sources.py "$lex"
python3 tools/revised_times.py "$law" "$lex"
python3 tools/siblings.py "$law" "$lex"
python3 tools/sanctions.py "$law" "$lex"
python3 tools/exceptions.py "$law"
python3 tools/case_sites.py
python3 tools/moves.py "$law" "$lex"
python3 tools/subjects.py "$law" "$lex"
python3 tools/restrictions.py "$law"
python3 tools/care_sources.py "$law"
python3 tools/budgets.py "$law"
python3 tools/periods.py
python3 tools/period_audit.py "$law"
export LEAN_NUM_THREADS=${LEAN_NUM_THREADS:-4}
lake build KzLaw.Labour
python3 tools/labour_results.py
python3 tools/ballot_rules.py "$law"
python3 tools/meeting_sites.py "$law" "$lex"
python3 tools/tax_tables.py "$law" "$lex"
python3 tools/ombudsman.py "$law" "$lex"
python3 tools/percentages.py "$law"
python3 tools/ages.py "$law" "$lex"
python3 tools/age_sources.py "$law" "$lex"
python3 tools/citation_review.py
python3 tools/citation_sources.py "$law" "$lex"
python3 tools/priority_sources.py "$law" "$lex"
python3 tools/filings.py "$law"
python3 tools/filing_sources.py "$law" "$lex"
python3 tools/transfers.py "$law" "$lex"
python3 tools/mci.py "$law" "$lex"
python3 tools/mci_sources.py "$law"
python3 tools/parents.py "$law"
python3 tools/parent_sources.py "$law"
python3 tools/series.py "$law"
python3 tools/editions.py "$law"
python3 tools/clemency_sources.py "$law" "$lex"
python3 tools/starts.py "$law"
python3 tools/start_sources.py "$law"
python3 tools/parallel.py "$law"
python3 tools/insertions.py "$law"
python3 tools/insertion_sources.py "$law"
python3 tools/modalities.py "$law"
python3 tools/modal_sources.py "$law"
python3 tools/signed_vat.py "$law"
python3 tools/carveouts.py "$law"
python3 tools/recount_sources.py "$law"
python3 tools/procedures.py "$law"
python3 tools/procedure_sources.py "$law"
python3 tools/grouped.py "$law"
python3 tools/triggers.py "$law"
python3 tools/obligations.py "$law"
python3 tools/clemency.py "$law"
python3 tools/enumerations.py "$law"
python3 tools/coverage.py
python3 tools/insurance_references.py "$law"
python3 tools/atlas.py
lake build
bash tools/audit.sh
lake env lean --run tools/ExportBudgets.lean >results/budget_totals.csv
python3 tools/budget_site.py
python3 tools/business.py "$law"
python3 tools/passenger.py "$law"
python3 tools/exchange.py "$law" "$lex"
python3 tools/time_cases.py "$law" "$lex"
lake env lean --run tools/CheckHousing.lean "$law" "$lex"
python3 tools/terms.py "$law" "$lex"
python3 tools/sanction_cases.py "$law"
python3 tools/subject_cases.py "$law" "$lex"
python3 tools/gate_cases.py "$law" "$lex"
python3 tools/gate_edits.py "$law" "$lex"
python3 tools/review.py
python3 tools/insolvency.py "$law" "$lex"
python3 tools/verify_addresses.py
python3 tools/publications.py --check
python3 tools/power_cases.py "$law"
python3 tools/work_days.py "$law"
python3 tools/vote_cases.py
python3 tools/tax_cases.py
python3 tools/check_amnesty.py
python3 tools/check_ombudsman.py
python3 tools/check_percentages.py
python3 tools/check_care.py
python3 tools/check_vat.py
python3 tools/check_occurrences.py
python3 tools/check_ages.py
python3 tools/check_citations.py
python3 tools/check_priority.py
python3 tools/check_filings.py
python3 tools/check_transfers.py
python3 tools/check_mci.py
python3 tools/check_parents.py
python3 tools/check_editions.py
python3 tools/check_starts.py
python3 tools/check_parallel.py
python3 tools/check_insertions.py "$law"
python3 tools/check_modalities.py "$law"
python3 tools/check_carveouts.py "$law"
python3 tools/check_procedures.py "$law"
python3 tools/check_grouped.py "$law"
python3 tools/trigger_sources.py "$law"
python3 tools/check_triggers.py "$law"
python3 tools/debt_sources.py "$law"
python3 tools/check_obligations.py "$law"
python3 tools/check_clemency.py
python3 tools/check_treaties.py "$law"
python3 tools/check_enumerations.py "$law"
python3 tools/constitution.py "$law" "$lex"
python3 tools/site.py
python3 tools/english.py
python3 tools/test.py
