# RS Runner

Jogo de corrida 3D do **RS Ateliê**, feito para celular. Você controla o robô RS, pega anéis, usa power-ups e foge de jacarés cibernéticos por **50 fases** com mundos diferentes.

Instagram: [@rs_atelie15](https://www.instagram.com/rs_atelie15/)

## Como jogar
- Deslize para os lados: troca de pista. Para cima: pula. Para baixo: rola.
- Pule em cima dos répteis para destruí-los ou atire com as baterias de energia (botão ⚡).
- Se tropeçar, o jacaré cibernético aparece atrás de você. Tropeçou de novo enquanto ele persegue? Ele pega. Um coração absorve uma mordida.
- O jogo salva sozinho a fase em que você está. Use **Continuar** no menu para voltar de onde parou.
- Perdeu 3 vezes seguidas na mesma fase? Na 4ª tentativa a dificuldade fica reduzida.

## O que tem neste repositório
| Pasta | Conteúdo |
|---|---|
| `web/` | O jogo (um único `index.html` que já contém tudo, funciona offline) e os arquivos do app instalável (PWA). |
| `android/` | Projeto do app Android (WebView) e o script `build.sh` que gera o APK. |
| `.github/workflows/` | Automação: publica o jogo no GitHub Pages e gera o APK. |

## Instalar no celular (APK)
1. Abra a aba **Actions** do repositório, entre na execução mais recente de **Gerar APK** e baixe o arquivo `RS-Runner-apk` (ou, depois de criar um Release, baixe `RS-Runner.apk` em **Releases**).
2. No Android, abra o APK e permita a instalação de apps desta origem, se o aparelho pedir.

## Jogar no navegador (GitHub Pages)
Em **Settings → Pages**, escolha **Source: GitHub Actions**. Depois de uma execução de **Publicar jogo**, o jogo fica em `https://SEU-USUARIO.github.io/NOME-DO-REPOSITORIO/` e pode ser instalado pelo Chrome com **Instalar aplicativo**.

## Gerar um APK novo
- Automático: a cada `push` na branch `main` que mude `android/` ou `web/index.html`.
- Para publicar uma versão: crie uma tag, por exemplo `git tag v1.1 && git push origin v1.1`. O APK é anexado ao Release.
- No seu computador (Linux): `bash android/build.sh` (precisa de JDK, `aapt2`, `zipalign`, `apksigner` e `dalvik-exchange`). O APK sai em `dist/RS-Runner.apk`.

## Chave de assinatura (para atualizar o app por cima do instalado)
Um APK só atualiza o app já instalado se for assinado com a mesma chave. Sem chave própria, o GitHub gera uma chave nova a cada execução, e você precisaria desinstalar antes de instalar (perdendo o progresso salvo). Para evitar isso:
1. Guarde o arquivo `rs-runner.keystore` (entregue à parte, **não** coloque no repositório).
2. Em **Settings → Secrets and variables → Actions**, crie:
   - `KEYSTORE_BASE64`: saída de `base64 -w0 rs-runner.keystore`
   - `KEYSTORE_PASSWORD`: a senha da chave
   - `KEY_ALIAS`: `rsrunner`

## Publicar este código no GitHub
Pelo site: crie um repositório novo, clique em **Add file → Upload files** e envie todo o conteúdo desta pasta (inclusive a pasta oculta `.github`). Pelo terminal:
```bash
git init && git add . && git commit -m "RS Runner v1.1"
git branch -M main
git remote add origin https://github.com/SEU-USUARIO/NOME-DO-REPOSITORIO.git
git push -u origin main
```
