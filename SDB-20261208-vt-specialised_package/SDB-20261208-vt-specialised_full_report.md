# Full analysis report: Long waits in Swedish specialised care by region, sex and age

## Analysis summary

- Analysis: SDB-20261208-vt-specialised, level publication.
- Purpose: Long waits to completed first visits and treatments in Swedish specialised care, by region and by sex and age group, July 2025 to July 2026, as published by Socialstyrelsen. The analysis is for the manuscript of the waiting-time study and its study repository.
- Source: Väntetider till specialiserad vård, Status: Genomförd, https://sdb.socialstyrelsen.se, extracted 17 September 2026. Legal status: Statistics published in aggregated form by Socialstyrelsen in its statistical database. Licence: CC0 1.0.
- Outcome First visit: A contact is a case when the first visit was completed after more than 90 days. A higher share is worse. The published indicator reports the share within 90 days, the complement. Denominator: completed first visits in specialised care (Totalt antal), which leaves out medically caused waiting and patient-chosen waits over 90 days.
- Outcome Treatment: A contact is a case when the treatment was completed after more than 90 days. A higher share is worse. The published indicator reports the share within 90 days, the complement. Denominator: completed treatments in specialised care (Totalt antal), which leaves out medically caused waiting and patient-chosen waits over 90 days.
- Status: final.
- Toolkit: smaihda-hub 1.6.0, commit 2959ae4ae4ce061d0f7a7c2be8a31481b6879567. Engine: smaihda 1.10.0, commit 1ec2dc474f74bae9e6f8060f2b075ee85328a6a8.
- Specification locked 8 December 2026, SHA-256 98d3119922125fd9107b47b47b045b007ca9b564a3bafd830776e599ec0fc8da.

## Data and strata

The strata are the combinations of region, sex and age. The months are pooled, so that each stratum combines the contacts of all months of the analysis. Table 1 describes the analytical sample, Figure 1 the flow into it, Table A the contacts by region and month and Table B the national series by month. The data report of the package gives every check of the build.

Known breaks in the reporting of the source, from the specification. From September 2025, in Södermanland: new record system. Source: Socialstyrelsen e-mail of 5 November 2026. From October 2025, in Dalarna: new record system. Source: Socialstyrelsen e-mail of 5 November 2026. From November 2025, in Blekinge: new record system. Source: Socialstyrelsen e-mail of 5 November 2026. The breaks are reported, not acted on.

**First visit.** The analytical sample holds 2,665,119 contacts and counts 439,191 long waits (16.5%) in 252 occupied strata of the 252 cells of the region by stratum grid (21 regions by 12 sociodemographic strata), 13 months pooled. The checksums of the specification hold. Of the 273 region-months, 3 were not reported by the region (Blekinge November 2025, Blekinge December 2025 and Västerbotten July 2026). No cell was masked. The strata added up to the published margin in 270 of the 270 region-months where every cell was visible. No stratum is below the minimum size of the engine, minn = 10. No stratum holds fewer than 30 contacts (settings.small_stratum). The smallest stratum, men aged 18–34 in Gotland, held 1,309 contacts.

The anomaly rule of the data report compares the share of each region-month in the national total of the month with the median share of the region. It flags 1 region-month: Södermanland September 2025 (low, 0.31 times the median share). The flags are reported, not acted on (Table B). The rule on the share of cases flags 24 region-months whose share of long waits, compared with the national share of the same month, departs from the median of that comparison for the region by more than 3 standard errors and 5 percentage points, so that a change common to all regions is not flagged, and 2 of the 3 level shifts of that comparison at the known breaks by the same limits. These flags are reported in the data report, not acted on.

**Treatment.** The analytical sample holds 924,126 contacts and counts 127,091 long waits (13.8%) in 250 occupied strata of the 252 cells of the region by stratum grid (21 regions by 12 sociodemographic strata), 13 months pooled. The checksums of the specification hold. Of the 273 region-months, 2 were not reported by the region (Blekinge November 2025 and Västerbotten July 2026). The publisher masked 229 stratum-months in 49 region-months, 3,059 contacts (0.33% of the published total of 927,185), derived from the published margins of the region. They are left out of the main analysis (complete case) and allocated or dropped in the sensitivity analyses. The strata added up to the published margin in 222 of the 222 region-months where every cell was visible. 2 strata hold no contacts once the masked cells are left out. No stratum is below the minimum size of the engine, minn = 10. 3 of the 250 strata hold fewer than 30 contacts (settings.small_stratum). They are not drawn in Figure 3a or in the strip plots of the report sheet, and they are left out of the range of stratum shares of Question 1 and of the most evident modification components of Question 2. The smallest stratum, women aged 0–17 in Västerbotten, held 18 contacts.

The anomaly rule of the data report compares the share of each region-month in the national total of the month with the median share of the region. It flags 10 region-months: Södermanland September 2025 (low, 0.11 times the median share), Blekinge July 2025 (high, 2.47 times the median share), Blekinge August 2025 (high, 3.01 times the median share), Blekinge September 2025 (high, 2.97 times the median share), Blekinge October 2025 (high, 2.86 times the median share), Blekinge February 2026 (low, 0.03 times the median share), Blekinge March 2026 (low, 0.04 times the median share), Blekinge July 2026 (low, 0.21 times the median share), Västerbotten July 2025 (low, 0.47 times the median share) and Norrbotten July 2025 (low, 0.37 times the median share). The flags are reported, not acted on (Table B). The rule on the share of cases flags 60 region-months whose share of long waits, compared with the national share of the same month, departs from the median of that comparison for the region by more than 3 standard errors and 5 percentage points, so that a change common to all regions is not flagged, and 1 of the 3 level shifts of that comparison at the known breaks by the same limits. These flags are reported in the data report, not acted on.

## Methods

The analysis applies Simple-Means MAIHDA (S-MAIHDA) as the S-MAIHDA preprint defines it, version 2, and reads the measures by the questions of the ESS preprint, version 2, Sections 2.3.1 and 2.3.2, with their formulas in S2 Text of the ESS preprint (SI-B). The region is the context, and the strata are the combinations of region, sex and age, kept intact. Every measure is computed from the observed shares of the region-sociodemographic (A-SD) strata, and no model is fitted for the main results. The engine is smaihda 1.10.0 in Python. Its R version recomputes every point estimate as an independent check. The counts are of contacts, not of persons: a person can be counted more than once, so that the measures describe contacts.

Specific contextual effects (Table 2). The reference, p*, is the plain mean of the stratum shares. The region EAR, p*<sub>region</sub>, is the share of the region standardised for composition, the plain mean of its stratum shares, and the region ARD* is its difference from p*. The stratum ARD, Δ<sub>stratum</sub>, is the difference of a stratum from the EAR of its region. Its mean over the regions is the shared stratum ARD component, δ<sub>SD</sub>, and the rest is the stratum ARD modification component, γ<sub>stratum</sub>. Each observed share is the exact sum <span class="formula">p<sub>stratum</sub> = p* + region ARD* + δ<sub>SD</sub> + γ<sub>stratum</sub></span>. A modification component beyond 1.96 standard errors, computed with <span class="formula">(cases + 1)/(n + 2)</span>, is counted against the count expected by chance, 5% of the strata.

General contextual effect (Table 4). The standardised variance partition coefficients, VPC*, of the region and of the A-SD strata are computed as if all strata had the same size and corrected for binomial noise. The inequality between the strata splits into the CCI, the part between regions, G, the additive shared gradient, and the CMI, the part carried by the stratum ARD modification components. The coAUC* is the contextual area under the ROC curve with every context of the same size, for the A-SD strata and for the region, and the coAUC*EAR represents each region by its EAR, so that it is standardised for size and composition.

Discriminatory accuracy. The coAUC counts every contact once, with the strata at their observed sizes. At the threshold of the crude overall share, the strata at or above it are classified as high risk, and the sensitivity, specificity, positive predictive value, false negatives and false positives follow. The coAUC* and the coAUC are rated with the bands of Table 5 (Table 1 of the S-MAIHDA preprint, after Merlo, Wagner and Leckie), an approximate guide.

Uncertainty (ESS preprint, Section 2.4, and S2 Text, B.6). The regions and the strata are the observed set, not a sample of exchangeable contexts. The 95% confidence intervals come from the within-context bootstrap: the regions and the strata are held fixed and the contacts are resampled within each cell, B = 2,000 replicates with seed 2026, and the percentile intervals are recentred on the estimate and truncated. The minimum stratum size of the engine is minn = 10: a measure that gives every stratum the same weight uses the strata with at least minn contacts, and a measure that counts contacts uses every stratum (smaihda, note of version 1.6.2). Strata with fewer than 30 contacts are left out of Figure 3a, outlined with a dotted line in Figures 3b, 3c and S1, drawn hollow in Figure S9 and drawn as the other strata in Figures 2 and S2. They are also left out of the selection of the most evident modification components of Question 2.

Masked cells. The main analysis is complete case: the masked stratum-months are left out. The sensitivity analyses (H2, H3, H4, H5, H6, PC) are described with Table SI-3. The outcome First visit has no masked cell, so the handlings of the masked cells were not run for it.

## Results by question

The answers follow Section 3 of the ESS preprint, for each outcome. Table 6 gives every measure with its 95% confidence interval.

### Question 1. How much do the averages differ between regions and between strata?

**First visit.** The crude share of long waits was 16.5% and ranged from 5.3% in Stockholm to 41.9% in Västerbotten (Table 1, Figure 3a, top band). Standardisation for composition raised the level of 14 regions and lowered that of 7. The region EAR ranged from 5.4% in Stockholm to 41.8% in Västerbotten. Pooled across regions, the sociodemographic strata ranged from 13.4% (women aged 18–34) to 18.1% (women aged 65–79). Among the A-SD strata with at least 30 contacts, the share ranged from 4.0% (women aged 35–49 in Stockholm) to 46.2% (women aged 65–79 in Västerbotten). Free of composition, the shared stratum ARD components ranged from −2.3 points (women aged 18–34) to +1.8 points (men aged 35–49), and the region ARD* from −17.7 points in Stockholm to +18.6 points in Västerbotten, around the reference p* of 23.2% (Table 6). Free of composition, the regions differed more than the sociodemographic strata.

**Treatment.** The crude share of long waits was 13.8% and ranged from 2.1% in Stockholm to 50.7% in Västerbotten (Table 1, Figure 3a, top band). Standardisation for composition raised the level of 12 regions and lowered that of 9. The region EAR ranged from 2.1% in Stockholm to 45.9% in Västerbotten. Pooled across regions, the sociodemographic strata ranged from 12.2% (men aged 80 and over) to 17.1% (men aged 0–17). Among the A-SD strata with at least 30 contacts, the share ranged from 1.5% (women aged 0–17 in Stockholm) to 54.1% (men aged 18–34 in Örebro). Free of composition, the shared stratum ARD components ranged from −2.5 points (women aged 18–34) to +1.6 points (men aged 35–49), and the region ARD* from −23.7 points in Stockholm to +20.1 points in Västerbotten, around the reference p* of 25.8% (Table 6). Free of composition, the regions differed more than the sociodemographic strata.

