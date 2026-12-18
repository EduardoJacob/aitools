
<!-- README.md is generated from README.Rmd. Please edit that file  -->

<p align="center">

<img src="images/R Programming.png" alt="R Programming" width="600">
</p>

# aitools <img src="man/figures/logo.png" align="right" height="138" alt="aitools package" />

<!-- badges: start -->

<!-- badges: end -->

This R Package contains a collection of functions to access AI models

take a look at my youtube playlist with R Tutorials:

------------------------------------------------------------------------

<https://www.youtube.com/playlist?list=PLRbCt61PaxX2d0_QXh6Qi6_jAQd66fmcI>

------------------------------------------------------------------------

## Installation

You can install the development version of aitools from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("EduardoJacob/aitools")
```

# aitools Package Summary

## Package Overview

**aitools** is a lightweight R package by Eduardo Jacob (version
2026.12.08, MIT license) that provides a small collection of tools for
accessing AI models. It acts as a unified, simple wrapper around several
LLM backends — both cloud-based and local — so the user can query
different AI providers with a consistent calling style.

- **Author:** Eduardo Jacob (ORCID: 0009-0009-2103-852X)
- **License:** MIT
- **Requires:** R (\>= 4.1.2)
- **Key dependencies:** `caTools`, `ellmer`, `gemini.R`, `shinychat`

## Exported Functions

### 1. `gemini(prompt, model, image)` — File: `R/gemini.R`

Submits a text prompt to Google’s Gemini API via the `gemini.R` package.

| Parameter | Description                                              |
|-----------|----------------------------------------------------------|
| `prompt`  | The text prompt (required)                               |
| `model`   | Optional Gemini model name (default: `"3.5-flash-lite"`) |
| `image`   | Optional image file to include in the request            |

**Behavior:** - Requires the `GEMINI_API_KEY` environment variable to be
set (e.g., in `.Renviron`); stops with an error if it is empty. - If an
`image` is provided, calls `gemini.R::gemini_image()`; otherwise calls
`gemini.R::gemini()`. - Logs the call and the elapsed time (in seconds)
via `message()`. - Returns the model’s answer.

### 2. `lmstudio(prompt, model, image, verbose = FALSE)` — File: `R/lmstudio.R`

Submits a prompt to a local [LM Studio](https://lmstudio.ai/) LLM via
the `ellmer` package.

| Parameter | Description |
|----|----|
| `prompt` | The text prompt; if missing, launches an interactive chat app (`shinychat::chat_app()`) |
| `model` | Optional LM Studio model name; if missing, uses the first model reported by `ellmer::models_lmstudio()` |
| `image` | Optional image file (sent via `ellmer::content_image_file()`) |
| `verbose` | If `TRUE`, includes the full prompt in the log message |

**Behavior:** - Requires a running LM Studio server. - Supports
multimodal queries (image + prompt). - Logs elapsed time and returns the
model’s answer.

### 3. `ollama(prompt)` — File: `R/ollama.R`

Submits a prompt to a local [Ollama](https://ollama.com/) LLM via the
`ellmer` package.

| Parameter | Description |
|----|----|
| `prompt` | The text prompt; if missing, launches an interactive chat app (`shinychat::chat_app()`) |

**Behavior:** - Automatically selects the model by running `ollama list`
in the shell, taking the last entry in the output and stripping the tag
suffix (`:.*`). - Uses `ellmer::chat_ollama()` for the actual chat
call. - Logs the elapsed time and returns the model’s answer.

### 4. `openrouter(model = "openrouter/auto", prompt)` — File: `R/openrouter.R`

Submits a prompt to [OpenRouter](https://openrouter.ai/), which routes
requests to many hosted models.

| Parameter | Description |
|----|----|
| `model` | Model name (default: `"openrouter/auto"`, the automatic router) |
| `prompt` | The text prompt; if missing, launches an interactive chat app (`shinychat::chat_app()`) |

**Behavior:** - Requires the `OPENROUTER_API_KEY` environment
variable. - Uses `ellmer::chat_openrouter()` internally. - Logs elapsed
time and returns the model’s answer.

### 5. `split(df, label, p)` — File: `R/split.R`

A machine-learning utility (not an AI-provider function): splits a
dataframe into training and test sets.

| Parameter | Description                                         |
|-----------|-----------------------------------------------------|
| `df`      | The dataframe to split                              |
| `label`   | The target variable (used for stratified splitting) |
| `p`       | Proportion of rows assigned to the training set     |

**Behavior:** - Uses `caTools::sample.split()` to stratify by the label
column. - Returns a list with two dataframes: `training_set` and
`test_set`. - Designed for convenient unpacking with `zeallot`:
`c(train, test) %<-% aitools::split(dataset, dataset$label, 0.8)`.

## Design Patterns

1.  **Uniform interface:** All four AI functions accept a `prompt` and
    return the model’s answer as a character string, making them
    interchangeable.
2.  **Graceful degradation:** Functions like `lmstudio`, `ollama`, and
    `openrouter` accept a `missing()` prompt to launch an interactive
    `shinychat` chat app instead of a one-shot query.
3.  **Timing instrumentation:** Each AI function measures and reports
    elapsed time via `message()`.
4.  **Local-first support:** LM Studio and Ollama enable fully local,
    private inference; Gemini and OpenRouter provide cloud access.
5.  **Environment-variable authentication:** API keys (`GEMINI_API_KEY`,
    `OPENROUTER_API_KEY`) are read from the environment (typically
    `.Renviron`).

## Usage Example

``` r
library(aitools)

# One-shot query to a cloud model
gemini("Qual a capital de Portugal?", model = "3.5-flash-lite")

# Query a local Ollama model
ollama("Explain linear regression")

# Split data for modeling
c(training_set, test_set) %<-% aitools::split(dataset, dataset$label, 0.8)
```
