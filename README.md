# Joshua

**This is the short version. [See the full site, with demos](https://joshua-hvmn.github.io).**

I build command-line tools for Linux, and the release pipelines that ship them. Self-taught. Mostly Bash and POSIX sh so far, but some experience with web-dev languages, tinkering in Lua and Rust, and now learning Go.

<a href="https://joshua-hvmn.github.io">
<picture>
<source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/joshua-hvmn/joshua-hvmn.github.io/output/graph-dark.svg">
<img src="https://raw.githubusercontent.com/joshua-hvmn/joshua-hvmn.github.io/output/graph-light.svg" width="600" alt="My projects as a git graph: each one branches off main at its first commit, with how many days a week I committed to it and its releases, from SIA in December 2025 to gh-release-key in November 2026. On main: a Responsive Web Design cert in December 2024 and a Neovim patch merged in December 2026.">
</picture>
</a>

<a href="https://joshua-hvmn.github.io/#learning">
<picture>
<source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/joshua-hvmn/joshua-hvmn.github.io/output/stats-dark.svg">
<img src="https://raw.githubusercontent.com/joshua-hvmn/joshua-hvmn.github.io/output/stats-light.svg" width="600" alt="My code by language, with each bar split by project. Most of it is Shell.">
</picture>
</a>

Counted from my git history every week by [a shell script](https://github.com/joshua-hvmn/joshua-hvmn.github.io/blob/main/graph/draw.sh). No API, no stats service. Click either for the interactive version.

## Projects

- **[git-workflow](https://github.com/joshua-hvmn/git-workflow)**: git subcommands for git flow, GitHub flow, GitLab flow, or a flow you define. It tags release candidates from the release branch, so your CI builds a version before it reaches `main`. Bash 3.2+, tested on Linux and macOS. I [cut its CI runs](https://github.com/joshua-hvmn/git-workflow/pull/11) from over 6 minutes to about 2 minutes without dropping a test, by sharing fixtures and running tests in parallel.
- **[wg-vpn](https://github.com/joshua-hvmn/wg-vpn)**: a WireGuard client manager with a UFW kill-switch and connection flushing. Its integration tests run against a real firewall, and every "this is blocked" check first proves the same traffic gets through with the kill-switch down.
- **[gh-release-key](https://github.com/joshua-hvmn/gh-release-key)**: a GitHub CLI extension that gives each repository its own GPG signing subkey, kept only in a GitHub environment that awaits your approval. If one leaks, you revoke that subkey and nothing else. Each subkey also [names the one repository it signs for](https://github.com/joshua-hvmn/gh-release-key/blob/main/docs/notation.md), so anyone verifying a release can reject one signed with another project's leaked key.
- **[SIA](https://github.com/joshua-hvmn/SIA)**: private AI chat and web search on your own machine. One POSIX sh tool sets up and manages Ollama, Open WebUI, SearXNG, Valkey, and Caddy through Docker Compose, on CPU, NVIDIA or AMD. Use commands or menus to manage services, models and settings, and to rotate the secret key. In the next release: hardware detection, automated tuning, and service profiles.
- **[bt-reaper](https://github.com/joshua-hvmn/bt-reaper)**: configurable service that turns Bluetooth off once nothing has been connected for a while. A POSIX sh script running as a systemd user service.
- **[peeksheet.nvim](https://github.com/joshua-hvmn/peeksheet.nvim)**: your own editable cheatsheet with keymap detection, opens in a floating window.

## Contributions

- **Neovim**: ported Vim's fix for a code-injection bug in the cucumber filetype plugin (CVE-2026-160589). [Merged](https://github.com/neovim/neovim/pull/43563) and [backported to 0.13](https://github.com/neovim/neovim/pull/43570).

## Learning

- **Go**: starting a rewrite of wg-vpn. After that: health checks, automated restarts, and maybe VPN obfuscation.
- **Rust**: worked through Brown University's [interactive Rust book](https://rust-book.cs.brown.edu/), up to chapter 4, ownership.
- **TypeScript and JavaScript**: partway through the Next.js course, with React, Suspense, and a Postgres database ([code](https://github.com/joshua-hvmn/next.js-dashboard-tutorial), [demo](https://next-js-dashboard-livid-six.vercel.app/dashboard)). Before that, two of the five projects for freeCodeCamp's JavaScript certification ([palindrome checker](https://joshua-hvmn.github.io/fcc-certs-and-code/freeCodeCamp/legacy-js-algos-data-structures/01-palindrome-checker/), [roman numeral converter](https://joshua-hvmn.github.io/fcc-certs-and-code/freeCodeCamp/legacy-js-algos-data-structures/02-roman-numeral-converter/)), and a small [route planner](https://github.com/joshua-hvmn/fcc-certs-and-code/blob/main/personal-projects/ios-scriptable-routing-algorithm/script.js) for iOS Scriptable.
- **HTML and CSS**: freeCodeCamp's [Legacy Responsive Web Design V8 certification](https://www.freecodecamp.org/certification/joshuahaveman/responsive-web-design), December 2024 - reigniting my interest in SWE.

## Verifying my releases

Releases of git-workflow, wg-vpn, gh-release-key, and bt-reaper are signed, and GitHub attests their build provenance. Each repository signs with its own subkey of one primary key:

```
4474 376D A30B 98D6 FC34  D217 348C C5A7 E89C C1CD
```