### Question 2. Do the regions only shift the share of long waits, or do they also change the sociodemographic differences?

**First visit.** The stratum ARD modification components (Figure 3c) summarise whether the regions change the sociodemographic differences. Of the 252 components, 173 lay more than 1.96 standard errors from zero, against about 13 expected by chance if no region modified anything (Table 6). The count lies above the count expected by chance, so the regions changed the sociodemographic differences as well as their level. No expected share is negative, so the floor of the scale does not enter the modification components. The mean squared modification component was largest in the stratum (women aged 18–34). Its pair, which differs from it only in sex, is the stratum (men aged 18–34). The most evident modification components, large and precisely estimated, were in the stratum (women aged 18–34) in Uppsala (−7.7 points), Örebro (−7.3 points), Gävleborg (+5.8 points) and Gotland (−5.1 points), and in the stratum (men aged 18–34) in Dalarna (−3.9 points) and Blekinge (+3.9 points).

**Treatment.** The stratum ARD modification components (Figure 3c) summarise whether the regions change the sociodemographic differences. Of the 250 components, 163 lay more than 1.96 standard errors from zero, against about 12 expected by chance if no region modified anything (Table 6). The count lies above the count expected by chance, so the regions changed the sociodemographic differences as well as their level. In 1 stratum the expected share is negative, so the modification component is partly the floor of the scale. It carries 0.1% of the variance of the modification components (Table 3). The mean squared modification component was largest in the stratum (men aged 0–17). Its pair, which differs from it only in sex, is the stratum (women aged 0–17). The most evident modification components, large and precisely estimated, were in the stratum (men aged 0–17) in Skåne (+18.4 points), Halland (−12.3 points), Uppsala (+12.0 points) and Jämtland Härjedalen (−9.9 points), and in the stratum (women aged 0–17) in Skåne (+18.7 points) and Jämtland Härjedalen (−14.2 points).

### Question 3. How much of the individual heterogeneity is structured by the region and the A-SD strata?

**First visit.** The VPC* was 5.2% for the A-SD strata and 4.8% for the region alone (Table 6). Read as proposed by Tjur, the long waits were in strata whose share was on average 5.2 points higher than that of the strata of the non-cases, the reading of the corrected VPC* where all strata have the same size and there is no binomial noise. By the categorisation of Table 5, the coAUC* rated the general contextual effect as small for the A-SD strata, with a coAUC* of 65.6% (95% CI 65.5 to 65.7). For the region, the coAUC* was 65.0% (small) and the coAUC*EAR 64.8% (small). Standardising the composition of the regions lowered their coAUC*, so part of the general contextual effect of the region came from the sociodemographic composition of its population.

**Treatment.** The VPC* was 7.6% for the A-SD strata and 5.7% for the region alone (Table 6). Read as proposed by Tjur, the long waits were in strata whose share was on average 7.6 points higher than that of the strata of the non-cases, the reading of the corrected VPC* where all strata have the same size and there is no binomial noise. By the categorisation of Table 5, the coAUC* rated the general contextual effect as moderate for the A-SD strata, with a coAUC* of 68.0% (95% CI 67.6 to 68.3). For the region, the coAUC* was 67.5% (moderate) and the coAUC*EAR 65.2% (small). Standardising the composition of the regions lowered their coAUC*, so part of the general contextual effect of the region came from the sociodemographic composition of its population.

### Question 4. Where does the inequality between the strata lie?

**First visit.** The CCI was 91.9%, the part of the inequality between the strata that lies between regions. The additive shared gradient, G, was 1.4%, the part that the shared stratum ARD components repeat in every region. The CMI was 6.7%, the part that the stratum ARD modification components carry (Table 6). The largest part of the inequality between the strata lay between regions.

**Treatment.** The CCI was 74.5%, the part of the inequality between the strata that lies between regions. The additive shared gradient, G, was 0.8%, the part that the shared stratum ARD components repeat in every region. The CMI was 24.7%, the part that the stratum ARD modification components carry (Table 6). The largest part of the inequality between the strata lay between regions.

### Question 5. How well are contacts classified by the region and the A-SD strata?

**First visit.** The A-SD strata separated the long waits from the non-cases with a coAUC of 71.1%, rated moderate by the categorisation of Table 5, and the region alone with a coAUC of 70.2%, rated moderate (Table 6). The difference between them, the discriminatory information that the sociodemographic dimensions add to the region, was +1.0 points.

**Treatment.** The A-SD strata separated the long waits from the non-cases with a coAUC of 79.3%, rated very large by the categorisation of Table 5, and the region alone with a coAUC of 77.9%, rated very large (Table 6). The difference between them, the discriminatory information that the sociodemographic dimensions add to the region, was +1.4 points.

### Question 6. What would be reached, and what would be left out, by a strategy directed at the high-risk strata?

**First visit.** At the overall share of 16.5%, 176 of the 252 strata were classified as high risk. They held 49.9% of the contacts and 76.1% of the long waits, a sensitivity of 76.1%, with a specificity of 55.2% and a positive predictive value of 25.1%. Of the long waits, 23.9% were in strata classified as low risk (false negatives, 104,761 of 439,191). Of the non-cases, 44.8% were in strata classified as high risk (false positives, 996,791 of 2,225,928).

**Treatment.** At the overall share of 13.8%, 217 of the 250 strata were classified as high risk. They held 46.6% of the contacts and 88.1% of the long waits, a sensitivity of 88.1%, with a specificity of 60.0% and a positive predictive value of 26.0%. Of the long waits, 11.9% were in strata classified as low risk (false negatives, 15,105 of 127,091). Of the non-cases, 40.0% were in strata classified as high risk (false positives, 319,070 of 797,035).

## Sensitivity analyses

**First visit.** Over the versions of Table SI-3, the largest change of a measure of Table 6 from the main analysis was 2.2 points, in the CCI under patient-chosen long waits added back. By version, the largest change was PC 2.2 points (the CCI).

**Treatment.** Over the versions of Table SI-3, the largest change of a measure of Table 6 from the main analysis was 16.1 points, in the CCI under H4 margins, high-risk strata first. By version, the largest change was H2 3.9 points (the CMI), H3 7.9 points (the CCI), H4 16.1 points (the CCI), H5 1.3 points (the CCI), H6 3.6 points (G) and PC 2.9 points (the CCI).

## Checks

- The months of the analysis are those of the specification (13 months): passed.
- First visit: the checksums of the specification (strata, contacts, cases and share) hold.
- First visit: CCI, G and CMI sum to 100.0%, and the coAUC*EAR of the engine equals that of the independent program SI-2b (64.8037 and 64.8037).
- Treatment: the checksums of the specification (strata, contacts, cases and share) hold.
- Treatment: CCI, G and CMI sum to 100.0%, and the coAUC*EAR of the engine equals that of the independent program SI-2b (65.1539 and 65.1539).
- Python and R: every point estimate agrees to 8 decimals. Interval limits differ by at most 0.20 points, since the engines draw different random streams.
- Random-effects MAIHDA (S4 Text, Table S1, Figure S9): the coAUC of the strata differs from the simple means by at most 0.0001 points, and the sensitivity, specificity and positive predictive value by at most 0.004 points.
- Intervals (Table SI-5): the within-context intervals against the raw percentile intervals and the cluster bootstrap by region.
- The figures draw only stored values: every value drawn and every number printed is checked against the locked file (hub/check_report.py --figures).

## Tables and figures

**Table 1. Distribution of the variables used in the 21 regions, July 2025 to July 2026. Analytical sample (First visit N = 2,665,119, Treatment N = 924,126).**

