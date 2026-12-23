# Third-Party Notices

This repository includes third-party content distributed under open-source licenses.

## Apache License 2.0 content

The following built-in knowledge items include content **derived from** Anthropic open-source repositories licensed under **Apache-2.0**. These files were **modified** (condensed and reformatted) for inclusion as Gestura built-in knowledge.

### Source repository: anthropics/knowledge-work-plugins
- License: Apache-2.0
- Repository: https://github.com/anthropics/knowledge-work-plugins/

Vendored/derived files (Gestura paths):
- `crates/gestura-core/src/knowledge/builtin/anthropics/sales_call_summary.md`
  - Source: `sales/commands/call-summary.md`
  - URL: https://raw.githubusercontent.com/anthropics/knowledge-work-plugins/main/sales/commands/call-summary.md
- `crates/gestura-core/src/knowledge/builtin/anthropics/sales_forecast.md`
  - Source: `sales/commands/forecast.md`
  - URL: https://raw.githubusercontent.com/anthropics/knowledge-work-plugins/main/sales/commands/forecast.md
- `crates/gestura-core/src/knowledge/builtin/anthropics/sales_pipeline_review.md`
  - Source: `sales/commands/pipeline-review.md`
  - URL: https://raw.githubusercontent.com/anthropics/knowledge-work-plugins/main/sales/commands/pipeline-review.md
- `crates/gestura-core/src/knowledge/builtin/anthropics/sales_account_research.md`
  - Source: `sales/skills/account-research/SKILL.md`
  - URL: https://raw.githubusercontent.com/anthropics/knowledge-work-plugins/main/sales/skills/account-research/SKILL.md
- `crates/gestura-core/src/knowledge/builtin/anthropics/sales_call_prep.md`
  - Source: `sales/skills/call-prep/SKILL.md`
  - URL: https://raw.githubusercontent.com/anthropics/knowledge-work-plugins/main/sales/skills/call-prep/SKILL.md
- `crates/gestura-core/src/knowledge/builtin/anthropics/sales_competitive_intelligence.md`
  - Source: `sales/skills/competitive-intelligence/SKILL.md`
  - URL: https://raw.githubusercontent.com/anthropics/knowledge-work-plugins/main/sales/skills/competitive-intelligence/SKILL.md
- `crates/gestura-core/src/knowledge/builtin/anthropics/sales_create_an_asset.md`
  - Source: `sales/skills/create-an-asset/SKILL.md`
  - URL: https://raw.githubusercontent.com/anthropics/knowledge-work-plugins/main/sales/skills/create-an-asset/SKILL.md
- `crates/gestura-core/src/knowledge/builtin/anthropics/sales_daily_briefing.md`
  - Source: `sales/skills/daily-briefing/SKILL.md`
  - URL: https://raw.githubusercontent.com/anthropics/knowledge-work-plugins/main/sales/skills/daily-briefing/SKILL.md
- `crates/gestura-core/src/knowledge/builtin/anthropics/sales_draft_outreach.md`
  - Source: `sales/skills/draft-outreach/SKILL.md`
  - URL: https://raw.githubusercontent.com/anthropics/knowledge-work-plugins/main/sales/skills/draft-outreach/SKILL.md

### Source repository: anthropics/skills
- License: Apache-2.0 (folder-level `LICENSE.txt` for each imported skill)
- Repository: https://github.com/anthropics/skills/

Vendored/derived files (Gestura paths):
- `crates/gestura-core/src/knowledge/builtin/anthropics/skill_mcp_builder.md`
  - Source: `skills/mcp-builder/SKILL.md`
  - URL: https://raw.githubusercontent.com/anthropics/skills/main/skills/mcp-builder/SKILL.md
- `crates/gestura-core/src/knowledge/builtin/anthropics/skill_frontend_design.md`
  - Source: `skills/frontend-design/SKILL.md`
  - URL: https://raw.githubusercontent.com/anthropics/skills/main/skills/frontend-design/SKILL.md

## License texts

The Apache License 2.0 text is included at:
- `third_party/licenses/Apache-2.0.txt`

## Not imported

- `anthropics/claude-plugins-official` was intentionally **not** vendored because the license was unclear at time of import.

## FFmpeg (GNU LGPL 2.1 or later)

The installers include FFmpeg 6.1.1, unmodified, as the separate program `gestura-ffmpeg`. The repository doesn't contain FFmpeg itself.

- Notice and license text: [`crates/gestura-gui/licenses/ffmpeg`](../crates/gestura-gui/licenses/ffmpeg), installed with the app
- Build: [`scripts/build-ffmpeg.sh`](../scripts/build-ffmpeg.sh)
- Source: https://ffmpeg.org/releases/ffmpeg-6.1.1.tar.xz, also attached to each release
