# Contributing

This is the tools, the hooks, and the conventions the tools don't enforce on their own.
See [README.md](README.md) for what the page is and how to run it.

## Dead code

[Knip](https://knip.dev) runs twice. `bun run knip` fails on an unused file,
export or dependency, in the pre-push hook and in CI. `bun run knip:production`
leaves the tests out, so it also lists code that only a test reaches. It runs
in CI only and never fails on a finding. Read a finding before you delete
anything: an export a test imports may still be used inside its own file.

The findings that were there when the check arrived are listed in
`.knip-suppressions.production.json`. Don't add to it. In `knip.jsonc`, a
trailing `!` marks what counts as production.

## Branching and review

Work lands through a pull request against `master`; nothing pushes there directly.
`lefthook`'s hooks run the same checks CI does before a commit or push is let through, so
a red pipeline after opening a PR should be rare rather than the first you hear of a
problem.

## Specs

`openspec/specs/` holds a spec per capability — what the site actually does,
kept current rather than describing a past plan. A change that alters
behaviour (not a pure refactor, tooling, or docs fix) starts as a proposal
under `openspec/changes/<name>/` with a delta spec, gets implemented, then
`openspec archive <name>` merges the delta into `openspec/specs/` and moves
the change under `openspec/changes/archive/`. Claude Code drives this
through the `/opsx:propose`, `/opsx:apply` and `/opsx:archive` commands
`openspec init` set up in `.claude/`; see
[Fission-AI/OpenSpec](https://github.com/Fission-AI/OpenSpec) for the CLI
itself.

## Commit format

Commits follow [Conventional Commits](https://www.conventionalcommits.org/), enforced by
`.commitlintrc.json` — the `commit-msg` hook and the `commits` job in CI both run
`commitlint` against it.

## Hooks

`lefthook` (`lefthook.yml`) runs three:

- **`commit-msg`** — lints the commit message.
- **`pre-commit`** — judges only what the commit contains: every job is handed the
  staged files, so a half-finished file elsewhere can't fail or be rewritten by a commit.
  It auto-fixes what it can (`lint:fix`, Biome, markdownlint, `sort-package-json`), stages the
  result again, and lints a staged `Dockerfile` from the index. `gitleaks` scans what is staged.
  It never builds the site or the image.
- **`pre-push`** — the full read-only set, over the whole tree: `lint`, `format:check`, `lint:md`,
  `lint:prose`, the grammar check, `hadolint`, and the smoke tests against a fresh build.
  `gitleaks` scans the commits no remote has yet. `scripts/hook-tool.sh` runs `gitleaks`,
  `hadolint` and `shellcheck` from the images under `docker/`, so a machine needs Docker
  and nothing else. CI runs the same `gitleaks` pin.

`bun install` wires these up automatically (`prepare` calls `lefthook install` outside
CI).

## Testing

Build the site first — see “Running it” in README — then:

```shell
bun run test
```

The tests are [bats](https://bats-core.readthedocs.io/), and they exercise the built
container over HTTP — they build the image, start it, and check what a visitor actually
receives. They deliberately do not look at `_site/` directly. This site has changed
generator and web server before, and the point of testing the served artifact is that
those swaps cannot quietly break an asset path without a test going red.

`pre-push` runs them, so you generally do not have to remember.

There is a Lighthouse gate too:

```shell
bun run test:lighthouse
```

It audits the built HTML rather than the running container, because Lighthouse's
categories are about the document — labels, deprecated APIs — and the header-level things
it would otherwise grade are covered properly by the smoke tests against real Caddy. Best
practices and performance are hard gates at 0.9, and both currently sit at 0.99 or above.
Performance was a warning at 0.76 until the images came down — see the note on page
weight below. Accessibility is turned off here; `test:e2e` below is the real gate for it. SEO
isn't run at all, because this is an internal service and meant to stay out of search results.

You need Chromium locally (`CHROME_PATH` if it is somewhere unusual). The `--no-sandbox`
flag in `lighthouserc.json` is there because Chrome's sandbox needs privileges no CI
container should have.

There is an accessibility gate too:

```shell
bun run test:e2e
```

[Playwright](https://playwright.dev/) journey tests, one per page, with an
[axe-core](https://github.com/dequelabs/axe-core) scan against WCAG 2.1 AA folded into
each — not a separate a11y-only suite. A scan that only reports is a scan nobody acts on,
so a violation fails the test outright, same as a wrong title or a missing timer would.

`scripts/e2e.sh` starts and stops the preview server around the suite rather than letting
Playwright's own `webServer` option do it — `astro preview` daemonizes itself as of
Astro 7 instead of blocking in the foreground, which is what that option expects of the
command it runs.

You need Chromium here too — `bunx playwright install --with-deps chromium` once after
cloning. `--with-deps` needs `apt-get`; drop it and install the OS packages Playwright
lists yourself on anything that is not Debian or Ubuntu, this machine included, since
Playwright's own browsers are glibc-linked and will not launch otherwise.

CI does not install anything: the `e2e` job runs in
[`ghcr.io/alrayyes/ci-playwright`](https://github.com/alrayyes/ci-playwright), which has the
browsers, git, and the bun runtime baked in. Its tag has to equal the `@playwright/test` version in
`bun.lock`, exactly. When you bump Playwright, bump the tag and digest in `.github/workflows/ci.yml`
to match; `test/playwright-image.bats` (run by `bun run test` and in CI) fails until you do.

There is a coverage report too:

```shell
bun run test:coverage
```

`scripts/coverage.sh` runs `test/release.bats` under [kcov](https://github.com/SimonKagstrom/kcov)
and writes `coverage/cobertura.xml` for Codecov. It is the closest thing this repo has to
source code now that release-please replaced the old
`scripts/forgejo-release.js` publish step — real bash, with a loop and a case statement,
not config or markup. `smoke.bats` stays out of it: it needs a docker socket to build and
run the served container, and the `kcov` image carries no docker binary to reach one from
inside itself.

`bats-core` turns a test file into a numbered copy under `TMPDIR` before running it,
which is the file `kcov` actually traces — the script pins `TMPDIR` under the workspace
and rewrites the numbered name back to `test/release.bats` afterwards, or Codecov reports
coverage against a temp file nobody can look up.

## Things that will catch you out

**`robots.txt` is `Disallow: /`.** That is deliberate. Do not “fix” it.

**The images carry a budget, and the smoke tests hold them to it.** A build used to be 6.9
MB, and 6.8 MB of that was three files: a `favicon.svg` that was really a 3.2 MB JPEG, the
same photograph again as `icon.jpg` with nothing pointing at it, and the background
photograph at its full `2400x3000`. It is 664 KB now, and the test named `no image the
page pulls in blows its budget` goes red if a replacement arrives at the old size. Raise a
number there for a deliberate change to the design, never to quieten a red run.

**The icon is a mark now, not the clock photograph.** The old favicon was that photograph
scaled down, which read as a brown blob in a 16-pixel tab icon.
`public/favicon.svg` is a genuine vector (two hands, a filled disc), and every other icon
in `public/` is generated from it. The 3760-pixel photograph is still in git history
rather than the tree, because nothing built needs it.
`git log --diff-filter=D -- public/images/icon.jpg` finds the commit that removed it.

**The background is served twice.** `public/images/bg.webp` is what a current browser
gets and `bg.jpg` is the fallback. `HeroBanner.astro` picks between them with `@supports`
rather than the usual two declarations of the same property, and that is deliberate: the
minifier deletes the first of a repeated declaration, fallback and all, which leaves the
built CSS carrying `image-set()` alone and older Safari with no background at all. Read
the built CSS, not the source, if you change this.

**There are two analytics trackers**, Matomo and Umami, both configured through
`PUBLIC_`-prefixed env vars (`Layout.astro`) rather than hardcoded — see
[`.env.example`](.env.example). Leave them unset locally and the site builds with
neither tracker present; production supplies the real values as GitHub Actions
repository variables, read only by the `image` job. The Matomo `<noscript>` pixel is
built from the Umami host and the Matomo site ID together, which looks like a
copy-paste slip that nobody has confirmed either way — that coupling is preserved
deliberately rather than picked one way or the other as part of moving these into env
vars.

**Tailwind v4 does not read `tailwind.config.js`.** Configuration lives in CSS via
`@theme` in `src/styles/global.css`. A JS config file will sit there looking authoritative
and do nothing — that is exactly how `font-home` came to generate no CSS at all for
however long, with the page quietly rendering in the browser default font. There is a
smoke test for it now.

**Biome cannot see inside a `.astro` template.** It parses the frontmatter and stops, so
it reports imports used only in the markup as unused. Those two rules are turned off for
`.astro` files in `biome.json`, and `astro check` — which does understand the template —
runs alongside it in `bun run lint`. If you are wondering why a lint error looks plainly
wrong, that is why.

**Biome does the formatting.** It formats the code, the JSON, the Markdown and the YAML
from one `biome.json`. `sort-package-json` also orders `package.json`. `bun run format`
writes and `bun run format:check` reads.

It runs _before_ markdownlint, in both the hook and CI. Biome decides the layout and
markdownlint judges what Biome produced; the other order has markdownlint fixing
something Biome is about to overwrite. That is also why `.markdownlint-cli2.yaml`
extends `markdownlint/style/prettier`, which turns off the rules that would argue with a
formatter. `line-length` is switched back on over the top.

**The grammar check runs at push and in CI.** `scripts/lint-grammar.sh` runs the
`ltex-cli-plus` image that `docker/ltex/Dockerfile` pins, which ships its own JDK, so the
first run pulls it and later runs start in seconds. The `grammar` job in `ci.yml` runs the
same script. Point your editor at `ltex-ls-plus` and you get the same engine over LSP,
underlining as you type.

It is a hard gate, because a grammar or spelling mistake has a right answer. Two things
about that job will catch you out if you touch it. It exits **3** when it finds
something, not 1, so anything testing for a specific code passes a failing document. And
the image is Debian rather than the alpine everything else uses, because the bundled JDK
is glibc-linked and will not start on musl.

`.ltex.json` holds the argued-with rules. `PASSIVE_VOICE` is off because passive voice is
style rather than mechanics. `OXFORD_SPELLING_Z_NOT_S` is off because this prose is
British and spells it `unoptimised`. `UPPERCASE_SENTENCE_START` is off because a sentence
continuing out of a fenced code block reads as lowercase to a tool that cannot see the
block. `PREPOSITION_VERB` is off because “after a deploy” is a noun here and LanguageTool
would rather it were a deployment. Everything else stays on. Product names go in the
dictionary, not into a disabled rule.

**Vale mostly warns, and that is the point.** `bun run lint:prose` prints style advice —
weasel words, Oxford commas, the clichés proselint knows — and passes anyway. Only the
two rules with a right answer stop you: `Vale.Spelling`, and `Vale.Terms`, which holds the
prose to the casing in the vocabulary so `gitlab` and `biome` get flagged where
`GitLab` and `Biome` are the accepted forms. Style advice that blocks a merge teaches
people `--no-verify`, which costs more than it catches.

Jargon and product names go in `styles/config/vocabularies/House/accept.txt`, one regex
per line, never a `<!-- vale off -->` comment scattered through the prose. Two Google
rules are off in `.vale.ini`: `EmDash`, because Google closes dashes up and this prose
spaces them, and `Will`, because half of the Releasing section in README is about things
that have not happened yet and there is no way to write that without the future tense.

Vale and LTeX split the work and do not overlap. Vale matches patterns you hand it and
will never reach LanguageTool's grammar database; LTeX is how you get at that from a
command line. They run as separate jobs, so the job name says which tier failed.