| Region | N | Women | 0–17 | 18–34 | 35–49 | 50–64 | 65–79 | 80+ | Long waits |
|---|---|---|---|---|---|---|---|---|---|
| *A. First visit* | | | | | | | | | |
| Stockholm (AB) | 903,613 | 60.5 | 20.3 | 17.8 | 18.9 | 18.2 | 16.6 | 8.1 | 5.3 |
| Uppsala (C) | 126,205 | 62.7 | 11.7 | 19.7 | 16.5 | 18.6 | 22.4 | 11.1 | 16.5 |
| Södermanland (D) | 60,086 | 54.0 | 15.3 | 11.7 | 12.9 | 18.6 | 26.7 | 14.8 | 24.1 |
| Östergötland (E) | 96,738 | 57.2 | 14.0 | 13.1 | 13.6 | 19.0 | 26.5 | 13.7 | 23.0 |
| Jönköping (F) | 69,791 | 53.1 | 16.3 | 10.7 | 11.9 | 18.6 | 27.2 | 15.3 | 11.7 |
| Kronoberg (G) | 31,853 | 54.7 | 15.2 | 14.4 | 14.9 | 18.5 | 23.6 | 13.4 | 13.0 |
| Kalmar (H) | 51,642 | 53.4 | 13.5 | 10.8 | 12.5 | 19.0 | 28.4 | 15.7 | 16.4 |
| Gotland (I) | 27,229 | 60.9 | 11.1 | 17.1 | 16.6 | 18.1 | 24.1 | 13.1 | 12.6 |
| Blekinge (K) | 36,577 | 52.6 | 11.7 | 11.3 | 12.0 | 20.2 | 29.0 | 15.8 | 25.7 |
| Skåne (M) | 280,854 | 55.0 | 17.1 | 13.6 | 14.3 | 18.5 | 23.2 | 13.2 | 20.9 |
| Halland (N) | 71,663 | 54.9 | 14.4 | 12.6 | 13.5 | 19.4 | 25.9 | 14.1 | 14.3 |
| Västra Götaland (O) | 385,079 | 55.8 | 17.1 | 15.4 | 15.1 | 17.8 | 22.5 | 12.0 | 17.9 |
| Värmland (S) | 49,243 | 54.5 | 12.2 | 12.4 | 12.9 | 19.2 | 28.8 | 14.6 | 31.7 |
| Örebro (T) | 72,001 | 57.4 | 14.8 | 16.6 | 13.9 | 18.4 | 24.0 | 12.3 | 34.5 |
| Västmanland (U) | 74,127 | 59.3 | 12.9 | 15.9 | 16.2 | 19.2 | 23.5 | 12.4 | 17.1 |
| Dalarna (W) | 61,354 | 54.7 | 11.6 | 12.8 | 12.7 | 18.2 | 29.8 | 14.9 | 28.4 |
| Gävleborg (X) | 63,122 | 54.3 | 12.8 | 12.1 | 13.1 | 20.0 | 28.5 | 13.5 | 32.4 |
| Västernorrland (Y)<sup>a</sup> | 58,973 | 54.5 | 14.6 | 11.2 | 11.9 | 19.4 | 28.0 | 15.0 | 31.6 |
| Jämtland Härjedalen (Z)<sup>a</sup> | 34,856 | 59.0 | 14.3 | 16.7 | 16.5 | 18.1 | 23.2 | 11.1 | 28.6 |
| Västerbotten (AC)<sup>a</sup> | 64,871 | 54.2 | 14.0 | 13.9 | 12.9 | 18.2 | 27.8 | 13.2 | 41.9 |
| Norrbotten (BD)<sup>a</sup> | 45,242 | 54.1 | 13.8 | 12.2 | 12.1 | 19.1 | 28.1 | 14.7 | 35.3 |
| All regions | 2,665,119 | 57.5 | 16.7 | 15.4 | 15.8 | 18.5 | 22.1 | 11.5 | 16.5 |
| *B. Treatment* | | | | | | | | | |
| Stockholm (AB) | 421,682 | 53.7 | 5.9 | 11.0 | 14.7 | 21.3 | 28.6 | 18.5 | 2.1 |
| Uppsala (C) | 19,908 | 52.9 | 4.1 | 12.4 | 14.6 | 21.6 | 32.9 | 14.4 | 19.5 |
| Södermanland (D) | 11,696 | 54.2 | 3.6 | 5.7 | 11.1 | 20.0 | 35.9 | 23.7 | 31.0 |
| Östergötland (E) | 35,649 | 53.7 | 4.8 | 11.2 | 11.8 | 17.9 | 34.3 | 19.9 | 27.8 |
| Jönköping (F) | 26,011 | 53.4 | 4.4 | 6.2 | 8.6 | 16.8 | 40.2 | 23.9 | 9.3 |
| Kronoberg (G) | 13,428 | 50.2 | 4.2 | 5.4 | 8.3 | 16.1 | 34.2 | 31.8 | 12.6 |
| Kalmar (H) | 19,347 | 53.6 | 4.5 | 7.3 | 9.3 | 17.5 | 36.4 | 25.0 | 19.1 |
| Gotland (I) | 3,691 | 57.3 | 2.0 | 6.0 | 13.0 | 20.0 | 33.3 | 25.7 | 20.0 |
| Blekinge (K) | 12,362 | 49.4 | 5.5 | 7.8 | 9.4 | 19.4 | 35.6 | 22.4 | 27.8 |
| Skåne (M) | 83,538 | 56.2 | 9.2 | 17.2 | 17.6 | 20.2 | 24.1 | 11.7 | 23.5 |
| Halland (N) | 11,441 | 51.6 | 6.4 | 8.3 | 12.6 | 19.6 | 30.3 | 22.8 | 27.6 |
| Västra Götaland (O) | 134,664 | 53.4 | 6.7 | 11.4 | 12.8 | 18.6 | 31.2 | 19.3 | 22.3 |
| Värmland (S) | 20,677 | 53.4 | 5.8 | 7.5 | 10.4 | 17.9 | 35.8 | 22.6 | 38.7 |
| Örebro (T) | 10,729 | 50.9 | 3.7 | 9.4 | 12.5 | 22.4 | 34.2 | 17.9 | 42.4 |
| Västmanland (U) | 39,395 | 54.3 | 3.1 | 6.3 | 7.9 | 13.6 | 34.8 | 34.3 | 10.0 |
| Dalarna (W) | 18,304 | 53.8 | 6.2 | 8.5 | 10.9 | 18.4 | 35.8 | 20.2 | 24.9 |
| Gävleborg (X) | 3,370 | 54.9 | 0.0 | 1.8 | 8.1 | 20.9 | 44.3 | 24.9 | 30.7 |
| Västernorrland (Y)<sup>a</sup> | 12,576 | 52.9 | 5.8 | 6.6 | 10.2 | 20.8 | 37.0 | 19.5 | 20.8 |
| Jämtland Härjedalen (Z)<sup>a</sup> | 9,760 | 53.9 | 4.6 | 8.2 | 11.2 | 18.4 | 35.6 | 21.9 | 38.5 |
| Västerbotten (AC)<sup>a</sup> | 7,949 | 52.0 | 0.5 | 2.9 | 7.7 | 18.1 | 46.2 | 24.6 | 50.7 |
| Norrbotten (BD)<sup>a</sup> | 7,949 | 51.7 | 6.4 | 7.3 | 8.2 | 19.6 | 38.3 | 20.2 | 42.7 |
| All regions | 924,126 | 53.7 | 5.9 | 10.6 | 13.3 | 19.8 | 30.8 | 19.6 | 13.8 |

N is the number of contacts. The other columns are percentages of the contacts of the region, by sex and age, and the share of cases, the outcome of the panel. A long wait is a contact completed after more than 90 days, the limit of the care guarantee. <sup>a</sup> Northern healthcare region, the group of regions marked in the figures. Source: Väntetider till specialiserad vård, Status: Genomförd, extracted 17 September 2026, licence CC0 1.0.


![fig1](SDB-20261208-vt-specialised_fig1_flow.png)

Figure 1. Flow into the analytical sample. The counts are those of the locked file. Source: Väntetider till specialiserad vård, Status: Genomförd, extracted 17 September 2026.

![fig2_fv](SDB-20261208-vt-specialised_fig2_fv.png)

Figure 2, First visit. First example. How an observed share splits into absolute risk differences. The same sociodemographic position, men aged 35–49, the stratum with the largest shared stratum ARD component, in the example regions. Each observed share (white bar) is the exact sum of the terms to its left: the reference, p*, the region ARD*, the shared stratum ARD component and the stratum ARD modification component. Across all strata, the variances of the differences give the CCI, G and CMI (Table 4). Differences in percentage points. No model is fitted. Source: Väntetider till specialiserad vård, Status: Genomförd, extracted 17 September 2026.

![fig2_tr](SDB-20261208-vt-specialised_fig2_tr.png)

Figure 2, Treatment. First example. How an observed share splits into absolute risk differences. The same sociodemographic position, men aged 35–49, the stratum with the largest shared stratum ARD component, in the example regions. Each observed share (white bar) is the exact sum of the terms to its left: the reference, p*, the region ARD*, the shared stratum ARD component and the stratum ARD modification component. Across all strata, the variances of the differences give the CCI, G and CMI (Table 4). Differences in percentage points. No model is fitted. Source: Väntetider till specialiserad vård, Status: Genomförd, extracted 17 September 2026.

**Table 2. Specific contextual effects (SCE): crude and standardised shares (p) and absolute risk differences (ARD, here differences of shares), with the formula and the number of values (N) of each term.**

| SCE term (ARD, probability scale) | Formula | N |
|---|---|---|
| Overall share | <span class="formula">p = cases / n</span> | <span class="formula">1</span> |
| Overall standardised share (EAR), the reference | <span class="formula">p* = (1/K) Σ p<sub>stratum</sub></span> | <span class="formula">1</span> |
| Region share | <span class="formula">p<sub>region</sub> = cases / n</span> | 21 |
| Region standardised share (EAR) | <span class="formula">p*<sub>region</sub> = (1/S) Σ<sub>SD</sub> p<sub>stratum</sub></span> | 21 |
| Region standardised ARD | <span class="formula">region ARD* = p*<sub>region</sub> − p*</span> | 21 |
| Stratum ARD | <span class="formula">Δ<sub>stratum</sub> = p<sub>stratum</sub> − p*<sub>region</sub></span> | 252 and 250 |
| Shared stratum ARD component | <span class="formula">δ<sub>SD</sub> = mean of Δ<sub>stratum</sub> over the regions</span> | 12 |
| Stratum ARD modification component | <span class="formula">γ<sub>stratum</sub> = Δ<sub>stratum</sub> − δ<sub>SD</sub> = O − E</span> | 252 and 250 |
| Expected stratum share (E) | <span class="formula">E = p*<sub>region</sub> + δ<sub>SD</sub> = p* + region ARD* + δ<sub>SD</sub></span> | 252 and 250 |
| Observed stratum share (O) | <span class="formula">p<sub>stratum</sub> = cases / n = p* + region ARD* + δ<sub>SD</sub> + γ<sub>stratum</sub></span> | 252 and 250 |

K is the number of occupied region-sociodemographic (A-SD) strata and S the number of sociodemographic (SD) strata of the region. An asterisk (*) marks a standardised quantity, computed as if all strata had the same size. For a share this is the equivalent average rate (EAR): applied to the strata of the region, it gives the region EAR, p*<sub>region</sub>, the share standardised for composition. The crude share of the region keeps its strata at their observed sizes. p<sub>stratum</sub> is observed and carries no asterisk. Δ<sub>stratum</sub>, δ<sub>SD</sub> and γ<sub>stratum</sub> are measured from references with an asterisk. Where a cell of N holds a value for each outcome, the values follow the order of the outcomes: First visit and Treatment.


**Table 3a. Second example. Women, 18–34, the sociodemographic stratum with the lowest shared stratum ARD component, in Stockholm, Skåne and Västerbotten: the terms of the observed share and the floor of the probability scale. First visit. Figure 2 shows another stratum, men aged 35–49.**

| Quantity | Formula | Stockholm | Skåne | Västerbotten |
|---|---|---|---|---|
| Reference, p* (%) | <span class="formula">p* = plain average of the K stratum shares</span> | 23.2 | 23.2 | 23.2 |
| Region EAR (%) | <span class="formula">p*<sub>region</sub> = plain average of the S stratum shares of the region</span> | 5.4 | 20.9 | 41.8 |
| Region ARD* (percentage points) | <span class="formula">p*<sub>region</sub> − p*</span> | −17.7 | −2.2 | +18.6 |
| Shared stratum ARD component (percentage points) | <span class="formula">δ<sub>SD</sub> = deviation from the region EAR, averaged over the regions</span> | −2.3 | −2.3 | −2.3 |
| Expected (E) share (%) | <span class="formula">E = p*<sub>region</sub> + δ<sub>SD</sub></span> | 3.1 | 18.6 | 39.4 |
| Observed (O) share (%) | <span class="formula">O = p<sub>stratum</sub>, cases/n</span> | 4.0 (4,440/112,145) | 21.8 (5,272/24,208) | 43.8 (2,498/5,709) |
| Stratum ARD (percentage points) | <span class="formula">Δ<sub>stratum</sub> = p<sub>stratum</sub> − p*<sub>region</sub></span> | −1.5 | +0.8 | +2.0 |
| Stratum ARD modification component (percentage points) | <span class="formula">γ<sub>stratum</sub> = O − E = Δ<sub>stratum</sub> − δ<sub>SD</sub></span> | +0.9 | +3.2 | +4.3 |
| Reading |  | Narrows the difference | Narrows the difference | Narrows the difference |

Regions ordered as in the spec. Each observed share is the exact sum of its terms, before rounding. A share cannot fall below zero, so the stratum ARD cannot be lower than minus the EAR of its region. When the expected share is negative, the modification component is partly the floor of the scale rather than an effect of the region. No expected share is negative in the 252 strata, so the floor of the scale does not enter the modification components (S2 Text, B.3). No expected share of this stratum is negative in the regions of the example, so the table shows the decomposition without the floor. Reading, by the rule of the ESS readings: a negative expected share is the floor, a modification component within 1.96 standard errors is almost no modification component, and otherwise a component with the sign of the shared component widens the difference and a component of the opposite sign narrows it. Shares in %, differences in percentage points.


