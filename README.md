# FindMyFuture plugin

This plugin connects Claude Code and Codex to your FindMyFuture account. It adds four tools:

| Tool | What the tool does |
|---|---|
| `search_jobs` | Searches curated jobs and ranks them against your CV. It can also list the paid internships that match you. |
| `get_match` | Scores one job against your CV and lists the skills that your CV lacks. |
| `tailor_resume` | Rewrites your CV for one job. It does not invent experience. |
| `apply_to_internship` | Tells a company in the FindMyFuture internship marketplace that you are interested. |

The plugin also has one skill, `find-jobs`. The skill tells the AI app how to use the tools in order: search, match, then tailor.

The plugin does not submit applications on other websites.

## Before you start

1. Create an account at <https://findmyfuture.ai>.
2. Add your CV to your profile.

## Claude Code

Add the marketplace:

```bash
claude plugin marketplace add vikasvardhanv/findmyfuture-plugin
```

Install the plugin:

```bash
claude plugin install findmyfuture@findmyfuture
```

Start Claude Code. Type `/mcp`, select `findmyfuture`, then sign in.

## Codex

Add the marketplace:

```bash
codex plugin marketplace add vikasvardhanv/findmyfuture-plugin
```

Install the plugin:

```bash
codex plugin add findmyfuture@findmyfuture
```

Sign in when Codex asks.

## Without a plugin

Claude Code:

```bash
claude mcp add --transport http findmyfuture https://api.findmyfuture.ai/api/mcp
```

Codex:

```bash
codex mcp add findmyfuture --url https://api.findmyfuture.ai/api/mcp
```

In the Claude app, open **Customize**, then **Connectors**, then **Add custom connector**, and use the URL `https://api.findmyfuture.ai/api/mcp`.

## Sign-in

The plugin uses OAuth. Your AI app opens a FindMyFuture page. You sign in and select **Allow**. Your AI app renews access automatically. If you do not use the plugin for 30 days, connect again.

## Support

Write to <support@findmyfuture.ai>. Privacy policy: <https://findmyfuture.ai/privacy>. Terms: <https://findmyfuture.ai/terms>.
