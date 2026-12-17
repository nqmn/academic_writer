# Public Plugin Publication Checklist

This checklist is aligned with the OpenAI Plugin Directory submission process checked on 17 December 2026. Recheck the official documentation before every submission because requirements can change.

## Release strategy

Research Copilot v0.1.0 is prepared as a **skills-only Agent Plugins package**. It contains a portable root `plugin.json`, one skill under `skills/research-copilot/`, supporting references, listing metadata, icons, licence, privacy notice, and terms.

It intentionally has no MCP server, OAuth flow, external API connection, user account system, or plugin-operated data storage.

**Important architecture decision:** OpenAI's current submission documentation says an MCP server cannot be added to an existing skills-only plugin. If the product must launch with remote MCP capabilities, build and include the MCP server in the initial ZIP before creating the public listing. Otherwise, publish the skills-only edition first and treat a later MCP edition as a separate plugin submission.

## Repository readiness

- [ ] Merge the plugin packaging changes into `main`.
- [ ] Confirm the canonical repository URL is `https://github.com/nqmn/research-copilot`.
- [ ] Run `./scripts/build-public-plugin.ps1` and inspect `dist/research-copilot-plugin.zip`.
- [ ] Run `./scripts/build-public-plugin.ps1` first, then install and test the generated `dist/research-copilot-plugin` folder using `.agents/plugins/marketplace.json` in the ChatGPT desktop app.
- [ ] Review all skill-scan findings after uploading the ZIP.
- [ ] Complete the intellectual-property and third-party-source audit in `THIRD_PARTY_NOTICES.md`; resolve every uncertain passage before public submission.
- [ ] Confirm the privacy notice, terms, support link, logo, and listing description are publicly accessible.
- [ ] Confirm the publisher name in `plugins/research-copilot/plugin.json` matches the identity that will be verified in the OpenAI Platform Dashboard.

## OpenAI account and submission

- [ ] Verify the individual or business identity in OpenAI Platform Dashboard.
- [ ] Ensure the submitting account has `api.apps.write` permission; `api.apps.read` is needed to inspect submission status.
- [ ] Upload `dist/research-copilot-plugin.zip` through Plugins → Upload new or existing plugin.
- [ ] Resolve all blocking package, metadata, asset, and skill-scan findings.
- [ ] Check the display name, short and long descriptions, category, starter prompts, publisher identity, privacy policy, and terms.
- [ ] Confirm the package is submitted as skills-only; do not enter fake MCP endpoints or authentication details.
- [ ] Complete any additional skills-only directory eligibility checks presented by the dashboard.
- [ ] Submit for review and wait for the decision.
- [ ] After approval, explicitly select Publish. Approval alone does not publish the listing.

## Quality and policy review

- [ ] Run all five positive and three negative scenarios in `docs/PLUGIN_REVIEW_CASES.md`.
- [ ] Test on ChatGPT desktop and mobile where available.
- [ ] Ensure no citations, DOI records, database searches, statistical analyses, or peer-review outcomes are fabricated.
- [ ] Ensure the plugin does not imply OpenAI endorsement.
- [ ] Ensure all external sources and services are used in accordance with their terms.
- [ ] Ensure no user data is sent to a maintainer-operated service in this skills-only release.
- [ ] Keep release notes and the package version aligned.

## Official references

- [Submit and publish a plugin](https://developers.openai.com/plugins/deploy/submission)
- [Plugin guidelines](https://developers.openai.com/plugins/plugin-guidelines)
- [Package your plugin](https://developers.openai.com/plugins/build/plugins)
- [Remote MCP review requirements](https://developers.openai.com/plugins/deploy/app-review)

## Publication status

The repository package build and static validation are preparation steps only. They do not mean OpenAI has accepted, approved, or published the plugin. The final decision and publication action occur in the OpenAI submission portal.