**Table 3b. Second example. Women, 18–34, the sociodemographic stratum with the lowest shared stratum ARD component, in Stockholm, Skåne and Västerbotten: the terms of the observed share and the floor of the probability scale. Treatment. Figure 2 shows another stratum, men aged 35–49.**

| Quantity | Formula | Stockholm | Skåne | Västerbotten |
|---|---|---|---|---|
| Reference, p* (%) | <span class="formula">p* = plain average of the K stratum shares</span> | 25.8 | 25.8 | 25.8 |
| Region EAR (%) | <span class="formula">p*<sub>region</sub> = plain average of the S stratum shares of the region</span> | 2.1 | 25.2 | 45.9 |
| Region ARD* (percentage points) | <span class="formula">p*<sub>region</sub> − p*</span> | −23.7 | −0.6 | +20.1 |
| Shared stratum ARD component (percentage points) | <span class="formula">δ<sub>SD</sub> = deviation from the region EAR, averaged over the regions</span> | −2.5 | −2.5 | −2.5 |
| Expected (E) share (%) | <span class="formula">E = p*<sub>region</sub> + δ<sub>SD</sub></span> | −0.4 | 22.7 | 43.4 |
| Observed (O) share (%) | <span class="formula">O = p<sub>stratum</sub>, cases/n</span> | 2.5 (775/31,220) | 12.3 (1,204/9,753) | 44.6 (62/139) |
| Stratum ARD (percentage points) | <span class="formula">Δ<sub>stratum</sub> = p<sub>stratum</sub> − p*<sub>region</sub></span> | +0.4 | −12.9 | −1.3 |
| Stratum ARD modification component (percentage points) | <span class="formula">γ<sub>stratum</sub> = O − E = Δ<sub>stratum</sub> − δ<sub>SD</sub></span> | +2.9 | −10.4 | +1.2 |
| Reading |  | Floor: the share cannot fall further | Widens the difference | Almost no modification component |

Regions ordered as in the spec. Each observed share is the exact sum of its terms, before rounding. A share cannot fall below zero, so the stratum ARD cannot be lower than minus the EAR of its region. When the expected share is negative, the modification component is partly the floor of the scale rather than an effect of the region. This happens in 1 of the 250 strata, which carries 0.1% of the variance of the modification components (S2 Text, B.3). Reading, by the rule of the ESS readings: a negative expected share is the floor, a modification component within 1.96 standard errors is almost no modification component, and otherwise a component with the sign of the shared component widens the difference and a component of the opposite sign narrows it. Shares in %, differences in percentage points.


**Table 4. General contextual effect (GCE): standardised variance partition coefficients (VPC*), shares of the inequality between strata (CCI, G and CMI) and the coAUC*, with the formula of each measure.**

| GCE measure | Formula |
|---|---|
| *Probability scale* | |
| VPC* of the region, VPC*<sub>region</sub> | <span class="formula">VPC*<sub>region</sub> = V*<sub>A</sub> / V*</span> |
| VPC* of the A-SD strata, VPC*<sub>A-SD</sub> | <span class="formula">VPC*<sub>A-SD</sub> = (V*<sub>A</sub> + V*<sub>SD</sub>) / V*</span> |
| Contextual clustering of inequalities, CCI | <span class="formula">CCI = V*<sub>A</sub> / (V*<sub>A</sub> + V*<sub>SD</sub>)</span> |
| Additive shared gradient, G | <span class="formula">G = V*<sub>G</sub> / (V*<sub>A</sub> + V*<sub>SD</sub>)</span> |
| Contextual modification of inequalities, CMI | <span class="formula">CMI = V*<sub>CMI</sub> / (V*<sub>A</sub> + V*<sub>SD</sub>), with CCI + G + CMI = 100%</span> |
| *Discrimination scale* | |
| coAUC* of the A-SD strata | <span class="formula">coAUC* = Σ<sub>k</sub> Σ<sub>l</sub> p<sub>k</sub> (1 − p<sub>l</sub>) h<sub>kl</sub> / [Σ<sub>k</sub> p<sub>k</sub> Σ<sub>l</sub> (1 − p<sub>l</sub>)], with p<sub>k</sub> = p<sub>stratum</sub>, k = 1, …, K</span> |
| coAUC* of the region | <span class="formula">The same with p<sub>k</sub> = p<sub>region</sub>, k = 1, …, number of regions</span> |
| coAUC*EAR of the region | <span class="formula">The same with p<sub>k</sub> = p*<sub>region</sub> (EAR), k = 1, …, number of regions</span> |

V*, the total individual variance of the outcome, <span class="formula">V* = p*(1 − p*)</span>. It splits into V*<sub>A</sub>, the variance of the region ARD* values, between regions, V*<sub>SD</sub>, that of the stratum ARDs, Δ<sub>stratum</sub>, between strata within regions, and V*<sub>I</sub>, the variance within strata. V*<sub>SD</sub> splits in turn into V*<sub>G</sub>, the variance of the shared stratum ARD components, δ<sub>SD</sub>, and V*<sub>CMI</sub>, that of the stratum ARD modification components, γ<sub>stratum</sub> (Table 2). V*<sub>A</sub> + V*<sub>SD</sub> is the inequality between the strata. Each variance between contexts is corrected for its expected binomial noise, which is added to V*<sub>I</sub> so that the total does not change (S2 Text, B.3). In the coAUC*, every context enters with the same size, a share p<sub>k</sub> of its contacts with the outcome and the rest without it, and <span class="formula">h<sub>kl</sub> = 1 if p<sub>k</sub> &gt; p<sub>l</sub>, ½ if they are equal, 0 otherwise</span>. The asterisk marks a measure computed as if all contexts had the same size, and the subscript EAR that each region is represented by its equivalent average rate.


**Table 5. Epidemiological categorisation of the VPC and of the area under the ROC curve, after Merlo, Wagner and Leckie, as Table 1 of the S-MAIHDA preprint gives it.**

| VPC, latent scale (%) | coAUC* or coAUC (%) | Contextual structuring |
|---|---|---|
| <span class="formula">0 to 1</span> | <span class="formula">50 to 55</span> | Absent |
| <span class="formula">1 to 5</span> | <span class="formula">55 to 61</span> | Very small |
| <span class="formula">5 to 10</span> | <span class="formula">61 to 66</span> | Small |
| <span class="formula">10 to 20</span> | <span class="formula">66 to 72</span> | Moderate |
| <span class="formula">20 to 30</span> | <span class="formula">72 to 77</span> | Large |
| <span class="formula">30 to 100</span> | <span class="formula">77 to 100</span> | Very large |

The bands are an approximate guide, not thresholds. They were proposed for the VPC on the latent scale of a multilevel logistic model and for the equivalent area under the ROC curve. Here they rate the general contextual effect through the coAUC* and the discriminatory accuracy through the coAUC. The VPC* on the probability scale depends on the share of the outcome and is not rated.


**Table 6. Simple-Means MAIHDA summary measures by question. First visit and Treatment, 21 regions, July 2025 to July 2026.**

| Measure | First visit | Treatment |
|---|---|---|
| Q1. Overall share (%) | 16.5 | 13.8 |
| *Specific contextual effects (SCE), Questions 1 and 2* | | |
| Q1. Reference, p* (%) | 23.2 | 25.8 |
| Q1. Region ARD*, range over the regions (percentage points) | −17.7 to +18.6 | −23.7 to +20.1 |
| Q1. Shared stratum ARD components, range over the SD strata (percentage points) | −2.3 to +1.8 | −2.5 to +1.6 |
| Q2. Stratum ARD modification components more than 1.96 SE from zero (n of K) | 173 of 252 | 163 of 250 |
| *General contextual effect (GCE), Questions 3 and 4* | | |
| Q3. VPC*, A-SD strata (%) | 5.21 (5.14 to 5.29) | 7.62 (7.34 to 7.91) |
| Q3. VPC*, region (%) | 4.79 (4.72 to 4.87) | 5.68 (5.38 to 6.00) |
| Q3. coAUC*, A-SD strata (%) | 65.56 (65.45 to 65.68) | 67.96 (67.64 to 68.28) |
| Q3. coAUC*, region, regions as if of the same size (%) | 65.01 (64.90 to 65.13) | 67.53 (67.31 to 67.76) |
| Q3. coAUC*EAR, region, regions and strata as if of the same size (%) | 64.80 (64.69 to 64.92) | 65.15 (64.76 to 65.55) |
| Q4. CCI, contextual clustering of inequalities (%) | 91.9 (91.4 to 92.3) | 74.5 (70.9 to 77.6) |
| Q4. G, additive shared gradient (%) | 1.4 (1.2 to 1.6) | 0.8 (0.4 to 1.3) |
| Q4. CMI, contextual modification of inequalities (%) | 6.7 (6.3 to 7.1) | 24.7 (21.6 to 28.3) |
| *Discriminatory accuracy (DA), Questions 5 and 6* | | |
| Q5. coAUC, A-SD strata (%) | 71.15 (71.07 to 71.23) | 79.29 (79.17 to 79.40) |
| Q5. coAUC, region (%) | 70.18 (70.10 to 70.25) | 77.87 (77.76 to 77.98) |
| Q6. Sensitivity (%) | 76.1 | 88.1 |
| Q6. Specificity (%) | 55.2 | 60.0 |
| Q6. Positive predictive value (%) | 25.1 | 26.0 |
| Q6. False negatives (%) | 23.9 | 11.9 |
| Q6. False positives (%) | 44.8 | 40.0 |

Q1 to Q6, the question of Section 2.3.2 of the ESS preprint that each row answers. An asterisk marks a measure computed as if all contexts had the same size, that is, all A-SD strata or, for the coAUC* of the region, all regions. The subscript EAR marks that each region is also represented by its equivalent average rate (EAR), the share standardised for composition. SCE, specific contextual effects. GCE, general contextual effect. DA, discriminatory accuracy. p*, the reference, the plain mean of the stratum shares. ARD, absolute risk difference, here a difference of shares. Region ARD*, region EAR minus p*. Shared stratum ARD component, the mean over the regions of the deviation of an SD stratum from the EAR of its region. VPC*, standardised variance partition coefficient. coAUC, contextual area under the ROC curve, with the strata at their observed sizes. CCI, contextual clustering of inequalities. G, additive shared gradient. CMI, contextual modification of inequalities. SE, standard error. K, the number of occupied A-SD strata. 95% confidence intervals in parentheses, from the within-context bootstrap (regions and strata fixed, contacts resampled within each cell, B = 2,000, recentred and truncated percentile intervals, S2 Text, S1 File, SI-5). The SCE rows are point estimates, shown stratum by stratum in Figures 3a to 3c. By chance alone, about 13 of the 252 strata (First visit) and about 12 of the 250 strata (Treatment) would lie more than 1.96 SE from zero. High-risk strata are those at or above the overall share. The classification measures are point estimates of a deterministic rule.


