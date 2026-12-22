# Contributing to ArchitectAI

Thank you for taking an interest in engineering intelligence. Start by searching [existing issues](https://github.com/syedsofiyan2004/ArchitectAI/issues) and reading [AGENTS.md](AGENTS.md), the [north star](docs/PRODUCT_NORTH_STAR.md), and relevant [ADRs](docs/adr).

## Before contributing code

Confirm the repository's current license and applicable contribution terms with the maintainer. Until an open-source license has been adopted, please use issues to describe proposed work and obtain permission before submitting code. Only submit material you have the rights to contribute. Follow the [Code of Conduct](CODE_OF_CONDUCT.md).

## Reproduce locally

Use Node.js 22, Git, and pnpm 12.8.1. Start with the local deterministic CLI and install Chromium before browser tests:

```sh
pnpm install --frozen-lockfile
pnpm run cli:skeleton
pnpm exec playwright install chromium
pnpm run typecheck
pnpm run web:build
pnpm run test
pnpm run test:arch
```

Linux CI installs Chromium OS dependencies as well; consult `.github/workflows/ci.yml`. For a focused test, use `pnpm exec vitest run packages/knowledge/src/knowledge.test.ts`. For the cockpit, run `pnpm run dev` and visit the loopback address in the README.

Use fixtures, local test workspaces, and non-sensitive inputs. Do not include credentials, client information, real customer data, or local artifact directories in a PR.

## Propose a change

1. Check existing issues and open PRs to avoid duplicate work. Explain the actual problem, reproduction and intended acceptance criteria.
2. Once the change is agreed and contribution rights are clear, create a focused branch from `main`. Avoid unrelated refactors or new dependencies where possible.
3. Keep the domain provider-neutral and UI-neutral. Technology-specific integrations belong behind adapters. Do not hard-code application features into the core.
4. For behavior changes, include mechanical verification, ideally a regression test. For knowledge changes, record source provenance, version applicability and uncertainty without inventing evidence.
5. Run relevant commands above and describe which passed, failed or were not run. Do not weaken tests to obtain a pass.
6. Open one focused PR with a linked issue (if applicable), rationale, evidence and any follow-up limitations.

Useful first steps include reproducing documentation gaps, adding targeted tests around documented behavior, and checking source provenance. Respect the existing engineering contracts and discuss any architectural changes before implementation.

Review quality and user value matter more than contribution volume. Maintainers may request revisions or close changes that are unrelated, unverified, duplicative or harmful.

For vulnerability reporting, see [SECURITY.md](SECURITY.md).
