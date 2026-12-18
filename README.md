# Security review for AI-built web apps

<p><img src="assets/capa-auditoria-en.png" alt="Security review for AI-built apps: 12 findings before, 0 after" width="100%"></p>

A fixed-scope security review of the code and database rules of apps built with **Lovable, Bolt, v0, Cursor or Claude Code on Supabase**, done before real users and payments arrive. You get a plain-language report, ranked by severity, with a fix for every finding.

This repository is a **controlled case study**: a fictional demo app, written in the style of a Lovable/Supabase project with flaws planted on purpose, reviewed and then fixed. **It is not client work.**

## Result: 12 findings → 0

| | Before | After the fix |
|---|---:|---:|
| **Findings** | **12** | **0** |
| Critical | 4 | 0 |
| High | 3 | 0 |
| Medium | 4 | 0 |
| Low | 1 | 0 |

Both numbers come from the same automated triage plus manual review, run on the two versions of the demo app in [`demo/`](demo/).

<p><img src="assets/antes-depois-en.png" alt="Before and after: three of the 12 findings with the real code" width="100%"></p>

### The 12 findings

| # | Finding | Severity | What it allowed |
|---|---|---|---|
| 1 | `.env` file with an AI key committed to the project | Critical | Anyone who gets the project sees the key |
| 2 | Supabase secret key in the browser code | Critical | Any visitor bypasses the database rules |
| 3 | `profiles` table without row level security | Critical | Names and phone numbers readable through the public API |
| 4 | Messages policy with `using (true)` for all commands | Critical | Any signed-in user edits or deletes other people's messages |
| 5 | Admin decided by `localStorage` | High | A user becomes admin by editing the browser |
| 6 | Payment webhook without signature check | High | A fake notice can mark an order as paid |
| 7 | `SECURITY DEFINER` function executable by `PUBLIC` (Postgres default) | High | Any visitor totals every customer's orders through the API, bypassing RLS |
| 8 | `.env` not listed in `.gitignore` | Medium | The next commit may publish secrets |
| 9 | HTML inserted without sanitization | Medium | User content can run script on the page |
| 10 | Orders read policy with `using (true)` | Medium | Every customer's orders may be visible |
| 11 | `SECURITY DEFINER` function without pinned `search_path` | Medium | The function can be redirected to another object |
| 12 | CORS open to everyone | Low | Any website can call the function |

What was already right was kept: public read on the `products` catalog, and order updates already limited with `auth.uid() = user_id`.

## See it yourself

- **Sample report (English, PDF):** [reports/sample-audit-report-en.pdf](reports/sample-audit-report-en.pdf)
- **Relatório de amostra (português, PDF):** [reports/relatorio-amostra-pt.pdf](reports/relatorio-amostra-pt.pdf)
- **Demo app before:** [`demo/vulnerable-app/`](demo/vulnerable-app/) — 12 findings
- **Demo app after:** [`demo/fixed-app/`](demo/fixed-app/) — 0 findings

Every key in the demo apps is a fake placeholder (`EXEMPLO_FALSO`, `valor-falso`), clearly marked as fictional.

## What the review covers

- Row level security: tables without RLS, policies that are always true, ownership checks
- `SECURITY DEFINER` functions: default `PUBLIC` execute, `search_path`, caller checks
- Secrets: keys in the browser bundle, `.env` in the repository, secrets in public environment variables
- Authorization decided in the browser (for example `localStorage`)
- Payment webhooks that do not verify the provider's signature
- Unsanitized HTML, open CORS, and function configuration such as `verify_jwt`

The review is a technical check to fix issues before or after launch. It is **not a certified audit** and does not guarantee that no other issue exists. Code is reviewed locally; please share it **without real keys**.

## Ask for a first check

Send the repository or the database migrations, **without real keys**, and you get back the number of findings by severity from a first pass. Contact through the GitHub profile: [github.com/nicolas00saliba](https://github.com/nicolas00saliba).

---

## Em português

Revisão de segurança do código e das regras do banco de apps feitos com IA (Lovable, Bolt, v0, Cursor + Supabase), antes de entrarem clientes pagantes. O relatório é em linguagem clara, com as falhas por gravidade e a correção de cada uma.

Este repositório é um **estudo de caso controlado**: um app fictício, no estilo de um projeto Lovable/Supabase, com falhas plantadas de propósito, revisado e depois corrigido. **Não é trabalho de cliente.** A revisão achou **12 falhas (4 críticas, 3 altas, 4 médias, 1 baixa)** antes e **0** depois da correção.

- [Relatório de amostra em PDF](reports/relatorio-amostra-pt.pdf)
- [App de demonstração antes](demo/vulnerable-app/) · [depois](demo/fixed-app/)
- Todas as chaves dos apps de demonstração são falsas.

Não é laudo pericial nem certificação. Para uma primeira checagem, envie o repositório ou as migrações **sem chaves reais** pelo perfil [github.com/nicolas00saliba](https://github.com/nicolas00saliba).

<p><img src="assets/antes-depois-pt.png" alt="Antes e depois: três das 12 falhas com o código real" width="100%"></p>
