library(blastula)
library(purrr)


# Create email
make_email <- function(match) {
  email <- compose_email(
    body = md(
      paste0(
        "
## Hello ",
        match$name,
        ",

The person you are giving a gift to is:

<p style='text-align:center;'>
🤫🫣🙈🙉🙊🫢🤐<br><br><b>",
        match$match,
        "</b><br><br>🤫🫣🙈🙉🙊🫢🤐
</p>
        
### 🤑 Please note the gift limit is $30!!

### 📅 Please fill out this [Doodle poll]() with your availability for the gift exchange.



Sincerely,

Alex 🌻(automatedly so I have not read the matches!!)


"
      )
    ),
    footer = md(
      "
sent via the [blastula](https://rstudio.github.io/blastula) R package
"
    )
  )
  # The email message can always be
  # previewed by calling the object
  if (interactive()) {
    email
  }
}


emails <- map(matches, make_email)
