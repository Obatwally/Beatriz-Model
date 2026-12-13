# Site da Beatriz — painel com login (Supabase + GitHub Pages)

## Configurar (uma vez, ~15 min)
1. Crie uma conta grátis em supabase.com e um projeto novo.
2. **SQL Editor** → cole o conteúdo de `supabase-setup.sql` (troque `EMAIL_DA_BEATRIZ` pelo e-mail dela) → **Run**.
3. **Authentication → Users → Add user**: e-mail da Bea + senha (marque *Auto Confirm*). Depois, em **Sign In / Providers**, desligue **Allow new users to sign up**.
4. **Authentication → URL Configuration**: Site URL `https://obatwally.github.io/Beatriz/` e, em Redirect URLs, `https://obatwally.github.io/Beatriz/admin/` (para "Esqueci a senha").
5. **Settings → API**: copie *Project URL* e a chave *anon/publishable* para o `config.js`. Nunca use a `service_role`.
6. Envie `index.html`, `admin/index.html`, `config.js` (e este LEIA-ME) para o repositório.
7. Abra `/admin/`, entre, toque em **IMPORTAR FOTOS ATUAIS DO SITE** e depois em **SALVAR**. O token antigo do GitHub pode ser apagado.

## Uso pela Bea
Entrar → adicionar (botão ou arrastar fotos) → editar/trocar/excluir/mover/arrastar → **PRÉVIA** → **SALVAR**. Nada muda no site antes de salvar. No máximo 8 fotos no site; a biblioteca guarda até 24.

## Observações
- Até o primeiro SALVAR, o site continua usando o `photos.json`.
- Projetos gratuitos do Supabase pausam após cerca de 7 dias sem uso; as visitas ao site contam como uso. Se pausar, reative no painel do Supabase.
