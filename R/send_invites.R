library(blastula)
library(purrr)


# Create email
make_email <- function(match) {
  list(
    "body" = md(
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

### 📅 Please fill out this [Doodle poll](https://doodle.com/group-poll/participate/dwgB18Jd) with your availability for the gift exchange.



Sincerely,

Alex 🌻(automatedly so I have not read the matches!!)


"
      )
    ),
    "email" = match$email
  )
}


emails <- map(matches, make_email)

send_email <- function(email) {
  compose_email(body = email$body) |>
    smtp_send(
      from = "alexmcsw@gmail.com",
      to = email$email,
      subject = "🤐🎄 Secret Santa",
      credentials = creds_key(id = "gmail")
    )
}

for (email in emails) {
  print(email$email)
}

map(emails, send_email)