![fig3a_fv](SDB-20261208-vt-specialised_fig3a_fv.png)

Figure 3a, First visit. Questions 1 and 2. The share of long waits in the regions and in the A-SD strata. Top band: a row for each region, ordered by crude share. Filled dot, crude share with its Wilson 95% confidence interval. Open dot, EAR. The segment between them is the composition gap. Lower bands: a dot for each region within a sociodemographic stratum, with its Wilson 95% confidence interval, sorted by share. The black tick marks the share of the stratum in all regions pooled. Strata with fewer than 30 contacts are not shown (0 of 252). The vertical dashed line marks the overall share (16.5%). Blue, Northern healthcare region. Orange, other regions. Source: Väntetider till specialiserad vård, Status: Genomförd, extracted 17 September 2026.

![fig3a_tr](SDB-20261208-vt-specialised_fig3a_tr.png)

Figure 3a, Treatment. Questions 1 and 2. The share of long waits in the regions and in the A-SD strata. Top band: a row for each region, ordered by crude share. Filled dot, crude share with its Wilson 95% confidence interval. Open dot, EAR. The segment between them is the composition gap. Lower bands: a dot for each region within a sociodemographic stratum, with its Wilson 95% confidence interval, sorted by share. The black tick marks the share of the stratum in all regions pooled. Strata with fewer than 30 contacts are not shown (3 of 250). The vertical dashed line marks the overall share (13.8%). Blue, Northern healthcare region. Orange, other regions. Source: Väntetider till specialiserad vård, Status: Genomförd, extracted 17 September 2026.

![fig3b_fv](SDB-20261208-vt-specialised_fig3b_fv.png)

Figure 3b, First visit. Question 2. The stratum ARD of each A-SD stratum, its deviation from the EAR of its region (in brackets), in percentage points. Rows: the regions, ordered by EAR. Bottom row: the shared stratum ARD component of each sociodemographic stratum, the mean of its column over the regions. Red, above the EAR of the region. Blue, below. Bold: the Wilson 95% confidence interval of the stratum, shifted by the EAR of its region, excludes zero (166 of 252). Dotted outline: strata with fewer than 30 contacts. Source: Väntetider till specialiserad vård, Status: Genomförd, extracted 17 September 2026.

![fig3b_tr](SDB-20261208-vt-specialised_fig3b_tr.png)

Figure 3b, Treatment. Question 2. The stratum ARD of each A-SD stratum, its deviation from the EAR of its region (in brackets), in percentage points. Rows: the regions, ordered by EAR. Bottom row: the shared stratum ARD component of each sociodemographic stratum, the mean of its column over the regions. Red, above the EAR of the region. Blue, below. Bold: the Wilson 95% confidence interval of the stratum, shifted by the EAR of its region, excludes zero (160 of 250). Dotted outline: strata with fewer than 30 contacts. Source: Väntetider till specialiserad vård, Status: Genomförd, extracted 17 September 2026.

![fig3c_fv](SDB-20261208-vt-specialised_fig3c_fv.png)

Figure 3c, First visit. Question 2. The stratum ARD modification component, γ, of each A-SD stratum in percentage points: the observed share minus the share expected if the region only shifted the level, its EAR (in brackets) plus the shared stratum ARD component. Where the shared component is positive, red means that the region widens the difference and blue that it narrows it, and where it is negative, the reverse. Bold: |γ| beyond 1.96 standard errors (173 of 252). Dotted outline: strata with fewer than 30 contacts. Source: Väntetider till specialiserad vård, Status: Genomförd, extracted 17 September 2026.

![fig3c_tr](SDB-20261208-vt-specialised_fig3c_tr.png)

Figure 3c, Treatment. Question 2. The stratum ARD modification component, γ, of each A-SD stratum in percentage points: the observed share minus the share expected if the region only shifted the level, its EAR (in brackets) plus the shared stratum ARD component. Where the shared component is positive, red means that the region widens the difference and blue that it narrows it, and where it is negative, the reverse. Bold: |γ| beyond 1.96 standard errors (163 of 250). Dotted outline: strata with fewer than 30 contacts. Source: Väntetider till specialiserad vård, Status: Genomförd, extracted 17 September 2026.

**Table A1 (SI-A). Contacts in the analytical sample and the share of long waits by region and month. First visit.**

| Region | July 2025 | August 2025 | September 2025 | October 2025 | November 2025 | December 2025 | January 2026 | February 2026 | March 2026 | April 2026 | May 2026 | June 2026 | July 2026 | Total |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| *Contacts* | | | | | | | | | | | | | | |
| Stockholm | 52,820 | 62,379 | 79,168 | 80,419 | 73,656 | 66,859 | 70,179 | 71,639 | 81,464 | 72,783 | 71,236 | 72,697 | 48,314 | 903,613 |
| Uppsala | 6,389 | 8,175 | 10,989 | 11,084 | 10,716 | 9,203 | 10,018 | 10,066 | 11,395 | 10,701 | 10,499 | 10,773 | 6,197 | 126,205 |
| Södermanland | 4,408 | 4,931 | 1,708 | 4,947 | 5,041 | 4,984 | 5,180 | 5,011 | 5,339 | 5,039 | 4,403 | 5,254 | 3,841 | 60,086 |
| Östergötland | 5,294 | 6,568 | 8,406 | 8,940 | 8,079 | 7,325 | 7,694 | 7,668 | 8,562 | 7,818 | 7,173 | 7,844 | 5,367 | 96,738 |
| Jönköping | 3,752 | 4,983 | 5,882 | 6,607 | 5,954 | 5,500 | 5,293 | 5,437 | 6,477 | 5,503 | 5,261 | 5,503 | 3,639 | 69,791 |
| Kronoberg | 1,757 | 2,135 | 2,720 | 2,700 | 2,646 | 2,446 | 2,488 | 2,691 | 2,973 | 2,521 | 2,412 | 2,626 | 1,738 | 31,853 |
| Kalmar | 3,391 | 3,538 | 4,313 | 4,471 | 3,906 | 3,755 | 4,184 | 4,121 | 4,440 | 4,084 | 3,791 | 4,389 | 3,259 | 51,642 |
| Gotland | 2,210 | 1,994 | 2,125 | 2,268 | 2,052 | 1,709 | 1,890 | 2,051 | 2,505 | 1,969 | 2,011 | 2,130 | 2,315 | 27,229 |
| Blekinge | 2,598 | 3,397 | 4,149 | 4,032 | -- | -- | 3,288 | 3,519 | 3,861 | 3,320 | 3,259 | 3,002 | 2,152 | 36,577 |
| Skåne | 16,739 | 18,293 | 24,583 | 24,306 | 22,654 | 21,148 | 21,447 | 22,430 | 25,029 | 22,471 | 21,767 | 23,185 | 16,802 | 280,854 |
| Halland | 3,292 | 3,892 | 5,436 | 5,553 | 5,583 | 5,752 | 6,030 | 5,813 | 6,900 | 6,517 | 5,618 | 6,639 | 4,638 | 71,663 |
| Västra Götaland | 19,835 | 27,214 | 35,847 | 36,231 | 33,048 | 29,092 | 28,958 | 31,125 | 34,039 | 31,129 | 29,458 | 30,462 | 18,641 | 385,079 |
| Värmland | 2,702 | 3,851 | 4,527 | 4,297 | 3,925 | 3,441 | 3,920 | 4,055 | 4,381 | 3,940 | 3,761 | 3,969 | 2,474 | 49,243 |
| Örebro | 4,088 | 4,506 | 6,216 | 6,367 | 5,984 | 5,463 | 5,904 | 5,799 | 6,183 | 6,318 | 5,508 | 5,742 | 3,923 | 72,001 |
| Västmanland | 3,471 | 4,997 | 6,660 | 6,816 | 6,296 | 5,647 | 5,740 | 6,146 | 6,508 | 6,187 | 5,754 | 6,070 | 3,835 | 74,127 |
| Dalarna | 4,350 | 5,666 | 6,830 | 4,230 | 3,888 | 4,152 | 4,544 | 4,927 | 5,624 | 4,804 | 4,733 | 4,505 | 3,101 | 61,354 |
| Gävleborg | 3,846 | 4,442 | 5,929 | 5,566 | 5,290 | 4,719 | 5,431 | 5,445 | 5,510 | 4,606 | 4,414 | 4,558 | 3,366 | 63,122 |
| Västernorrland | 3,277 | 4,126 | 5,675 | 5,564 | 5,367 | 4,491 | 4,456 | 4,989 | 5,020 | 4,585 | 4,329 | 4,145 | 2,949 | 58,973 |
| Jämtland Härjedalen | 1,812 | 2,293 | 2,951 | 2,849 | 2,901 | 2,429 | 2,875 | 3,235 | 3,249 | 2,855 | 2,571 | 2,726 | 2,110 | 34,856 |
| Västerbotten | 2,657 | 4,126 | 6,280 | 6,267 | 5,892 | 4,870 | 5,205 | 6,123 | 6,557 | 6,068 | 5,834 | 4,992 | -- | 64,871 |
| Norrbotten | 2,022 | 3,046 | 3,895 | 4,298 | 3,916 | 3,423 | 3,681 | 4,097 | 4,113 | 3,659 | 3,640 | 3,533 | 1,919 | 45,242 |
| All regions | 150,710 | 184,552 | 234,289 | 237,812 | 216,794 | 196,408 | 208,405 | 216,387 | 240,129 | 216,877 | 207,432 | 214,744 | 140,580 | 2,665,119 |
| *Share of long waits (%)* | | | | | | | | | | | | | | |
| Stockholm | 2.6 | 7.1 | 8.7 | 7.0 | 5.0 | 4.1 | 5.7 | 5.9 | 5.3 | 4.2 | 4.1 | 4.3 | 2.7 | 5.3 |
| Uppsala | 11.5 | 20.1 | 22.5 | 21.1 | 17.6 | 14.3 | 17.3 | 18.4 | 16.6 | 14.0 | 13.7 | 13.4 | 9.0 | 16.5 |
| Södermanland | 15.0 | 19.4 | 28.8 | 29.5 | 27.3 | 27.3 | 28.8 | 29.4 | 25.0 | 21.3 | 20.9 | 20.5 | 20.4 | 24.1 |
| Östergötland | 20.2 | 30.6 | 35.6 | 29.9 | 24.3 | 20.5 | 23.0 | 21.2 | 21.5 | 18.8 | 18.1 | 15.3 | 15.9 | 23.0 |
| Jönköping | 12.0 | 18.4 | 22.7 | 18.3 | 8.4 | 6.1 | 9.1 | 10.9 | 11.3 | 8.1 | 7.3 | 7.7 | 9.3 | 11.7 |
| Kronoberg | 7.4 | 14.4 | 18.3 | 15.4 | 11.8 | 11.3 | 14.9 | 17.1 | 14.4 | 9.4 | 10.4 | 9.6 | 10.7 | 13.0 |
| Kalmar | 17.5 | 20.0 | 21.0 | 18.4 | 10.7 | 12.4 | 16.3 | 18.9 | 16.1 | 13.9 | 15.0 | 16.1 | 16.5 | 16.4 |
| Gotland | 13.4 | 13.0 | 17.4 | 11.0 | 9.0 | 9.1 | 14.1 | 17.5 | 16.7 | 11.4 | 9.3 | 11.4 | 9.5 | 12.6 |
| Blekinge | 23.7 | 36.6 | 32.6 | 24.4 | -- | -- | 19.0 | 28.6 | 24.7 | 21.4 | 22.6 | 23.6 | 21.1 | 25.7 |
| Skåne | 20.0 | 27.5 | 30.3 | 26.5 | 21.4 | 19.5 | 20.7 | 21.3 | 20.1 | 16.5 | 15.7 | 15.6 | 14.2 | 20.9 |
| Halland | 14.1 | 20.2 | 23.1 | 21.4 | 14.3 | 14.9 | 15.8 | 14.4 | 11.8 | 10.6 | 10.8 | 9.1 | 7.8 | 14.3 |
| Västra Götaland | 13.3 | 22.4 | 27.0 | 22.3 | 17.6 | 14.4 | 17.0 | 18.2 | 17.9 | 14.7 | 15.7 | 14.0 | 11.5 | 17.9 |
| Värmland | 26.2 | 40.2 | 41.3 | 33.3 | 31.6 | 22.6 | 31.4 | 36.5 | 29.5 | 30.4 | 30.0 | 28.2 | 23.2 | 31.7 |
| Örebro | 30.1 | 42.0 | 44.3 | 37.6 | 32.6 | 28.2 | 36.1 | 37.0 | 36.9 | 33.8 | 31.0 | 28.2 | 26.8 | 34.5 |
| Västmanland | 13.0 | 20.7 | 27.2 | 23.3 | 19.9 | 14.5 | 17.5 | 17.4 | 16.3 | 12.7 | 13.7 | 11.1 | 9.4 | 17.1 |
| Dalarna | 15.8 | 23.6 | 27.5 | 20.3 | 24.1 | 26.9 | 35.7 | 36.8 | 35.7 | 30.2 | 32.6 | 27.9 | 29.2 | 28.4 |
| Gävleborg | 31.9 | 39.2 | 41.2 | 35.4 | 33.3 | 31.3 | 31.5 | 34.3 | 29.4 | 28.3 | 28.3 | 28.7 | 23.4 | 32.4 |
| Västernorrland | 26.2 | 35.2 | 42.1 | 38.8 | 37.8 | 31.4 | 32.6 | 34.2 | 29.9 | 23.4 | 27.4 | 20.8 | 19.9 | 31.6 |
| Jämtland Härjedalen | 16.9 | 34.1 | 38.3 | 31.2 | 30.3 | 25.0 | 30.9 | 33.9 | 31.2 | 24.7 | 24.3 | 22.5 | 20.3 | 28.6 |
| Västerbotten | 22.2 | 47.6 | 54.0 | 46.8 | 41.0 | 35.5 | 40.2 | 44.7 | 45.7 | 37.9 | 40.1 | 34.0 | -- | 41.9 |
| Norrbotten | 22.4 | 38.0 | 46.1 | 41.6 | 38.6 | 31.5 | 35.8 | 38.7 | 36.7 | 32.3 | 32.3 | 27.0 | 23.7 | 35.3 |
| All regions | 12.5 | 20.2 | 23.5 | 20.0 | 16.5 | 14.2 | 16.9 | 18.1 | 16.6 | 14.0 | 14.0 | 12.9 | 10.8 | 16.5 |

