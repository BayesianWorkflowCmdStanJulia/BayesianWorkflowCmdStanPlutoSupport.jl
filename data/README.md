# Datasets

Datasets used by the BayesianWorkflowCmdStanPluto notebooks, in one folder per
case study, as in the [Bayesian Workflow book repository](https://github.com/avehtari/Bayesian-Workflow).
Read them with `CSV.read(bw_datadir("bioassay", "bioassay.csv"), DataFrame)`.

* `bioassay/bioassay.csv`: deaths of rats at four doses of a toxin (Racine-Poon et al. 1986), Section 3.5.
* `multiple_choice/final_exam_responses.csv`, `multiple_choice/final_exam_answers.csv`: answers of 32 students to a 24-question multiple-choice exam, and the answer key as first used (with three coding errors, see Chapter 4).
