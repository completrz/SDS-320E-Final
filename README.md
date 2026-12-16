# CS2 Round Duration Analysis

An exploratory statistical analysis of professional Counter-Strike 2 (CS2) matches, investigating how round duration is associated with the timing of the opening kill and the winning side.

**Status:** Completed (Fall 2026)

## Research Questions

1. How is active round duration associated with the timing of the opening kill?
2. How is active round duration associated with the winning side of the round?

## Dataset

**Source:** [OpenCS2 Dataset](https://huggingface.co/datasets/blanchon/opencs2_dataset)

The dataset contains round-level statistics from professional CS2 matches.

The analysis focuses on three variables:

| Variable | Description | Type |
|---|---|---|
| `active_round_duration_s` | Round duration in seconds, excluding freeze time | Numeric Response |
| `opening_kill_seconds` | Time until the first kill in seconds | Numeric Explanatory |
| `winner_side` | Winning side (CT or T) | Binary Categorical Explanatory |

## Data Preparation

The original dataset contained **16,527 rounds**.

The preprocessing steps included:

- Calculating active round duration from game tick data.
- Removing 14 observations with missing opening-kill times.
- Randomly selecting one round per match to reduce dependence between observations.
- Verifying the cleaned dataset for missing and invalid values.

The final dataset contains **359 observations**, representing 359 different matches.

## Analysis

The project uses R to examine the distributions of the three variables and investigate their relationships.

Descriptive analysis includes:

- Histograms of active round duration and opening-kill time.
- A scatterplot comparing opening-kill time with active round duration.
- A bar chart of winning-side frequencies.
- Side-by-side boxplots comparing active round duration by winning side.

## Model Analysis

A multiple linear regression model was fit in R with active round duration as the response and opening-kill time and winning side as the predictors (CT is the reference level).

| Term | Estimate | Std. Error | t-stat | p-value |
|---|---|---|---|---|
| Intercept | 56.105 | 2.869 | 19.555 | < 0.0001 |
| Opening kill (s) | 0.644 | 0.067 | 9.634 | < 0.0001 |
| Winning side (T) | 13.722 | 2.860 | 4.797 | < 0.0001 |

Model df: (2, 356) · Adjusted R²: 0.2386
![Active round duration by opening-kill timing and winning side, with fitted regression lines for CT and T](images/model-plot.png)

**Findings**

- Controlling for winning side, each additional second until the opening kill is associated with a 0.644-second increase in active round duration.
- Controlling for opening-kill time, rounds won by T last 13.722 seconds longer on average than rounds won by CT.
- Together, the two predictors explain about 24% of the variation in active round duration.

**Assumption checks**

| Assumption | Status | Notes |
|---|---|---|
| Random sample | Partially met | Rounds were randomly selected within matches, but the matches may not have been randomly selected. |
| Independent observations | Met | One round per match. |
| Linearity (opening kill) | Met | No curvature in the residual plot. |
| Normal residuals | Partially met | Residual histogram is slightly right-skewed. |
| Equal variance | Partially met | Residual plot shows slight funneling. |

## Tools

- R
- RStudio
- R Markdown
- Apache Arrow
- Git / GitHub

## Limitations

The original matches were not randomly sampled from all professional CS2 matches. Although one round was randomly selected per match, the results may not generalize to the entire professional CS2 population. The model's residuals also show a slight right skew and slight funneling, so the normality and equal-variance assumptions are only partially met.

## Project Context

Developed for SDS 320E at The University of Texas at Austin.

AI was used to assist with R programming, debugging, and reviewing explanations.