The months are pooled, so that each A-SD stratum combines the contacts of the 13 months. -- = the region reported no figures for the month (3 region-months: Blekinge November 2025, Blekinge December 2025 and Västerbotten July 2026). n (k) = k of the sociodemographic cells of the region-month were masked by the publisher and are not in the analytical sample (0 stratum-months in 0 region-months, 0 contacts derived from the published margins of the region). The pooled design treats the months as repeated observations of the same regions and does not model change over time.


**Table A2 (SI-A). Contacts in the analytical sample and the share of long waits by region and month. Treatment.**

| Region | July 2025 | August 2025 | September 2025 | October 2025 | November 2025 | December 2025 | January 2026 | February 2026 | March 2026 | April 2026 | May 2026 | June 2026 | July 2026 | Total |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| *Contacts* | | | | | | | | | | | | | | |
| Stockholm | 19,172 | 27,780 | 37,755 | 40,221 | 37,657 | 32,652 | 31,392 | 34,108 | 39,509 | 35,127 | 33,895 | 33,764 | 18,650 | 421,682 |
| Uppsala | 737 | 1,107 | 1,672 | 1,744 | 1,538 | 1,407 | 1,684 | 2,028 | 2,017 | 1,881 | 1,838 | 1,545 | 710 | 19,908 |
| Södermanland | 289 (6) | 721 (4) | 122 (4) | 1,092 | 1,156 | 1,022 | 1,104 | 1,155 (4) | 1,391 | 1,350 | 1,093 | 888 | 313 (4) | 11,696 |
| Östergötland | 1,163 | 2,566 | 3,364 | 3,420 | 3,220 | 2,663 | 2,955 | 3,067 | 3,433 | 3,109 | 2,841 | 2,742 | 1,106 | 35,649 |
| Jönköping | 716 | 1,763 | 2,473 | 2,557 | 2,354 | 2,072 | 2,246 | 2,200 | 2,495 | 2,305 | 2,105 | 1,942 | 783 | 26,011 |
| Kronoberg | 705 | 956 | 1,122 | 1,126 | 1,054 | 1,027 | 1,113 | 1,144 | 1,284 | 1,213 | 1,106 | 959 | 619 | 13,428 |
| Kalmar | 927 | 1,116 | 1,708 | 1,770 | 1,591 | 1,397 | 1,602 | 1,713 | 1,946 | 1,689 | 1,522 | 1,428 | 938 | 19,347 |
| Gotland | 126 (4) | 250 (4) | 445 | 422 (4) | 436 | 229 (6) | 297 (4) | 367 | 95 (8) | 292 (4) | 360 | 314 | 58 (8) | 3,691 |
| Blekinge | 1,035 | 2,001 | 2,766 | 2,801 | -- | 611 | 501 (6) | 11 (5) | 7 (9) | 973 | 868 | 756 | 32 (8) | 12,362 |
| Skåne | 3,479 | 4,700 | 7,855 | 8,632 | 7,662 | 6,347 | 6,888 | 7,070 | 7,879 | 7,380 | 6,631 | 5,865 | 3,150 | 83,538 |
| Halland | 216 (4) | 312 (4) | 703 | 766 | 756 | 697 | 807 | 1,293 | 1,414 | 1,428 | 1,284 | 1,221 | 544 | 11,441 |
| Västra Götaland | 4,678 | 8,647 | 12,734 | 12,725 | 12,164 | 10,353 | 10,645 | 11,554 | 12,750 | 11,966 | 11,252 | 10,684 | 4,512 | 134,664 |
| Värmland | 502 | 1,282 | 2,093 | 2,069 | 1,976 | 1,515 | 1,658 | 1,805 | 2,079 | 1,818 | 1,758 | 1,413 | 709 | 20,677 |
| Örebro | 304 (4) | 485 (4) | 1,062 | 1,075 | 869 | 810 | 876 | 907 | 1,095 | 857 (4) | 1,063 | 894 | 432 (4) | 10,729 |
| Västmanland | 1,882 | 2,891 | 3,529 | 3,665 | 3,247 | 2,943 | 3,119 | 3,179 | 3,647 | 3,392 | 3,155 | 3,068 | 1,678 | 39,395 |
| Dalarna | 1,004 | 1,438 | 1,925 | 1,453 | 1,244 | 1,157 | 1,336 | 1,485 | 1,813 | 1,627 | 1,525 | 1,440 | 857 | 18,304 |
| Gävleborg | 145 (6) | 218 (4) | 391 (4) | 403 (4) | 358 (4) | 239 (6) | 237 (5) | 132 (7) | 212 (6) | 343 (2) | 363 (4) | 329 | 0 (10) | 3,370 |
| Västernorrland | 460 | 607 | 1,163 | 1,234 | 1,178 | 1,056 | 975 | 1,095 | 1,219 | 1,161 | 1,207 | 817 | 404 | 12,576 |
| Jämtland Härjedalen | 348 | 661 | 867 | 790 | 668 | 533 | 875 | 988 | 1,003 | 898 | 870 | 809 | 450 | 9,760 |
| Västerbotten | 136 (5) | 536 (2) | 802 (4) | 862 (4) | 798 (4) | 306 (4) | 621 (4) | 652 (4) | 1,387 | 504 (4) | 569 (4) | 776 | -- | 7,949 |
| Norrbotten | 113 (4) | 424 (4) | 620 | 683 | 719 | 587 | 756 | 727 | 694 (2) | 921 | 799 | 719 | 187 (2) | 7,949 |
| All regions | 38,137 | 60,461 | 85,171 | 89,510 | 80,645 | 69,623 | 71,687 | 76,680 | 87,369 | 80,234 | 76,104 | 72,373 | 36,132 | 924,126 |
| *Share of long waits (%)* | | | | | | | | | | | | | | |
| Stockholm | 1.2 | 3.4 | 3.6 | 3.0 | 2.1 | 1.8 | 1.9 | 1.6 | 1.9 | 1.5 | 1.9 | 1.8 | 0.9 | 2.1 |
| Uppsala | 14.9 | 27.2 | 30.9 | 24.8 | 21.4 | 16.3 | 20.5 | 21.4 | 17.2 | 14.2 | 15.6 | 12.7 | 11.7 | 19.5 |
| Södermanland | 29.8 | 38.3 | 77.0 | 27.7 | 31.5 | 31.9 | 32.2 | 37.7 | 32.1 | 29.0 | 22.1 | 25.5 | 24.3 | 31.0 |
| Östergötland | 19.6 | 35.0 | 37.5 | 30.7 | 26.2 | 23.7 | 27.2 | 26.6 | 28.8 | 27.9 | 27.3 | 21.7 | 15.6 | 27.8 |
| Jönköping | 3.4 | 15.8 | 14.8 | 9.6 | 7.0 | 5.2 | 9.9 | 12.5 | 12.5 | 6.6 | 6.7 | 5.6 | 2.8 | 9.3 |
| Kronoberg | 2.7 | 13.9 | 17.4 | 13.1 | 10.0 | 8.9 | 14.7 | 15.6 | 19.0 | 14.3 | 11.5 | 9.8 | 4.2 | 12.6 |
| Kalmar | 17.9 | 22.0 | 28.5 | 26.3 | 19.5 | 16.4 | 20.5 | 21.3 | 19.8 | 13.3 | 14.1 | 10.7 | 13.4 | 19.1 |
| Gotland | 1.6 | 26.4 | 38.9 | 27.7 | 17.2 | 14.8 | 19.9 | 13.6 | 6.3 | 16.1 | 20.3 | 11.8 | 0.0 | 20.0 |
| Blekinge | 8.8 | 33.0 | 32.2 | 28.8 | -- | 33.6 | 36.5 | 9.1 | 0.0 | 21.0 | 25.2 | 22.1 | 6.2 | 27.8 |
| Skåne | 16.4 | 25.5 | 33.4 | 29.2 | 24.2 | 23.1 | 24.8 | 24.3 | 23.4 | 21.7 | 20.1 | 14.5 | 12.2 | 23.5 |
| Halland | 43.1 | 51.9 | 53.5 | 40.6 | 32.0 | 27.5 | 26.5 | 26.8 | 28.8 | 20.9 | 19.5 | 16.6 | 11.9 | 27.6 |
| Västra Götaland | 13.2 | 28.3 | 31.9 | 26.7 | 21.0 | 16.7 | 22.2 | 22.8 | 23.8 | 19.8 | 19.2 | 18.0 | 16.2 | 22.3 |
| Värmland | 12.9 | 40.4 | 51.6 | 46.3 | 40.4 | 30.5 | 39.1 | 43.1 | 40.0 | 37.7 | 37.0 | 28.8 | 17.3 | 38.7 |
| Örebro | 27.6 | 42.9 | 52.2 | 49.2 | 44.0 | 36.2 | 40.8 | 43.7 | 45.7 | 45.3 | 42.7 | 33.8 | 22.5 | 42.4 |
| Västmanland | 2.6 | 10.3 | 14.8 | 11.6 | 9.2 | 9.0 | 11.1 | 12.2 | 13.1 | 10.5 | 9.1 | 6.5 | 1.6 | 10.0 |
| Dalarna | 21.3 | 33.3 | 40.2 | 29.9 | 22.0 | 23.0 | 22.5 | 26.1 | 25.3 | 22.8 | 20.1 | 13.5 | 11.0 | 24.9 |
| Gävleborg | 40.7 | 36.7 | 38.9 | 27.8 | 32.1 | 25.1 | 33.3 | 30.3 | 42.0 | 29.7 | 26.4 | 14.9 | -- | 30.7 |
| Västernorrland | 5.2 | 24.7 | 37.2 | 25.0 | 20.1 | 14.2 | 17.5 | 27.5 | 22.1 | 20.8 | 19.6 | 9.3 | 4.2 | 20.8 |
| Jämtland Härjedalen | 40.2 | 50.1 | 53.6 | 44.6 | 41.8 | 29.6 | 36.7 | 35.4 | 37.5 | 32.7 | 32.0 | 32.9 | 33.1 | 38.5 |
| Västerbotten | 77.9 | 78.5 | 75.3 | 54.3 | 58.3 | 84.0 | 52.7 | 41.7 | 36.2 | 28.4 | 30.1 | 38.1 | -- | 50.7 |
| Norrbotten | 50.4 | 58.0 | 56.0 | 48.3 | 41.3 | 35.6 | 46.8 | 45.8 | 41.9 | 42.2 | 39.4 | 26.4 | 21.4 | 42.7 |
| All regions | 8.0 | 17.1 | 20.4 | 16.6 | 13.4 | 11.4 | 14.3 | 14.4 | 14.4 | 12.6 | 12.2 | 9.9 | 6.6 | 13.8 |

