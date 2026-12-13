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
* `fivethirtyeight/fte2020_simulations.csv.gz`: the 40,000 simulations of the Fivethirtyeight forecast of the 2020 U.S. presidential election (October 2020), converted from `misc/chapter_08/section_08_01/simmed-maps.json` of the book. Columns: electoral votes for Trump and Biden, then the forecast vote margin (Trump minus Biden, in percentage points) in each of 56 states and districts. Gzipped; `CSV.read` decompresses it.
* `arsenic/wells.csv`: the Bangladesh arsenic wells survey (3020 households), from `misc/chapter_08/section_08_04` of the book.
* `nba/nba2023.csv`: NBA team results as of 27 December 2023 with preseason and December over/under win totals and schedule strength, converted from `exercises/chapter_08/nba2023.txt` of the book (see the README there for the sources).
* `sleepstudy/sleepstudy.csv`: reaction times in a sleep deprivation study (Belenky et al. 2003), 18 subjects over 10 days; the `sleepstudy` data of R's lme4 package, exported from MixedModels.jl (`MixedModels.dataset(:sleepstudy)`). Columns subj, days, reaction.
* `roaches/roaches.csv`: the roaches pest management experiment (Gelman and Hill 2007, Section 8.3), 262 apartments; the `roaches` data of R's rstanarm package, as in the ROS-Examples repository. Columns y, roach1, treatment, senior, exposure2.
* `milk/milk.csv`: primate milk composition (McElreath, Statistical Rethinking), 29 species; from StatisticalRethinkingCmdStanPlutoSupport.jl. Semicolon-delimited.
* `naes04/naes04.csv`: 2004 National Annenberg Election Survey, age, gender, race and three questions on same-sex marriage and knowing gay people (81,422 respondents), from `exercises/chapter_11` of the book (originally https://sites.stat.columbia.edu/gelman/bda.course/naes04.csv). Missing values are "NA".
* `lynx_hare/lynx_hare.csv`: Hudson Bay Company pelts of lynx and hare (thousands), 1900-1920, from `misc/chapter_12/section_12_04/hudson-bay-lynx-hare.csv` of the book (originally from http://www.math.tamu.edu/~phoward/m442/modbasics.pdf). Columns Year, Lynx, Hare.
* `cd4/cd4.csv`: CD4 percentages of 254 young children with HIV measured several times over two years, with ages at each visit and at the first visit, from `exercises/chapter_13` of the book (originally https://sites.stat.columbia.edu/gelman/bda.course/cd4.csv). Missing values are empty.
* `nabiximols/nabiximols.csv`: days of cannabis use in the previous 28 days (`cu`) at weeks 0, 4, 8 and 12 for 128 participants of the nabiximols trial (Lintzeris et al. 2019), placebo or nabiximols group, converted from the vectors in `nabiximols/nabiximols.R` of the book. Columns id, group, week, cu; 13 missing values of cu are empty.
* `timeseries/Series1000.txt`: the 1000 time series of length 135 of the "Global Climate Challenge" (Chapter 20), from `timeseries/data/Series1000.txt` of the book. Whitespace-separated numbers, series after series; read all numbers and reshape to 1000 × 135 by rows.
* `dogs/dogs.dat`: shocks (S) and avoidances (.) of 30 dogs in 25 trials of the stochastic learning experiment of Bush and Mosteller (1955), from `dogs/data/dogs.dat` of the book. Two header lines, then per dog an id and 25 symbols.
* `cat_adoptions/austin_cats.csv`: 22,356 cat records from the Austin Animal Center (from the `rethinking` package, `AustinCats`), from `cat_adoptions/data/austin_cats.csv` of the book. Separator `;`.
* `world_cup/worldcup2014.csv`: the 64 games of the 2014 football World Cup (team names in French, scores without shootouts), and `world_cup/soccerpowerindex.csv`: the pre-tournament Soccer Power Index ranking of the 32 teams, from `world_cup/data` of the book.
* `golf/golf_data.txt`: putting success of professional golfers by distance from the hole, from Berry (1996), and `golf/golf_data_new.txt`: the newer data from Broadie (2018), both from `golf/data` of the book. Two header lines, then `x n y` (distance in feet, tries, successes).
