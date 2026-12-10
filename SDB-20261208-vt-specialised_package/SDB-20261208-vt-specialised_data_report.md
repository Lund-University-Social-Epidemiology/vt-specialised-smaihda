# Data report: SDB-20261208-vt-specialised

Source: Väntetider till specialiserad vård, Status: Genomförd, https://sdb.socialstyrelsen.se, extracted 2026-09-17. Licence: CC0 1.0. Profile: socialstyrelsen_sdb.

Checks that stop the run: none failed

## Source file

Title: Väntetider till specialiserad vård, Status: Genomförd. Footer: Socialstyrelsens statistikdatabas 2026-09-17. 924 data rows, 69 columns.

Cells by status over the whole file: int: 58130, X: 1405, --: 525.

Periods in the source: 13 (2025-07 to 2026-07). Period count test: passed.

## Words of the reports

From the specification, which the analysis chat writes from the request and the data. The review checks them.

| Words | English |
|---|---|
| The unit of the counts | contact, contacts |
| Counts of persons (units.person) | no |
| The area | region, regions |
| The group of areas | Northern healthcare region |
| The period | month, months |
| Outcome fv | First visit |
| Outcome fv: its case, singular and plural | long wait, long waits |
| Outcome tr | Treatment |
| Outcome tr: its case, singular and plural | long wait, long waits |
| Dimension sex | sex |
| Dimension sex: categories, as in tables (in text) | Men (men); Women (women) |
| Dimension age6 | age |
| Dimension age6: categories, as in tables (in text) | 0–17 (aged 0–17); 18–34 (aged 18–34); 35–49 (aged 35–49); 50–64 (aged 50–64); 65–79 (aged 65–79); 80+ (aged 80 and over) |

## Files that describe the data

From the specification (source.documents), read in stage 1.

| File | Description | Licence | SHA-256 | In the package |
|---|---|---|---|---|
| statistik-register-vantetidsdatabasen-metadata.xlsx | The variables, definitions and code lists of the register Väntetidsdatabasen (Socialstyrelsen) | Not stated by the publisher | 7fa79c061696ad035331d6ca75fdd85a2567cff51c08140b5000b40cc4a200c9 | no, referenced |

## Known breaks in the reporting

From the specification (source.breaks). Reported, never acted on; an anomaly flag at the first period of a break in its area is marked in the table of the flags.

- From 2025-09, Södermanland: new record system. Source: Socialstyrelsen e-mail of 5 November 2026.
- From 2025-10, Dalarna: new record system. Source: Socialstyrelsen e-mail of 5 November 2026.
- From 2025-11, Blekinge: new record system. Source: Socialstyrelsen e-mail of 5 November 2026.

## Outcome fv: First visit

Case: Antal med väntetid över 90 dagar. Denominator: Totalt antal. Direction: A contact is a case when the first visit was completed after more than 90 days. A higher share is worse. The published indicator reports the share within 90 days, the complement.

| Item | Value |
|---|---|
| Contacts (denominator), analysed | 2665119 |
| Cases, analysed | 439191 |
| Share of cases, % | 16.48 |
| Strata occupied (n > 0) of the region by stratum grid | 252 of 252 |
| Published national total, included periods | 2665119 |
| Masked contacts, derived from the region margins | 0 (0.00% of the published total) |
| Published total = analysed + masked | yes |
| Checksums of the spec | passed |
| Region-periods | 273, of which 3 not reported by the region and 0 with masked cells |
| Stratum-periods masked / not reported | 0 / 36 |
| Region margins additive where every cell is visible | 270 of 270 region-periods |
| Empty strata after masking | 0 |
| Strata below minn (10) | 0 |
| Smallest stratum | Gotland, stratum 2, 1309 contacts |
| Anomaly flags | 1 |

Region-periods not reported: Blekinge 2025-11, Blekinge 2025-12, Västerbotten 2026-07.

