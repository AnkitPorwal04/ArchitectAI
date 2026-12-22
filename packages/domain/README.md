# ArchitectAI domain contracts

Runtime validation and TypeScript types for engineering requirements, concerns, evidence, architecture decisions, invariants, verification specifications and engineering contracts. The package is provider-neutral and does not require the ArchitectAI web server, AI credentials or a database.

## Example

```ts
import { RequirementIntentSchema, WellKnownDimensions } from '@architectai/domain';

const requirement = RequirementIntentSchema.parse({
  id: 'req-1',
  rawIntent: 'Ensure a worker handles bounded workloads.',
});
console.log(requirement.explicitConstraints); // []
console.log(WellKnownDimensions.BOUNDED_RESOURCE); // bounded_resource
```

The contract schema validates structure; passing validation is not proof that an engineering claim is correct.

## Local package preview

This package is **private and not published to npm**. From the monorepo root with Node.js 22 and the pinned pnpm version:

```sh
pnpm install --frozen-lockfile
pnpm run typecheck
bash scripts/verify-domain-package.sh
```

The smoke check builds a temporary tarball, confirms the expected files, installs it into a disposable consumer directory, validates runtime behavior and typechecks an independent consumer. No registry publication is performed.

To try the tarball manually after building:

```sh
cd packages/domain
npm pack --ignore-scripts
```

Install the generated local tarball in a separate project with `npm install /path/to/package.tgz`. The name is provisional until registry namespace ownership is verified. The public API and version compatibility are early-stage; review changes before production use.

See the root repository's contribution guide and MIT license. Dependencies retain their licenses.
