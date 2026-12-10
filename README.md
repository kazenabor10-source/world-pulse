# World Pulse

A small command line tool that gives you one short daily read on what is happening in the
world and what people are talking about. Each run it gathers, for three regions (Global, the
United States and the United Kingdom):

- the top headlines,
- what people are searching for right now,
- and the most talked about posts of the last 24 hours,

then has an AI model weigh it all up and write a tight, plain spoken digest. It prints the
digest on screen and can read it aloud. It reports what the sources say. It does not predict,
and it never invents a story that was not in the data.

All the data sources are free and need no key. The only key you add is a free Gemini key for
the write up, and even without one you still get a plain ranked rundown.

## Setup

```
cd world-pulse
py -3 -m pip install -r requirements.txt
py -m pulse init                 # creates config.toml
notepad config.toml              # paste your free Gemini key under [keys]
```

Get a free Gemini key at https://aistudio.google.com/apikey and paste it into `gemini_api_key`.

## Run it

```
py -m pulse brief                # build and show (and speak) one digest now
py -m pulse brief --no-voice     # print only, no speech
py -m pulse check                # test each source and show which work
py -m pulse start                # run continuously, deliver on the schedule in config.toml
```

## How it is built

The code is laid out as four clear stages, each its own package, so a source or a step can be
swapped without touching the rest:

```
pulse/
  read/    gather headlines, trends and discussion for each region (each source isolated)
  think/   an AI model writes the digest; a plain ranked fallback if it cannot be reached
  speak/   print on screen and read aloud
  pulse/   the seam where later features (email, a saved archive) would attach
```

Design notes:

- **Graceful degradation.** Every source runs on its own. If one is down, the digest still
  goes out with what it has and names what it could not reach.
- **Model fallback.** The write up tries your chosen Gemini model, then a backup model if that
  one is overloaded, then Claude if a key is set, then a plain no-AI rundown. The digest always
  comes out.
- **Honest by design.** The model is told to keep a headline's own hedging words (projected,
  alleged, likely) and never harden a forecast or an allegation into a fact.
- **No secrets in the repo.** Keys live only in `config.toml`, which git ignores.

## Sources

| Signal | Source | Key |
|---|---|---|
| Headlines | NewsAPI if a key is set, else Google News RSS (World, US and UK editions) | optional |
| Trending searches | Google Trends daily trending searches (US and UK) | none |
| Discussion | Reddit public JSON: r/worldnews, r/news, r/unitedkingdom | optional |
| Write up | Google Gemini (free tier), Claude optional | free |

## Licence

Released under the MIT License. See the LICENSE file for details.