The months are pooled, so that each A-SD stratum combines the contacts of the 13 months. -- = the region reported no figures for the month (2 region-months: Blekinge November 2025 and Västerbotten July 2026). n (k) = k of the sociodemographic cells of the region-month were masked by the publisher and are not in the analytical sample (229 stratum-months in 49 region-months, 3,059 contacts derived from the published margins of the region). The pooled design treats the months as repeated observations of the same regions and does not model change over time.


**Table B (SI-A). The national series by month: published and analysed contacts and the share of cases.**

| Month | First visit, published n | First visit, published share (%) | First visit, analysed n | First visit, analysed share (%) | Treatment, published n | Treatment, published share (%) | Treatment, analysed n | Treatment, analysed share (%) |
|---|---|---|---|---|---|---|---|---|
| July 2025 | 150,710 | 12.5 | 150,710 | 12.5 | 38,415 | 8.0 | 38,137 | 8.0 |
| August 2025 | 184,552 | 20.2 | 184,552 | 20.2 | 60,859 | 17.2 | 60,461 | 17.1 |
| September 2025 | 234,289 | 23.5 | 234,289 | 23.5 | 85,277 | 20.4 | 85,171 | 20.4 |
| October 2025 | 237,812 | 20.0 | 237,812 | 20.0 | 89,636 | 16.7 | 89,510 | 16.6 |
| November 2025 | 216,794 | 16.5 | 216,794 | 16.5 | 80,712 | 13.4 | 80,645 | 13.4 |
| December 2025 | 196,408 | 14.2 | 196,408 | 14.2 | 69,763 | 11.5 | 69,623 | 11.4 |
| January 2026 | 208,405 | 16.9 | 208,405 | 16.9 | 72,084 | 14.4 | 71,687 | 14.3 |
| February 2026 | 216,387 | 18.1 | 216,387 | 18.1 | 77,048 | 14.5 | 76,680 | 14.4 |
| March 2026 | 240,129 | 16.6 | 240,129 | 16.6 | 87,836 | 14.4 | 87,369 | 14.4 |
| April 2026 | 216,877 | 14.0 | 216,877 | 14.0 | 80,450 | 12.6 | 80,234 | 12.6 |
| May 2026 | 207,432 | 14.0 | 207,432 | 14.0 | 76,187 | 12.2 | 76,104 | 12.2 |
| June 2026 | 214,744 | 12.9 | 214,744 | 12.9 | 72,373 | 9.9 | 72,373 | 9.9 |
| July 2026 | 140,580 | 10.8 | 140,580 | 10.8 | 36,545 | 6.7 | 36,132 | 6.6 |

Published = the national margin of the source for the month, which includes the masked contacts. Analysed = the complete-case strata of the month. The anomaly rule of the data report compares the share of each region in the national total of the month with its median share, so that a change common to all regions in this series is not flagged. -- = the month is not in the analysis. The rule on the share of cases flags 24 region-months (First visit), 60 region-months (Treatment) whose difference from the national share of the same month departs from its median by the limits of the data report, so that a change common to all regions is not flagged either. These flags are reported, not acted on.


![figS1_fv](SDB-20261208-vt-specialised_figS1_fv.png)

Figure S1 (SI-B), First visit. The deviation of each A-SD stratum from the crude share of its region (in brackets), which carries its composition, in percentage points. Rows and columns as in Figure 3b. Bold: the Wilson 95% confidence interval of the stratum, shifted by the crude share of its region, excludes zero (159 of 252). Dotted outline: strata with fewer than 30 contacts. Source: Väntetider till specialiserad vård, Status: Genomförd, extracted 17 September 2026.

![figS1_tr](SDB-20261208-vt-specialised_figS1_tr.png)

Figure S1 (SI-B), Treatment. The deviation of each A-SD stratum from the crude share of its region (in brackets), which carries its composition, in percentage points. Rows and columns as in Figure 3b. Bold: the Wilson 95% confidence interval of the stratum, shifted by the crude share of its region, excludes zero (163 of 250). Dotted outline: strata with fewer than 30 contacts. Source: Väntetider till specialiserad vård, Status: Genomförd, extracted 17 September 2026.

![figS2_fv](SDB-20261208-vt-specialised_figS2_fv.png)

Figure S2 (SI-B), First visit. The stratum ARD modification components as observed and expected shares, a panel for each sociodemographic stratum, the regions as spokes ordered clockwise by EAR. Blue line, the region EAR. Green line, the expected share, EAR plus the shared stratum ARD component. Black line, the observed share. The orange area between the green and the black lines is the modification component. Filled dots and region codes in bold: beyond 1.96 standard errors. Expected shares below zero are drawn at zero. Source: Väntetider till specialiserad vård, Status: Genomförd, extracted 17 September 2026.

![figS2_tr](SDB-20261208-vt-specialised_figS2_tr.png)

Figure S2 (SI-B), Treatment. The stratum ARD modification components as observed and expected shares, a panel for each sociodemographic stratum, the regions as spokes ordered clockwise by EAR. Blue line, the region EAR. Green line, the expected share, EAR plus the shared stratum ARD component. Black line, the observed share. The orange area between the green and the black lines is the modification component. Filled dots and region codes in bold: beyond 1.96 standard errors. Expected shares below zero are drawn at zero. Source: Väntetider till specialiserad vård, Status: Genomförd, extracted 17 September 2026.

**Table S1 (S4 Text). Simple-means against random-effects MAIHDA. First visit and Treatment.**

| Measure | First visit, simple means | First visit, random effects | Treatment, simple means | Treatment, random effects |
|---|---|---|---|---|
| Contacts | 2,665,119 |  | 924,126 |  |
| Overall share (%) | 16.5 |  | 13.8 |  |
| *Random-effects model, logit scale* | | | | |
| Variance between strata |  | 0.389 |  | 0.736 |
| Intraclass correlation (%) |  | 10.6 |  | 18.3 |
| *General contextual effect, probability scale (%)* | | | | |
| VPC A-SD strata, crude | 7.82 |  | 14.17 |  |
| VPC* A-SD strata, uncorrected | 5.24 |  | 7.85 |  |
| VPC* A-SD strata, corrected | 5.21 |  | 7.62 |  |
| VPC, random effects (simulation) |  | 6.34 |  | 11.63 |
| *Stratum predictions (A-SD strata)* | | | | |
| Lowest predicted share (%) | 3.95 | 3.95 | 1.49 | 1.54 |
| Highest predicted share (%) | 46.24 | 46.21 | 54.08 | 53.77 |
| Range of the predictions (percentage points) | 42.29 | 42.25 | 52.59 | 52.24 |
| Range compression, random effects as % of simple means |  | 99.9 |  | 99.3 |
| SD of the predictions (percentage points) | 9.67 | 9.64 | 12.28 | 12.15 |
| Mean absolute attenuation (percentage points) |  | 0.03 |  | 0.13 |
| Largest absolute attenuation (percentage points), size of the stratum |  | 0.17 (n = 1,309) |  | 2.94 (n = 18) |
| *Discrimination and classification* | | | | |
| coAUC, A-SD strata (%) | 71.15 | 71.15 | 79.29 | 79.29 |
| Strata classified as high risk | 176 | 176 | 217 | 218 |
| Sensitivity (%) | 76.1 | 76.1 | 88.1 | 88.1 |
| Specificity (%) | 55.2 | 55.2 | 60.0 | 60.0 |
| Positive predictive value (%) | 25.1 | 25.1 | 26.0 | 26.0 |
| False negatives (contacts) | 104,761 | 104,761 | 15,105 | 15,100 |

