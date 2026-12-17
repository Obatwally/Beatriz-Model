# Site da Beatriz — painel com login (Supabase + GitHub Pages)

## Arquivos do repositório
```
index.html            site público
404.html              página "não encontrada" no mesmo estilo
config.js             endereço e chave pública do Supabase (o SEU, já preenchido — não substitua)
photos.json + fotos/  versão antiga; só é usada até o primeiro SALVAR no painel
admin/index.html      painel da Bea
admin/supabase.js     biblioteca do Supabase (copiada para cá; o painel não depende mais de CDN)
```

## Configurar (uma vez, ~15 min)
1. Crie uma conta grátis em supabase.com e um projeto novo.
2. **SQL Editor** → cole `supabase-setup.sql` (troque `EMAIL_DA_BEATRIZ` pelo e-mail dela, em minúsculas) → **Run**.
3. Depois rode também `supabase-reforco.sql` (limita tipo/tamanho dos arquivos, tira escrita do visitante, valida campos). Pode rodar mais de uma vez.
4. **Authentication → Users → Add user**: e-mail da Bea + senha (marque *Auto Confirm*). Em **Sign In / Providers**, desligue **Allow new users to sign up**.
5. **Authentication → URL Configuration**: Site URL `https://obatwally.github.io/Beatriz-Model/` e, em Redirect URLs, `https://obatwally.github.io/Beatriz-Model/admin/` (usado no "Esqueci a senha").
6. **Settings → API**: copie *Project URL* e a chave *anon/publishable* para o `config.js`. Nunca use a `service_role`.
7. Envie os arquivos acima para o repositório.
8. Abra `/admin/`, entre, toque em **IMPORTAR FOTOS ATUAIS DO SITE** (se aparecer) e depois em **SALVAR**.

## Uso pela Bea
Entrar → adicionar (botão ou arrastar fotos) → editar/trocar/excluir/mover/arrastar → **PRÉVIA** → **SALVAR**. Nada muda no site antes de salvar. No máximo 8 fotos no site; a biblioteca guarda até 24.
Se o salvamento falhar no meio (internet caiu, por exemplo), é só tocar em **SALVAR** de novo: nada fica duplicado.

## Observações
- As fotos enviadas pelo painel são redimensionadas (até 2400 px) e **perdem os dados EXIF** (modelo da câmera, localização/GPS). Isso é intencional, por privacidade.
- Dica para quando a Bea compartilhar o link no Instagram/WhatsApp: para aparecer uma foto na prévia do link, adicione no `<head>` do `index.html` uma linha `<meta property="og:image" content="https://.../foto.jpg">` com o endereço público de uma foto (de preferência 1200 px de largura).
- O site e o painel têm uma política de segurança (CSP) que só permite falar com `*.supabase.co`. Se um dia usar domínio próprio no Supabase, troque esse trecho na linha `Content-Security-Policy` dos dois HTML.
- Projetos gratuitos do Supabase pausam após cerca de 7 dias sem uso; as visitas ao site contam como uso. Se pausar, reative no painel do Supabase.

## Como conferir a segurança no seu Supabase (2 minutos, no terminal)
Troque `SEU-PROJETO` e `SUA_CHAVE_ANON` (a mesma do `config.js`). **Todos** devem ser recusados ou devolver vazio — se algum funcionar, as regras do banco não estão como deveriam; rode de novo `supabase-setup.sql` e `supabase-reforco.sql`.
```
# 1) visitante tentando alterar uma foto  → esperado: 401/403 ("permission denied") ou []
curl -i -X PATCH "https://SEU-PROJETO.supabase.co/rest/v1/photos?id=not.is.null" -H "apikey: SUA_CHAVE_ANON" -H "Authorization: Bearer SUA_CHAVE_ANON" -H "Content-Type: application/json" -d '{"title":"teste"}'
# 2) visitante tentando criar uma foto     → esperado: 401/403
curl -i -X POST  "https://SEU-PROJETO.supabase.co/rest/v1/photos" -H "apikey: SUA_CHAVE_ANON" -H "Authorization: Bearer SUA_CHAVE_ANON" -H "Content-Type: application/json" -d '{"path":"fotos/x.jpg"}'
# 3) visitante vendo fotos NÃO publicadas  → esperado: []
curl -s "https://SEU-PROJETO.supabase.co/rest/v1/photos?published=eq.false" -H "apikey: SUA_CHAVE_ANON"
```

## Manutenção
- Depois de enviar arquivos novos ao GitHub, o Pages leva 1–2 minutos e o navegador pode guardar a versão antiga: abra com recarga forçada (Ctrl+F5).
- O site e o painel forçam o tema claro (`color-scheme: only light`). Extensões de "modo escuro" podem ainda escurecer a página; desative-as para este site.
- Fotos aceitas no painel: JPG, PNG e WebP (HEIC do iPhone: exporte como JPG antes). Cada foto é reduzida a no máximo 2400 px no lado maior (miniatura de 1200 px) e perde o EXIF.
