# Datasets

Datasets used by the BayesianWorkflowCmdStanPluto notebooks, in one folder per
case study, as in the [Bayesian Workflow book repository](https://github.com/avehtari/Bayesian-Workflow).
Read them with `CSV.read(bw_datadir("bioassay", "bioassay.csv"), DataFrame)`.

* `bioassay/bioassay.csv`: deaths of rats at four doses of a toxin (Racine-Poon et al. 1986), Section 3.5.
* `multiple_choice/final_exam_responses.csv`, `multiple_choice/final_exam_answers.csv`: answers of 32 students to a 24-question multiple-choice exam, and the answer key as first used (with three coding errors, see Chapter 4).
* `eight_schools/eight_schools.csv`: the 8 schools coaching experiments (Alderman and Powers, 1980), Figure 5.2.
* `kilpisjarvi/kilpisjarvi-summer-temp.csv`: summer temperatures 1952-2013 at Kilpisjärvi, Finland, by the Finnish Meteorological Institute (CC BY 4.0). Semicolon-delimited.
* `z_scores/osc_replications.csv`: absolute z-values of 86 replication studies of the Open Science Collaboration (2016, RP:P data, CC0), selected as in `z-scores.Rmd` of van Zwet and Gelman (2022).
* `z_scores/cochrane_phase3.csv`: z-values of 178 phase 3 placebo-controlled trials from the Cochrane database (Schwab 2020, CC BY 4.0, https://doi.org/10.17605/OSF.IO/XJV9G): primary efficacy outcomes, one randomly chosen (seeded) outcome per study, as in `z-scores.Rmd`.
* `incentives/incentives.csv`: survey incentive experiments (Singer et al. 1999), 101 conditions in 39 surveys, converted from `exercises/chapter_07/incentives_data_clean.txt` of the book (columns sid, I, m, r, basen, t, f, r_dif, v, v_dif, b as described there).
