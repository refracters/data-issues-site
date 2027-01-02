# Refract Data issues

Public, read-only list of the reports posted in the `#data-issues` forum of the
Refract Discord. It is a copy of [bugs-site](https://github.com/refracters/bugs-site):
same page, same data contract, same file names (`bugs.json`, `assets/bugs/`).
Keep both sites in step when one of them changes.

## What differs from bugs-site

- The texts say "data issues".
- One more closed status, `source`, for the 🌐 Source tag: the error has to be
  corrected on the source first.
- Open cards show the days since the report instead of the score: few people react
  in this forum. The sort is Priority instead of Popularity (see below), and the
  rank has no medal. The Closed tab is the same as on bugs-site.
- No In Progress, Waiting on user or Actionable filter: the forum does not have
  these tags. To bring one back, add its line to `ACTIVITY_OPTIONS` in `app.mjs`;
  the logic, the validator and the badges still support them.

## Data contract

`bugs.schema.json` describes `bugs.json`, version 6. `bugs.fixture.json` holds
invented records for the tests. The score comes from the exporter; the page never
recomputes it and shows it in the Closed tab only.

The validator rejects an entry with an email, a token, an unknown field,
inconsistent dates or an image hosted elsewhere. More than 5% or more than 20
rejected entries block the whole publication.

The exporter replaces only `bugs.json` and the files below `assets/bugs/`. It
refuses to run if another file is added or removed here, except `CNAME`.

## Priority

The page computes the order of the open reports from `tags` and `posted_at`
(`priorityGroup` in `bugs-logic.mjs`):

1. What depends on us: ⏳ Waiting on us or 🔧 Our data, even with a source tag, and
   the reports without any tag of either group.
2. What depends on the source: TMDB, TVDB, IGDB, Steam or Sources mismatch.

The oldest comes first in each group. The rank (`#1`) follows this order whatever
the sort or the filters.

## Discord links

An open card links to its thread twice, from the public ID: `https://discord.com/…` and, on computers,
`discord://-/…` ("Open in app") for the Discord desktop app. The second one is hidden on phones and
tablets, where the first already opens the app. Discord does not document the `discord://` format.

## Check locally

Run `npm test` and `npm run validate`, then serve this folder over HTTP. There is
no build step: GitHub Pages serves `main` as it is.
