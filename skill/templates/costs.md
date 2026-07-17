---
name: costs
description: Everything paid for across projects - recurring subscriptions, domains, metered API keys, spend caps, one-time purchases
metadata:
  type: reference
---

# Costs

- Known recurring total: {{SUM}}/mo (sums KNOWN amounts only; UNKNOWN rows excluded)
- Domains held: {{N}}
- Active spend caps: {{LIST}}

## Standing rules

- Every new subscription, domain, purchase, or metered API key gets logged here at ingest time, in the same edit that records it anywhere else.
- Amounts are always dated. UNKNOWN is an acceptable amount; a missing row is not.

## Recurring

| Item | Amount | Cadence | Project | As of | Source |
|---|---|---|---|---|---|
| Example host plan | UNKNOWN | monthly | [[example-project]] | YYYY-MM-DD | page |

## Domains

| Domain | Registrar | Renewal | Project | As of |
|---|---|---|---|---|

## API keys and metered usage

| Key/service | Lives at | Powers | Cap/ledger | As of |
|---|---|---|---|---|

## Spend caps (standing rules)

<!-- Quote each cap exactly, with its date and source page. These are sacred; see wiki-conventions. -->

## One-time and historical

## Needs owner

<!-- Checklist of UNKNOWN amounts to fill in: registrar bills, plan tiers, developer program renewals. -->