Random-effects model: logistic regression with a random intercept per A-SD stratum, no covariates, adaptive quadrature (R 4.3.3, lme4), fitted to the stratum table in binomial form. VPC = variance partition coefficient on the probability scale. VPC* = standardised VPC. For the random-effects model the VPC is obtained by simulation (Goldstein, Browne and Rasbash, method B). Range compression = range of the shrunken predictions as a share of the range of the observed shares. Absolute attenuation = the absolute difference of the observed and the shrunken share of a stratum. Classification at the overall share. SD = standard deviation.


![figS9](SDB-20261208-vt-specialised_figS9.png)

Figure S9 (S4 Text). Observed stratum shares (simple means, black) and shrunken predictions of the random-effects MAIHDA (orange) of the A-SD strata, ordered by the shrunken prediction. Each vertical segment joins the values of a stratum. Hollow markers: strata with fewer than 30 contacts. Dashed line: the overall share, the threshold of the classification. Source: Väntetider till specialiserad vård, Status: Genomförd, extracted 17 September 2026.

**Table SI-3. Sensitivity analyses: the summary measures under the handlings of the masked cells and the other versions of the spec.**

| Outcome | Version | N | K | Share (%) | VPC A-SD, crude | CCI, crude | VPC* A-SD, corrected | CCI*, corrected | coAUC A-SD | coAUC region | CCI | G | CMI |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| First visit | main analysis (complete case, H1) | 2,665,119 | 252 | 16.48 | 7.82 | 93.85 | 5.21 | 91.86 | 71.15 | 70.18 | 91.9 | 1.4 | 6.7 |
| First visit | patient-chosen long waits added back | 2,724,766 | 252 | 18.31 | 7.19 | 93.27 | 4.38 | 89.73 | 69.47 | 68.28 | 89.7 | 1.7 | 8.6 |
| Treatment | main analysis (complete case, H1) | 924,126 | 250 | 13.75 | 14.17 | 91.08 | 7.62 | 74.46 | 79.29 | 77.87 | 74.5 | 0.8 | 24.7 |
| Treatment | H2 margin allocation | 927,184 | 252 | 13.80 | 14.19 | 91.10 | 7.86 | 77.84 | 79.28 | 77.86 | 77.8 | 1.4 | 20.8 |
| Treatment | H3 margins, low-risk strata first | 927,184 | 252 | 13.80 | 14.22 | 90.92 | 10.50 | 66.57 | 79.27 | 77.86 | 66.6 | 2.7 | 30.7 |
| Treatment | H4 margins, high-risk strata first | 927,184 | 252 | 13.80 | 14.31 | 90.32 | 9.35 | 58.39 | 79.34 | 77.86 | 58.4 | 1.4 | 40.2 |
| Treatment | H5 incomplete region-months dropped | 906,355 | 250 | 13.21 | 13.43 | 90.38 | 7.13 | 73.17 | 79.00 | 77.51 | 73.2 | 1.1 | 25.7 |
| Treatment | H6 the 8 regions with masking dropped | 854,939 | 156 | 12.06 | 12.66 | 90.18 | 7.12 | 72.81 | 78.99 | 77.43 | 72.8 | 4.4 | 22.8 |
| Treatment | patient-chosen long waits added back | 943,789 | 250 | 15.55 | 14.64 | 91.62 | 6.86 | 71.60 | 78.68 | 77.19 | 71.6 | 1.0 | 27.4 |

Main analysis = complete case (H1), the masked stratum-periods left out. H2 = the masked contacts allocated to the cells of the region-period by iterative proportional fitting to the published margins. H3 and H4 = extreme allocations, low-risk or high-risk strata first. H5 = the region-periods with masking dropped. H6 = the regions with masking dropped. PC = patient-chosen long waits added back. Outcomes without masked cells have no handling. Values as printed by hub/sensitivity.py. The changes from the main analysis and the estimates at full precision are in the locked file (sens.&lt;version&gt;.change and sens.&lt;version&gt;.est of each outcome).


**Table SI-5. The intervals of the summary measures: within-context percentile intervals recentred on the estimate and truncated (used throughout), the raw percentile intervals, and the cluster bootstrap that resamples the regions.**

| Outcome | Measure | Estimate | Within-context, recentred | Shift | Within-context, raw | Cluster bootstrap by region |
|---|---|---|---|---|---|---|
| First visit | VPC A-SD strata, crude | 7.82 | 7.75 to 7.88 | 0.01 | 7.77 to 7.90 | 2.47 to 11.31 |
| First visit | VPC A-SD strata, standardised, corrected | 5.21 | 5.14 to 5.29 | 0.02 | 5.16 to 5.31 | 3.10 to 7.36 |
| First visit | VPC region, crude | 7.34 | 7.28 to 7.40 | 0.00 | 7.28 to 7.40 | 1.87 to 10.97 |
| First visit | VPC region, standardised, corrected | 4.79 | 4.72 to 4.87 | 0.00 | 4.72 to 4.87 | 2.64 to 6.95 |
| First visit | CCI, crude | 93.85 | 93.65 to 94.07 | −0.13 | 93.51 to 93.94 | 75.08 to 97.29 |
| First visit | CCI, standardised, corrected | 91.86 | 91.43 to 92.30 | −0.36 | 91.07 to 91.93 | 84.36 to 95.26 |
| First visit | coAUC, A-SD strata | 71.15 | 71.07 to 71.23 | 0.01 | 71.08 to 71.24 | 60.54 to 75.09 |
| First visit | coAUC, region level | 70.18 | 70.10 to 70.25 | 0.00 | 70.10 to 70.25 | 58.53 to 74.09 |
| First visit | CCI (decomposition) | 91.86 | 91.43 to 92.30 | −0.36 | 91.07 to 91.93 | 84.36 to 95.26 |
| First visit | G (decomposition) | 1.44 | 1.25 to 1.64 | 0.02 | 1.26 to 1.66 | 0.78 to 4.34 |
| First visit | CMI (decomposition) | 6.69 | 6.30 to 7.10 | 0.35 | 6.64 to 7.45 | 3.75 to 11.82 |
| Treatment | VPC A-SD strata, crude | 14.17 | 14.03 to 14.31 | 0.04 | 14.07 to 14.35 | 3.49 to 19.66 |
| Treatment | VPC A-SD strata, standardised, corrected | 7.62 | 7.34 to 7.91 | 0.23 | 7.57 to 8.14 | 4.45 to 11.07 |
| Treatment | VPC region, crude | 12.91 | 12.78 to 13.03 | 0.00 | 12.78 to 13.03 | 2.13 to 18.65 |
| Treatment | VPC region, standardised, corrected | 5.68 | 5.38 to 6.00 | 0.01 | 5.39 to 6.02 | 2.61 to 9.22 |
| Treatment | CCI, crude | 91.08 | 90.70 to 91.46 | −0.24 | 90.46 to 91.22 | 56.65 to 95.98 |
| Treatment | CCI, standardised, corrected | 74.46 | 70.86 to 77.64 | −1.99 | 68.88 to 75.65 | 55.05 to 84.64 |
| Treatment | coAUC, A-SD strata | 79.29 | 79.17 to 79.40 | 0.03 | 79.21 to 79.43 | 61.30 to 83.78 |
| Treatment | coAUC, region level | 77.87 | 77.76 to 77.98 | 0.00 | 77.76 to 77.98 | 57.71 to 82.61 |
| Treatment | CCI (decomposition) | 74.46 | 70.86 to 77.64 | −1.99 | 68.88 to 75.65 | 55.05 to 84.64 |
| Treatment | G (decomposition) | 0.82 | 0.41 to 1.31 | 0.10 | 0.52 to 1.41 | 0.54 to 7.07 |
| Treatment | CMI (decomposition) | 24.72 | 21.60 to 28.30 | 1.88 | 23.48 to 30.18 | 13.56 to 41.33 |

B = 2,000 replicates, seed 2026. Shift = mean of the replicates minus the estimate. The cluster bootstrap treats the regions as exchangeable draws, the assumption that Simple-Means MAIHDA declines, and is shown for comparison only (S2 Text, B.6). Values in percent, as printed by hub/bootstrap_compare.py.


## Analyst notes

*None. Notes are drafted with keys and rendered with the toolkit in the delivery stage of an analysis (hub/write_with_keys.py, --notes of hub/report_full.py).*

## Provenance

- Specification: SDB-20261208-vt-specialised_spec.yaml, SHA-256 98d3119922125fd9107b47b47b045b007ca9b564a3bafd830776e599ec0fc8da, locked 8 December 2026.
- Data file: input/Statistikdatabasen_2026-09-17 14_01_28.xlsx, SHA-256 bb8f7dcaa3b170de02f52c9f767b7fe1e8c491536de7aea513f17f6a41695eac.
- Stratum table of First visit: SHA-256 19589307739a86fe300b73085ba894622ac1ba350711c0aedde6ba857f285776.
- Stratum table of Treatment: SHA-256 f5d609498873efc53d8f8471c32ea04531e9fc22e228f5b9fe8a5763a79e3f67.
- Toolkit: smaihda-hub 1.6.0, commit 2959ae4ae4ce061d0f7a7c2be8a31481b6879567, repository https://github.com/Lund-University-Social-Epidemiology/smaihda-hub.
- Engine: smaihda 1.10.0, commit 1ec2dc474f74bae9e6f8060f2b075ee85328a6a8, Python file SHA-256 0ff92f6d256f7352f74cf7fea9b9b58ea5011ffae7cb15c98b4fb4276761d5d3, R file SHA-256 8b4be8afe30630c0cce6ed63c13b4f3a8501e854ea423935310d2c5322d13fca.
- Environment: Python 3.13.18, numpy 2.5.3, R 4.3.3.
- Results locked 8 December 2026.

## References

- Merlo J, Bashir NZ, Rodriguez-Lopez M, Khalaf K, Öberg J, Perez-Vicente R. Describing health inequalities without distortion: Simple-Means MAIHDA vs Random-Effects MAIHDA. Version 2. medRxiv. 2026. doi:10.64898/2026.08.17.26360592.
- Merlo J, Öberg J, Rodriguez-Lopez M, Perez-Vicente R. Inequalities in self-rated health across European Union countries: a Simple-Means MAIHDA demonstration using the European Social Survey. Version 2. medRxiv. 2026. doi:10.64898/2026.10.20.26366006.
- Merlo J, Wagner P, Leckie G. A simple multilevel approach for analysing geographical inequalities in public health reports: The case of municipality differences in obesity. Health Place. 2019;58:102145. doi:10.1016/j.healthplace.2019.102145.
- Tjur T. Coefficients of determination in logistic regression models. A new proposal: the coefficient of discrimination. The American Statistician. 2009;63(4):366-72.
- Goldstein H, Browne W, Rasbash J. Partitioning variation in multilevel models. Understanding Statistics. 2002;1(4):223-31.
- smaihda, version 1.10.0. Zenodo. doi:10.5281/zenodo.24404839 (version 1.10.0); all versions doi:10.5281/zenodo.24404837.
