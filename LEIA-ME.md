# Site da Beatriz — book com painel de gerenciamento (Supabase + GitHub Pages)

## O que vai em cada lugar do repositório
```
index.html              site público (o book)
404.html                página "não encontrada" no mesmo estilo
config.js               endereço e chave PÚBLICA do seu Supabase (já preenchido — não substitua por outro)
admin/index.html        painel da Bea
admin/supabase.js       biblioteca do Supabase (cópia local; o painel não depende de CDN)
photos.json + fotos/    versão antiga; só serve de reserva até o primeiro SALVAR no painel
```
Arquivos SQL (rodam no Supabase, **não** vão para o GitHub): `supabase-15-fotos.sql`, `supabase-reforco.sql` e, só para um projeto novo, `supabase-setup.sql`.

## ATUALIZAÇÃO PARA 15 FOTOS (projeto que já existe) — 3 passos
1. **Supabase → SQL Editor** → cole o conteúdo de `supabase-15-fotos.sql` → **Run**. Ele só *acrescenta* 3 colunas (destaque, estilo, zoom) e troca o limite de 8 para 15 publicadas. **Nenhuma foto é apagada ou alterada**, e pode ser rodado de novo sem problema.
2. Suba para o GitHub `index.html`, `admin/index.html`, `LEIA-ME.md` (e os demais, se ainda não estiverem lá).
3. Abra o painel (`/admin/`) com Ctrl+F5. Se a faixa amarela "banco no modelo antigo" **não** aparecer e o contador mostrar `/ 15`, está tudo certo.

> Se você enviar o site novo **antes** de rodar o SQL, nada quebra: o painel detecta o banco antigo, mostra a faixa avisando, mantém o limite em 8 e libera só proporção e posição. Rode o SQL e recarregue para liberar o resto.

## Instalação do zero (projeto novo)
1. Crie uma conta grátis em supabase.com e um projeto novo.
2. **SQL Editor** → cole `supabase-setup.sql` (troque `EMAIL_DA_BEATRIZ` pelo e-mail dela, em minúsculas) → **Run**. Depois rode `supabase-reforco.sql`.
3. **Authentication → Users → Add user**: e-mail da Bea + senha (marque *Auto Confirm*). Em **Sign In / Providers**, desligue **Allow new users to sign up**.
4. **Authentication → URL Configuration**: Site URL `https://obatwally.github.io/Beatriz-Model/` e, em Redirect URLs, `https://obatwally.github.io/Beatriz-Model/admin/` (usado no "Esqueci a senha").
5. **Settings → API**: copie *Project URL* e a chave *publishable/anon* para o `config.js`. Nunca use a `service_role`/`secret`.
6. Envie os arquivos para o repositório e abra `/admin/`.

## Uso pela Bea
**Adicionar** (botão ou arrastar fotos; até 15 no site, a biblioteca guarda até 30) → **Editar** → **PRÉVIA** → **SALVAR**. Nada muda no site antes de salvar.

No **Editar** de cada foto:
- **Foto inteira:** toque ou arraste para marcar o *ponto principal* (rosto, silhueta). O recorte do site se ajusta em volta dele.
- **Proporção:** 4:5 (corpo inteiro e retratos), 3:4 (meio corpo e closes), 3:2 horizontal (editoriais), além de 2:3, quadrado e 5:4.
- **Enquadramento rápido:** Topo, Rosto, Centro ou Base; ou "Personalizado" com ajuste fino de *posição horizontal*, *posição vertical* e *zoom*.
- **Estilo:** Clássico, Moldura (passe-partout off-white) ou Contorno em vinho.
- **Foto de destaque:** aparece maior no site. A estrela ★ no cartão faz o mesmo mais rápido.
- A prévia ao lado mostra o recorte **exatamente como ficará no site**.

A **ordem** do painel é a ordem do site. Dica de ritmo: alterne fotos de destaque com fotos comuns e misture verticais e horizontais — o site monta a composição (fotos grandes, médias e pequenas, lado a lado e deslocadas) a partir disso.

## Observações
- As fotos enviadas pelo painel são reduzidas a no máximo 2400 px no lado maior (miniatura de 1200 px) e **perdem o EXIF** (modelo da câmera, GPS). É intencional, por privacidade. Fotos HEIC do iPhone: exporte como JPG antes.
- Para aparecer uma foto na prévia do link no Instagram/WhatsApp, adicione no `<head>` do `index.html` uma linha `<meta property="og:image" content="https://.../foto.jpg">` com o endereço público de uma foto (de preferência 1200 px de largura).
- O site e o painel só falam com `*.supabase.co` (política de segurança CSP). Se um dia usar domínio próprio no Supabase, troque esse trecho na linha `Content-Security-Policy` dos dois HTML.
- Projetos gratuitos do Supabase pausam após cerca de 7 dias sem uso; as visitas ao site contam como uso. Se pausar, reative no painel do Supabase.

## Como conferir a segurança no seu Supabase (2 minutos, no terminal)
Troque `SEU-PROJETO` e `SUA_CHAVE` (a mesma do `config.js`). **Todos** devem ser recusados ou devolver vazio — se algum funcionar, rode de novo `supabase-setup.sql`/`supabase-reforco.sql`.
```
# 1) visitante tentando alterar uma foto  → esperado: 401/403 ("permission denied") ou []
curl -i -X PATCH "https://SEU-PROJETO.supabase.co/rest/v1/photos?id=not.is.null" -H "apikey: SUA_CHAVE" -H "Authorization: Bearer SUA_CHAVE" -H "Content-Type: application/json" -d '{"title":"teste"}'
# 2) visitante tentando criar uma foto     → esperado: 401/403
curl -i -X POST  "https://SEU-PROJETO.supabase.co/rest/v1/photos" -H "apikey: SUA_CHAVE" -H "Authorization: Bearer SUA_CHAVE" -H "Content-Type: application/json" -d '{"path":"fotos/x.jpg"}'
# 3) visitante vendo fotos NÃO publicadas  → esperado: []
curl -s "https://SEU-PROJETO.supabase.co/rest/v1/photos?published=eq.false" -H "apikey: SUA_CHAVE"
```

## Manutenção
- Depois de enviar arquivos ao GitHub, o Pages leva 1–2 minutos e o navegador pode guardar a versão antiga: abra com recarga forçada (Ctrl+F5).
- O site e o painel forçam o tema claro (`color-scheme: only light`). Extensões de "modo escuro" podem ainda escurecer a página; desative-as para este site.
