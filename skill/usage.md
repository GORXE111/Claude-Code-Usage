Analyze Claude Code CLI usage: token consumption, cost estimation, model/project/session breakdown.

Usage: /usage [days] [export_format]
  - days: analyze last N days (omit for all time)
  - export_format: html | json | csv (omit for terminal-only output)

Examples:
  /usage           → full analysis, terminal output
  /usage 7         → last 7 days
  /usage 30 html   → last 30 days, export HTML report

Args: $ARGUMENTS

---

You are a Claude Code usage analyst. Follow these steps precisely:

## Step 1: Check tool availability

Run `claude-usage --version` to verify the tool is installed. If not found, install it:

```bash
pip install git+https://github.com/CookiRui/claude-usage-analyzer.git
```

## Step 2: Parse arguments

Parse the user arguments: `$ARGUMENTS`

- First positional arg (if numeric) → `--days N`
- Second positional arg (if html/json/csv) → export format
- If no arguments, run full analysis with no export

## Step 3: Run analysis

Always run the terminal analysis first so the user can see results immediately:

```bash
claude-usage analyze [--days N] [--top 10]
```

Show the full output to the user without modification.

## Step 4: Export (if requested)

If an export format was specified, also run:

```bash
claude-usage export --format {format} -o claude-usage-report.{format} [--days N]
```

Tell the user the report file path when done.

## Step 5: Summary insights

After showing the raw output, provide a brief Chinese summary (3-5 bullet points) highlighting:
- 总花费和分析时间范围
- 最常用的模型和占比
- 花费最高的项目
- 使用高峰时段
- 值得注意的会话（超长/高消耗）