Anomaly flags (rule national_share: the region's share of the national total of the period, against its median share; flagged below 0.5 or above 2.0 times the median). Reported, not acted on.

| Region | Period | Ratio to median | At the first period of a known break |
|---|---|---|---|
| Södermanland | 2025-09 | 0.31 | yes |

Anomaly flags of the share of cases (the difference between the share of cases of the region-period, from the published region totals, and the national share of the same period, against the median of that difference over the included periods of the region; flagged where it departs from that median by more than both 3 binomial standard errors and 5 percentage points, settings.anomaly_share; a change common to every region is not flagged): 24. Reported, not acted on.

| Region | Period | Share, % | National share, % | Difference from the nation, percentage points | Median difference, percentage points | Departure, percentage points |
|---|---|---|---|---|---|---|
| Södermanland | 2025-07 | 15.0 | 12.5 | +2.5 | +8.4 | -5.8 |
| Södermanland | 2025-08 | 19.4 | 20.2 | -0.8 | +8.4 | -9.1 |
| Östergötland | 2025-09 | 35.6 | 23.5 | +12.1 | +6.1 | +6.0 |
| Kalmar | 2025-07 | 17.5 | 12.5 | +4.9 | -0.2 | +5.1 |
| Kalmar | 2025-11 | 10.7 | 16.5 | -5.8 | -0.2 | -5.6 |
| Kalmar | 2026-07 | 16.5 | 10.8 | +5.7 | -0.2 | +5.9 |
| Gotland | 2025-10 | 11.0 | 20.0 | -9.0 | -2.8 | -6.2 |
| Blekinge | 2025-08 | 36.6 | 20.2 | +16.4 | +9.0 | +7.4 |
| Blekinge | 2026-01 | 19.0 | 16.9 | +2.1 | +9.0 | -6.9 |
| Värmland | 2025-12 | 22.6 | 14.2 | +8.3 | +15.1 | -6.8 |
| Dalarna | 2025-07 | 15.8 | 12.5 | +3.3 | +15.0 | -11.7 |
| Dalarna | 2025-08 | 23.6 | 20.2 | +3.4 | +15.0 | -11.5 |
| Dalarna | 2025-09 | 27.5 | 23.5 | +3.9 | +15.0 | -11.1 |
| Dalarna | 2025-10 | 20.3 | 20.0 | +0.3 | +15.0 | -14.7 |
| Dalarna | 2025-11 | 24.1 | 16.5 | +7.6 | +15.0 | -7.3 |
| Västernorrland | 2025-11 | 37.8 | 16.5 | +21.3 | +15.0 | +6.2 |
| Västernorrland | 2026-04 | 23.4 | 14.0 | +9.4 | +15.0 | -5.7 |
| Västernorrland | 2026-06 | 20.8 | 12.9 | +7.9 | +15.0 | -7.2 |
| Västernorrland | 2026-07 | 19.9 | 10.8 | +9.0 | +15.0 | -6.0 |
| Jämtland Härjedalen | 2025-07 | 16.9 | 12.5 | +4.4 | +11.2 | -6.8 |
| Västerbotten | 2025-07 | 22.2 | 12.5 | +9.7 | +25.3 | -15.6 |
| Västerbotten | 2025-09 | 54.0 | 23.5 | +30.5 | +25.3 | +5.2 |
| Norrbotten | 2025-07 | 22.4 | 12.5 | +9.8 | +18.3 | -8.5 |
| Norrbotten | 2026-07 | 23.7 | 10.8 | +12.8 | +18.3 | -5.5 |

Level shifts at the known breaks (the median difference between the share of cases of the region and the national share, before and from the first period of the break; flagged by the same limits, with the standard error of the difference). Reported, not acted on.

| Region | Break from | Median difference before, percentage points | Median difference from, percentage points | Shift, percentage points | Flagged |
|---|---|---|---|---|---|
| Södermanland | 2025-09 | +0.9 | +9.6 | +8.7 | yes |
| Blekinge | 2025-11 | +10.1 | +8.6 | -1.5 | no |
| Dalarna | 2025-10 | +3.4 | +17.3 | +13.9 | yes |

Share of cases by region and period, from the published region totals (%), for inspection. Not reported: --.

| Region | 2025-07 | 2025-08 | 2025-09 | 2025-10 | 2025-11 | 2025-12 | 2026-01 | 2026-02 | 2026-03 | 2026-04 | 2026-05 | 2026-06 | 2026-07 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Stockholm | 2.6 | 7.1 | 8.7 | 7.0 | 5.0 | 4.1 | 5.7 | 5.9 | 5.3 | 4.2 | 4.1 | 4.3 | 2.7 |
| Uppsala | 11.5 | 20.1 | 22.5 | 21.1 | 17.6 | 14.3 | 17.3 | 18.4 | 16.6 | 14.0 | 13.7 | 13.4 | 9.0 |
| Södermanland | 15.0 | 19.4 | 28.8 | 29.5 | 27.3 | 27.3 | 28.8 | 29.4 | 25.0 | 21.3 | 20.9 | 20.5 | 20.4 |
| Östergötland | 20.2 | 30.6 | 35.6 | 29.9 | 24.3 | 20.5 | 23.0 | 21.2 | 21.5 | 18.8 | 18.1 | 15.3 | 15.9 |
| Jönköping | 12.0 | 18.4 | 22.7 | 18.3 | 8.4 | 6.1 | 9.1 | 10.9 | 11.3 | 8.1 | 7.3 | 7.7 | 9.3 |
| Kronoberg | 7.4 | 14.4 | 18.3 | 15.4 | 11.8 | 11.3 | 14.9 | 17.1 | 14.4 | 9.4 | 10.4 | 9.6 | 10.7 |
| Kalmar | 17.5 | 20.0 | 21.0 | 18.4 | 10.7 | 12.4 | 16.3 | 18.9 | 16.1 | 13.9 | 15.0 | 16.1 | 16.5 |
| Gotland | 13.4 | 13.0 | 17.4 | 11.0 | 9.0 | 9.1 | 14.1 | 17.5 | 16.7 | 11.4 | 9.3 | 11.4 | 9.5 |
| Blekinge | 23.7 | 36.6 | 32.6 | 24.4 | -- | -- | 19.0 | 28.6 | 24.7 | 21.4 | 22.6 | 23.6 | 21.1 |
| Skåne | 20.0 | 27.5 | 30.3 | 26.5 | 21.4 | 19.5 | 20.7 | 21.3 | 20.1 | 16.5 | 15.7 | 15.6 | 14.2 |
| Halland | 14.1 | 20.2 | 23.1 | 21.4 | 14.3 | 14.9 | 15.8 | 14.4 | 11.8 | 10.6 | 10.8 | 9.1 | 7.8 |
| Västra Götaland | 13.3 | 22.4 | 27.0 | 22.3 | 17.6 | 14.4 | 17.0 | 18.2 | 17.9 | 14.7 | 15.7 | 14.0 | 11.5 |
| Värmland | 26.2 | 40.2 | 41.3 | 33.3 | 31.6 | 22.6 | 31.4 | 36.5 | 29.5 | 30.4 | 30.0 | 28.2 | 23.2 |
| Örebro | 30.1 | 42.0 | 44.3 | 37.6 | 32.6 | 28.2 | 36.1 | 37.0 | 36.9 | 33.8 | 31.0 | 28.2 | 26.8 |
| Västmanland | 13.0 | 20.7 | 27.2 | 23.3 | 19.9 | 14.5 | 17.5 | 17.4 | 16.3 | 12.7 | 13.7 | 11.1 | 9.4 |
| Dalarna | 15.8 | 23.6 | 27.5 | 20.3 | 24.1 | 26.9 | 35.7 | 36.8 | 35.7 | 30.2 | 32.6 | 27.9 | 29.2 |
| Gävleborg | 31.9 | 39.2 | 41.2 | 35.4 | 33.3 | 31.3 | 31.5 | 34.3 | 29.4 | 28.3 | 28.3 | 28.7 | 23.4 |
| Västernorrland | 26.2 | 35.2 | 42.1 | 38.8 | 37.8 | 31.4 | 32.6 | 34.2 | 29.9 | 23.4 | 27.4 | 20.8 | 19.9 |
| Jämtland Härjedalen | 16.9 | 34.1 | 38.3 | 31.2 | 30.3 | 25.0 | 30.9 | 33.9 | 31.2 | 24.7 | 24.3 | 22.5 | 20.3 |
| Västerbotten | 22.2 | 47.6 | 54.0 | 46.8 | 41.0 | 35.5 | 40.2 | 44.7 | 45.7 | 37.9 | 40.1 | 34.0 | -- |
| Norrbotten | 22.4 | 38.0 | 46.1 | 41.6 | 38.6 | 31.5 | 35.8 | 38.7 | 36.7 | 32.3 | 32.3 | 27.0 | 23.7 |

National series by period

| Period | Published n | Published cases | Analysed n | Analysed cases |
|---|---|---|---|---|
| 2025-07 | 150710 | 18881 | 150710 | 18881 |
| 2025-08 | 184552 | 37282 | 184552 | 37282 |
| 2025-09 | 234289 | 55137 | 234289 | 55137 |
| 2025-10 | 237812 | 47518 | 237812 | 47518 |
| 2025-11 | 216794 | 35750 | 216794 | 35750 |
| 2025-12 | 196408 | 27895 | 196408 | 27895 |
| 2026-01 | 208405 | 35217 | 208405 | 35217 |
| 2026-02 | 216387 | 39140 | 216387 | 39140 |
| 2026-03 | 240129 | 39885 | 240129 | 39885 |
| 2026-04 | 216877 | 30350 | 216877 | 30350 |
| 2026-05 | 207432 | 29087 | 207432 | 29087 |
| 2026-06 | 214744 | 27797 | 214744 | 27797 |
| 2026-07 | 140580 | 15252 | 140580 | 15252 |

## Outcome tr: Treatment

Case: Antal med väntetid över 90 dagar. Denominator: Totalt antal. Direction: A contact is a case when the treatment was completed after more than 90 days. A higher share is worse. The published indicator reports the share within 90 days, the complement.

| Item | Value |
|---|---|
| Contacts (denominator), analysed | 924126 |
| Cases, analysed | 127091 |
| Share of cases, % | 13.75 |
| Strata occupied (n > 0) of the region by stratum grid | 250 of 252 |
| Published national total, included periods | 927185 |
| Masked contacts, derived from the region margins | 3059 (0.33% of the published total) |
| Published total = analysed + masked | yes |
| Checksums of the spec | passed |
| Region-periods | 273, of which 2 not reported by the region and 49 with masked cells |
| Stratum-periods masked / not reported | 229 / 24 |
| Region margins additive where every cell is visible | 222 of 222 region-periods |
| Empty strata after masking | 2 |
| Strata below minn (10) | 0 |
| Smallest stratum | Västerbotten, stratum 7, 18 contacts |
| Anomaly flags | 10 |

Region-periods not reported: Blekinge 2025-11, Västerbotten 2026-07.

Empty strata: Gävleborg stratum 1, Gävleborg stratum 7.

Anomaly flags (rule national_share: the region's share of the national total of the period, against its median share; flagged below 0.5 or above 2.0 times the median). Reported, not acted on.

| Region | Period | Ratio to median | At the first period of a known break |
|---|---|---|---|
| Södermanland | 2025-09 | 0.11 | yes |
| Blekinge | 2025-07 | 2.47 |  |
| Blekinge | 2025-08 | 3.01 |  |
| Blekinge | 2025-09 | 2.97 |  |
| Blekinge | 2025-10 | 2.86 |  |
| Blekinge | 2026-02 | 0.03 |  |
| Blekinge | 2026-03 | 0.04 |  |
| Blekinge | 2026-07 | 0.21 |  |
| Västerbotten | 2025-07 | 0.47 |  |
| Norrbotten | 2025-07 | 0.37 |  |

Anomaly flags of the share of cases (the difference between the share of cases of the region-period, from the published region totals, and the national share of the same period, against the median of that difference over the included periods of the region; flagged where it departs from that median by more than both 3 binomial standard errors and 5 percentage points, settings.anomaly_share; a change common to every region is not flagged): 60. Reported, not acted on.

| Region | Period | Share, % | National share, % | Difference from the nation, percentage points | Median difference, percentage points | Departure, percentage points |
|---|---|---|---|---|---|---|
| Stockholm | 2025-09 | 3.6 | 20.4 | -16.8 | -11.3 | -5.5 |
| Stockholm | 2026-07 | 0.9 | 6.7 | -5.8 | -11.3 | +5.5 |
| Södermanland | 2025-09 | 75.0 | 20.4 | +54.6 | +17.7 | +36.9 |
| Södermanland | 2025-10 | 27.7 | 16.7 | +11.1 | +17.7 | -6.6 |
| Södermanland | 2026-02 | 37.4 | 14.5 | +22.9 | +17.7 | +5.2 |
| Södermanland | 2026-05 | 22.1 | 12.2 | +9.9 | +17.7 | -7.8 |
| Kronoberg | 2026-03 | 19.0 | 14.4 | +4.6 | -2.5 | +7.1 |
| Kalmar | 2026-04 | 13.3 | 12.6 | +0.7 | +6.1 | -5.4 |
| Kalmar | 2026-06 | 10.7 | 9.9 | +0.9 | +6.1 | -5.2 |
| Gotland | 2025-07 | 2.9 | 8.0 | -5.1 | +3.1 | -8.2 |
| Gotland | 2025-09 | 38.9 | 20.4 | +18.5 | +3.1 | +15.4 |
| Gotland | 2025-10 | 27.1 | 16.7 | +10.4 | +3.1 | +7.3 |
| Gotland | 2026-07 | 1.2 | 6.7 | -5.5 | +3.1 | -8.5 |
| Blekinge | 2025-07 | 8.8 | 8.0 | +0.8 | +12.0 | -11.2 |
| Blekinge | 2025-12 | 33.6 | 11.5 | +22.1 | +12.0 | +10.1 |
| Blekinge | 2026-01 | 37.0 | 14.4 | +22.6 | +12.0 | +10.6 |
| Blekinge | 2026-07 | 2.4 | 6.7 | -4.3 | +12.0 | -16.3 |
| Halland | 2025-07 | 39.7 | 8.0 | +31.6 | +14.4 | +17.3 |
| Halland | 2025-08 | 49.1 | 17.2 | +31.8 | +14.4 | +17.5 |
| Halland | 2025-09 | 53.5 | 20.4 | +33.1 | +14.4 | +18.7 |
| Halland | 2025-10 | 40.6 | 16.7 | +23.9 | +14.4 | +9.6 |
| Halland | 2026-04 | 20.9 | 12.6 | +8.3 | +14.4 | -6.0 |
| Halland | 2026-05 | 19.5 | 12.2 | +7.2 | +14.4 | -7.1 |
| Halland | 2026-06 | 16.6 | 9.9 | +6.8 | +14.4 | -7.6 |
| Halland | 2026-07 | 11.9 | 6.7 | +5.2 | +14.4 | -9.1 |
| Värmland | 2025-07 | 12.9 | 8.0 | +4.9 | +24.7 | -19.8 |
| Värmland | 2025-09 | 51.6 | 20.4 | +31.1 | +24.7 | +6.4 |
| Värmland | 2025-12 | 30.5 | 11.5 | +19.0 | +24.7 | -5.7 |
| Värmland | 2026-06 | 28.8 | 9.9 | +18.9 | +24.7 | -5.8 |
| Värmland | 2026-07 | 17.3 | 6.7 | +10.6 | +24.7 | -14.1 |
| Örebro | 2025-07 | 26.0 | 8.0 | +17.9 | +29.2 | -11.3 |
| Örebro | 2026-06 | 33.8 | 9.9 | +23.9 | +29.2 | -5.3 |
| Örebro | 2026-07 | 23.6 | 6.7 | +16.9 | +29.2 | -12.3 |
| Dalarna | 2025-08 | 33.3 | 17.2 | +16.1 | +10.9 | +5.2 |
| Dalarna | 2025-09 | 40.2 | 20.4 | +19.8 | +10.9 | +8.9 |
| Dalarna | 2026-06 | 13.5 | 9.9 | +3.7 | +10.9 | -7.2 |
| Dalarna | 2026-07 | 11.0 | 6.7 | +4.3 | +10.9 | -6.6 |
| Gävleborg | 2025-07 | 36.6 | 8.0 | +28.5 | +16.5 | +12.1 |
| Gävleborg | 2026-06 | 14.9 | 9.9 | +5.0 | +16.5 | -11.5 |
| Västernorrland | 2025-07 | 5.2 | 8.0 | -2.8 | +7.3 | -10.1 |
| Västernorrland | 2025-09 | 37.2 | 20.4 | +16.8 | +7.3 | +9.5 |
| Västernorrland | 2026-02 | 27.5 | 14.5 | +13.0 | +7.3 | +5.7 |
| Västernorrland | 2026-06 | 9.3 | 9.9 | -0.6 | +7.3 | -7.9 |
| Västernorrland | 2026-07 | 4.2 | 6.7 | -2.5 | +7.3 | -9.8 |
| Jämtland Härjedalen | 2025-07 | 40.2 | 8.0 | +32.2 | +23.1 | +9.1 |
| Jämtland Härjedalen | 2025-08 | 50.1 | 17.2 | +32.9 | +23.1 | +9.8 |
| Jämtland Härjedalen | 2025-09 | 53.6 | 20.4 | +33.2 | +23.1 | +10.2 |
| Västerbotten | 2025-07 | 80.5 | 8.0 | +72.5 | +37.4 | +35.1 |
| Västerbotten | 2025-08 | 78.6 | 17.2 | +61.4 | +37.4 | +24.1 |
| Västerbotten | 2025-09 | 75.1 | 20.4 | +54.7 | +37.4 | +17.3 |
| Västerbotten | 2025-11 | 58.7 | 13.4 | +45.3 | +37.4 | +7.9 |
| Västerbotten | 2025-12 | 81.3 | 11.5 | +69.8 | +37.4 | +32.5 |
| Västerbotten | 2026-02 | 41.5 | 14.5 | +27.0 | +37.4 | -10.3 |
| Västerbotten | 2026-03 | 36.2 | 14.4 | +21.8 | +37.4 | -15.6 |
| Västerbotten | 2026-04 | 29.2 | 12.6 | +16.6 | +37.4 | -20.7 |
| Västerbotten | 2026-05 | 31.6 | 12.2 | +19.4 | +37.4 | -18.0 |
| Västerbotten | 2026-06 | 38.1 | 9.9 | +28.3 | +37.4 | -9.1 |
| Norrbotten | 2025-08 | 56.3 | 17.2 | +39.1 | +29.6 | +9.5 |
| Norrbotten | 2026-06 | 26.4 | 9.9 | +16.6 | +29.6 | -13.0 |
| Norrbotten | 2026-07 | 20.6 | 6.7 | +13.9 | +29.6 | -15.7 |

Level shifts at the known breaks (the median difference between the share of cases of the region and the national share, before and from the first period of the break; flagged by the same limits, with the standard error of the difference). Reported, not acted on.

| Region | Break from | Median difference before, percentage points | Median difference from, percentage points | Shift, percentage points | Flagged |
|---|---|---|---|---|---|
| Södermanland | 2025-09 | +17.2 | +17.7 | +0.5 | no |
| Blekinge | 2025-11 | +12.0 | +10.3 | -1.7 | no |
| Dalarna | 2025-10 | +16.1 | +9.4 | -6.7 | yes |

Share of cases by region and period, from the published region totals (%), for inspection. Not reported: --.

| Region | 2025-07 | 2025-08 | 2025-09 | 2025-10 | 2025-11 | 2025-12 | 2026-01 | 2026-02 | 2026-03 | 2026-04 | 2026-05 | 2026-06 | 2026-07 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Stockholm | 1.2 | 3.4 | 3.6 | 3.0 | 2.1 | 1.8 | 1.9 | 1.6 | 1.9 | 1.5 | 1.9 | 1.8 | 0.9 |
| Uppsala | 14.9 | 27.2 | 30.9 | 24.8 | 21.4 | 16.3 | 20.5 | 21.4 | 17.2 | 14.2 | 15.6 | 12.7 | 11.7 |
| Södermanland | 24.2 | 35.4 | 75.0 | 27.7 | 31.5 | 31.9 | 32.2 | 37.4 | 32.1 | 29.0 | 22.1 | 25.5 | 22.1 |
| Östergötland | 19.6 | 35.0 | 37.5 | 30.7 | 26.2 | 23.7 | 27.2 | 26.6 | 28.8 | 27.9 | 27.3 | 21.7 | 15.6 |
| Jönköping | 3.4 | 15.8 | 14.8 | 9.6 | 7.0 | 5.2 | 9.9 | 12.5 | 12.5 | 6.6 | 6.7 | 5.6 | 2.8 |
| Kronoberg | 2.7 | 13.9 | 17.4 | 13.1 | 10.0 | 8.9 | 14.7 | 15.6 | 19.0 | 14.3 | 11.5 | 9.8 | 4.2 |
| Kalmar | 17.9 | 22.0 | 28.5 | 26.3 | 19.5 | 16.4 | 20.5 | 21.3 | 19.8 | 13.3 | 14.1 | 10.7 | 13.4 |
| Gotland | 2.9 | 26.5 | 38.9 | 27.1 | 17.2 | 14.4 | 19.2 | 13.6 | 14.0 | 15.7 | 20.3 | 11.8 | 1.2 |
| Blekinge | 8.8 | 33.0 | 32.2 | 28.8 | -- | 33.6 | 37.0 | 3.4 | 8.8 | 21.0 | 25.2 | 22.1 | 2.4 |
| Skåne | 16.4 | 25.5 | 33.4 | 29.2 | 24.2 | 23.1 | 24.8 | 24.3 | 23.4 | 21.7 | 20.1 | 14.5 | 12.2 |
| Halland | 39.7 | 49.1 | 53.5 | 40.6 | 32.0 | 27.5 | 26.5 | 26.8 | 28.8 | 20.9 | 19.5 | 16.6 | 11.9 |
| Västra Götaland | 13.2 | 28.3 | 31.9 | 26.7 | 21.0 | 16.7 | 22.2 | 22.8 | 23.8 | 19.8 | 19.2 | 18.0 | 16.2 |
| Värmland | 12.9 | 40.4 | 51.6 | 46.3 | 40.4 | 30.5 | 39.1 | 43.1 | 40.0 | 37.7 | 37.0 | 28.8 | 17.3 |
| Örebro | 26.0 | 43.6 | 52.2 | 49.2 | 44.0 | 36.2 | 40.8 | 43.7 | 45.7 | 45.4 | 42.7 | 33.8 | 23.6 |
| Västmanland | 2.6 | 10.3 | 14.8 | 11.6 | 9.2 | 9.0 | 11.1 | 12.2 | 13.1 | 10.5 | 9.1 | 6.5 | 1.6 |
| Dalarna | 21.3 | 33.3 | 40.2 | 29.9 | 22.0 | 23.0 | 22.5 | 26.1 | 25.3 | 22.8 | 20.1 | 13.5 | 11.0 |
| Gävleborg | 36.6 | 35.7 | 39.0 | 28.2 | 33.2 | 26.8 | 33.9 | 31.0 | 36.4 | 28.5 | 26.8 | 14.9 | 17.6 |
| Västernorrland | 5.2 | 24.7 | 37.2 | 25.0 | 20.1 | 14.2 | 17.5 | 27.5 | 22.1 | 20.8 | 19.6 | 9.3 | 4.2 |
| Jämtland Härjedalen | 40.2 | 50.1 | 53.6 | 44.6 | 41.8 | 29.6 | 36.7 | 35.4 | 37.5 | 32.7 | 32.0 | 32.9 | 33.1 |
| Västerbotten | 80.5 | 78.6 | 75.1 | 53.5 | 58.7 | 81.3 | 52.3 | 41.5 | 36.2 | 29.2 | 31.6 | 38.1 | -- |
| Norrbotten | 47.2 | 56.3 | 56.0 | 48.3 | 41.3 | 35.6 | 46.8 | 45.8 | 40.7 | 42.2 | 39.4 | 26.4 | 20.6 |

National series by period

| Period | Published n | Published cases | Analysed n | Analysed cases |
|---|---|---|---|---|
| 2025-07 | 38415 | 3085 | 38137 | 3033 |
| 2025-08 | 60859 | 10476 | 60461 | 10342 |
| 2025-09 | 85277 | 17412 | 85171 | 17349 |
| 2025-10 | 89636 | 14939 | 89510 | 14900 |
| 2025-11 | 80712 | 10823 | 80645 | 10783 |
| 2025-12 | 69763 | 7989 | 69623 | 7952 |
| 2026-01 | 72084 | 10384 | 71687 | 10241 |
| 2026-02 | 77048 | 11149 | 76680 | 11032 |
| 2026-03 | 87836 | 12674 | 87369 | 12570 |
| 2026-04 | 80450 | 10154 | 80234 | 10073 |
| 2026-05 | 76187 | 9314 | 76104 | 9279 |
| 2026-06 | 72373 | 7135 | 72373 | 7135 |
| 2026-07 | 36545 | 2451 | 36132 | 2402 |

