<div align="center">
<a href="https://qezta.com"><img src="https://raw.githubusercontent.com/Qezta/.github/main/profile/assets/qezta-banner.webp" alt="Qezta, beside an animated close-up of its torus logo" width="100%" /></a>
<h1>Qezta<sup>™</sup></h1>
<p>Software, infrastructure and developer tools.</p>
<p><a href="https://qezta.com">Website</a> · <a href="https://www.linkedin.com/company/qezta/">LinkedIn</a> · <a href="mailto:hello@qezta.com">Contact</a></p>
</div>

## Open source

| Project | What it does | Stack |
| --- | --- | --- |
| [**company-framework**](https://github.com/Qezta/company-framework) | Turns a typed company specification into files such as `CODEOWNERS` and `AGENTS.md`. Qezta dogfoods it for its own company specification and operations. | Nix · OPA · Python |

## Internal systems

Most of Qezta's products and operational repositories are private. Here is what powers our stack:

| System | Scope | Public endpoint |
| --- | --- | --- |
| **site** | Company website and public overview of Qezta. | [qezta.com](https://qezta.com) |
| **blog** | Technical writing, announcements and engineering notes. | [qezta.com/blog](https://www.qezta.com/blog) |
| **ssh** | Interactive terminal interface over SSH built with Go and Bubble Tea. | `ssh hi@qezta.com` |
| **divit** | Founder's personal site and portfolio. | [divit.qezta.com](https://divit.qezta.com) |
| **ui** | Shared component library and design system for Qezta web properties. | — |
| **infra** | Infrastructure as code for GitHub repositories, teams, rulesets, DNS and deployments. | — |
| **secrets** | Encrypted secrets management for infrastructure and CI/CD pipelines. | — |

## How we build

We use Nix across our repositories to keep development environments and CI reproducible. In our public repositories, run `nix develop` to load project tools. Our [website](https://qezta.com) is built on our shared UI library, and you can explore Qezta from your terminal over SSH:

```sh
ssh hi@qezta.com
```

## Get in touch

For general enquiries, email [hello@qezta.com](mailto:hello@qezta.com). For bugs or feature requests in our open-source tooling, open an issue in [company-framework](https://github.com/Qezta/company-framework/issues).

- Security reports: [security@qezta.com](mailto:security@qezta.com)
- Privacy requests: [privacy@qezta.com](mailto:privacy@qezta.com)
- Legal notices: [legal@qezta.com](mailto:legal@qezta.com)

<img alt="Qezta GitHub metrics" src="https://raw.githubusercontent.com/Qezta/.github/metrics/github-metrics.svg" />

The Qezta torus logo, including its animated version, is a trademark of Qezta (OPC) Pvt. Ltd.

© 2025 Qezta (OPC) Pvt. Ltd. All rights reserved.
