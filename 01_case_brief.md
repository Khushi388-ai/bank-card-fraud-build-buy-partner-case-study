# 01. Case Brief

## How a card payment is approved
Customer taps card -> shop's machine -> card network (Visa, Mastercard, RuPay) -> Bank X (the issuer) -> approve or decline. The bank decides in about 2 seconds, so fraud checks must fit inside that time.

## Two mistakes a fraud system can make
- **False negative (missed fraud):** a fraud payment is approved. The customer loses money and the bank usually refunds it.
- **False positive (wrong block):** a genuine payment is declined. The customer is angry and may stop using the card.

A better system must reduce both.

## Key terms
- **Chargeback:** a customer disputes a payment and the money is pulled back.
- **Rules engine:** fixed rules, for example "decline if 5 payments happen in 1 minute in two countries".
- **ML model:** learns patterns from past data and gives each payment a risk score.
- **Compliance:** following the regulator's rules (RBI in India) and being able to prove it.

## The decision
| Option | Meaning |
|---|---|
| Build | Bank X's own team makes it from scratch |
| Buy | Bank X licenses ready software from a vendor |
| Partner | A fintech or card network runs fraud scoring as a service |
