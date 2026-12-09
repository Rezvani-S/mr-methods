# Simulates a mock client survey for a streaming service.
# 18 attitude items (1-5 agreement scale) + 4 demographics, with 4 hidden segments.
# Returns a list: survey (what a client would give you), truth (hidden segments), items (codebook).

simulate_streaming_survey <- function(n = 1200, seed = 2026) {
  set.seed(seed)

  # Codebook: item code, short label, and the true mean (1-5) in each hidden segment
  items <- tibble::tribble(
    ~item, ~label,                                   ~deal, ~content, ~family, ~reluctant,
    "p1",  "Price is my main choice factor",           4.3,   2.3,      3.4,     3.5,
    "p2",  "Would switch to save 3 EUR/month",         4.2,   2.0,      3.0,     3.0,
    "p3",  "I look for discounts and bundles",         4.4,   2.6,      3.5,     3.0,
    "c1",  "I watch new releases right away",          2.5,   4.5,      3.0,     1.8,
    "c2",  "Exclusive content is worth paying for",    2.0,   4.3,      3.0,     1.7,
    "c3",  "I stream more than 2 hours a day",         3.0,   4.2,      3.2,     2.0,
    "f1",  "Kids' content is important to me",         2.8,   2.3,      4.5,     2.4,
    "f2",  "I share my account with family",           2.8,   2.8,      4.3,     2.4,
    "f3",  "Parental controls matter to me",           2.6,   2.2,      4.4,     2.5,
    "t1",  "I find streaming apps confusing",          2.5,   1.6,      2.4,     4.0,
    "t2",  "I prefer traditional TV",                  2.5,   1.7,      2.6,     4.2,
    "t3",  "I stream only because others at home do",  2.4,   1.8,      2.5,     4.1,
    "q1",  "HD/4K quality matters to me",              2.8,   4.4,      3.2,     2.2,
    "q2",  "Ad-free viewing is worth paying for",      2.3,   4.3,      3.6,     2.0,
    "s1",  "I discuss shows with friends",             3.0,   4.3,      3.0,     1.9,
    "s2",  "I follow recommendations on social media", 3.2,   4.0,      2.8,     1.8,
    "g1",  "I am satisfied with my current service",   3.0,   3.6,      3.4,     2.6,
    "g2",  "I care about streaming's climate impact",  3.0,   3.0,      3.1,     3.0
  )

  seg_labels <- c("Deal seekers", "Content enthusiasts", "Family planners", "Reluctant users")
  seg_id <- sample(1:4, n, replace = TRUE, prob = c(0.30, 0.25, 0.25, 0.20))

  mu    <- as.matrix(items[, c("deal", "content", "family", "reluctant")])  # 18 x 4
  style <- rnorm(n, 0, 0.3)   # personal response style: some people agree more with everything

  resp <- sapply(seq_len(nrow(items)), function(j) {
    x <- mu[j, seg_id] + style + rnorm(n, 0, 0.9)
    pmin(pmax(round(x), 1), 5)
  })
  colnames(resp) <- items$item

  demo <- tibble::tibble(
    resp_id      = seq_len(n),
    age          = round(pmin(pmax(rnorm(n, c(34, 29, 41, 57)[seg_id], 9), 18), 79)),
    female       = rbinom(n, 1, c(0.45, 0.45, 0.60, 0.50)[seg_id]),
    kids_at_home = rbinom(n, 1, c(0.30, 0.20, 0.85, 0.15)[seg_id]),
    income_k     = round(pmax(rnorm(n, c(32, 48, 52, 40)[seg_id], 12), 8))
  )

  list(
    survey = dplyr::bind_cols(demo, tibble::as_tibble(resp)),
    truth  = tibble::tibble(resp_id = seq_len(n), true_segment = seg_labels[seg_id]),
    items  = dplyr::select(items, item, label)
  )
}
