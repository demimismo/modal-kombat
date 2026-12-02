# Modal Kombat! 🚲🚇🚗🚶

**Compare how European cities move, side by side.**

Modal Kombat is a simple, arcade-inspired web app that puts two cities head-to-head and compares their **modal split** (walking, cycling, public transport, and private motorized vehicles) using two pie charts next to each other.

Pick two cities, hit **FIGHT!**, and see who moves greener.

---

## The Story

Modal Kombat started back in **2010** as a small **Rails 2.3.5** side project. Back then, it used **Eurostat Urban Audit** CSV dumps (`urb_icity` and `urb_ikey`), **jQuery**, **Highcharts**, and a dark arcade aesthetic inspired by *Mortal Kombat* — complete with a glowing **FIGHT!** button.

In **2026**, the project was dusted off and modernized:

1. **Fresh data check:** Eurostat's `urb_ctran` dataset still exists, but most European countries stopped reporting commuting modal-split figures between 2011 and 2020. To show up-to-date numbers, the app now uses a curated dataset ([`db/data/cities_curated.yml`](db/data/cities_curated.yml)) built from official **2023–2024** city and national mobility surveys (`all_trips` scope).
2. **Modern Rails, 2010 soul:** Upgraded from Rails 2.3.5 to **Ruby 3.3.5 + Rails 7.2**, replacing jQuery/Highcharts with **Hotwire (Turbo + Stimulus)** and **Chart.js**, while keeping the original 2010 logo, dark `#393939` background, yellow links, and **FIGHT!** button.

---

## Current Cities (MVP Dataset)

The initial curated dataset covers **12 European cities** with recent `all_trips` surveys (2023–2024):

* **Austria:** Vienna (2024)
* **Belgium:** Brussels (2023)
* **Denmark:** Copenhagen (2024)
* **Finland:** Helsinki (2024)
* **France:** Paris (2023)
* **Germany:** Berlin (2023), Munich (2023)
* **Netherlands:** Amsterdam (2023)
* **Norway:** Oslo (2023)
* **Poland:** Warsaw (2024)
* **Sweden:** Stockholm (2024)
* **United Kingdom:** London (2024)

Each city card displays the survey year, geographic scope, official source link, and total sustainable share (walking + cycling + public transport).

---

## Running Locally

Requirements: **Ruby 3.3.5** and **SQLite3**.

```bash
bundle install
bin/rails db:migrate db:seed
bin/rails server
```

Then open `http://localhost:3000` (or jump straight into a match like `http://localhost:3000/vienna-versus-berlin`).

### Running Tests

```bash
bin/rails test
```

### Adding or Updating Cities

Edit [`db/data/cities_curated.yml`](db/data/cities_curated.yml) and run:

```bash
bin/rails db:seed
```
