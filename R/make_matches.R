library(dplyr)

df_participants <- read.csv("static/names.csv")

df_choices <- df_participants

matches <- list()

set.seed(1)


for (participant in df_participants$name) {
  bad_matches <- c(
    participant,
    df_participants |> filter(name == participant) |> pull(partner_name)
  )

  match <- df_choices |>
    filter(!(name %in% bad_matches)) |>
    slice_sample(n = 1) |>
    pull(name)

  matches[[participant]] <- data.frame(
    name = participant,
    email = df_participants |> filter(name == participant) |> pull(email),
    match = match
  )

  df_choices <- df_choices |> filter(name != match)
}
