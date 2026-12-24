# MULTYPLAY — Aplicativo do cliente (Android)

Este projeto empacota uma cópia da página cliente existente em `www/index.html` usando Capacitor. Ele mantém a interface e a lógica web existentes; não substitui o site publicado e não altera o servidor Node.js nem os bancos Firebase.

## O que já está conectado no HTML incluído

- Firebase Realtime Database do projeto `jogo-60a9e`.
- Cadastro e login de jogador pelos endpoints `/api/multyplay/cadastro` e `/api/multyplay/login`.
- Consulta da sessão em `/api/multyplay/me`.
- Solicitação de saldo Pix em `/api/multyplay/saldo`.
- URL do servidor Pix lida de `config/mercadoPagoApiUrl` no Firebase.
- Interface de partidas, saldo, bilhetes e consulta que já existe na página.

## Preparar no Termux

1. Extraia esta pasta no armazenamento do telefone.
2. Entre na pasta do projeto.
3. Execute:

```bash
bash preparar-termux.sh
```

O script instala Node.js/Java quando necessário, instala dependências e prepara a plataforma Android do Capacitor.

## Gerar APK

A plataforma Android precisa do Android SDK e das ferramentas de compilação. O caminho mais simples é abrir a pasta `android/` no Android Studio. Também há um workflow em `.github/workflows/android.yml` para compilar um APK de depuração no GitHub Actions após enviar o projeto a um repositório.

O APK de depuração será gerado em:

`android/app/build/outputs/apk/debug/app-debug.apk`

## Atualizar a tela do aplicativo

Edite `www/index.html` e execute:

```bash
npm install
npx cap sync android
```

Depois compile novamente o APK.

## Atenção antes de uso real

Esta primeira etapa é somente o empacotamento da página cliente existente. O HTML ainda contém uma URL fixa para a API de futebol (`API_BASE`) e precisa ser revisada/atualizada quando o túnel mudar. A URL da API Pix já é lida do Firebase.

Também é necessário auditar e mover para o servidor qualquer operação de saldo/aposta que hoje possa ser executada diretamente pelo navegador. Não publique para transações reais antes de validar autenticação, autorização, regras do Firebase, confirmação de pagamentos no servidor e requisitos legais aplicáveis.

Não coloque tokens secretos do Mercado Pago nem chaves privadas de contas de serviço dentro do aplicativo.
