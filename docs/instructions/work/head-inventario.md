# Inventário do HEAD (commit base `683762f`) — dossiê da Fase 01

> Camada 1 — não vai para a `main`. Gerado em 2026-12-08 a partir da árvore versionada do commit base (`git ls-tree -r --name-only 683762f`) e da leitura dos arquivos listados. Só fatos lidos no código; nenhuma interpretação de "porquê". Os valores do `.env.example` **não** foram lidos — só os nomes das variáveis.

## 1. Árvore versionada (196 arquivos)

Contagem por diretório (`git ls-tree -r --name-only 683762f | awk -F/ …`):

| Diretório | Arquivos | Conteúdo principal |
| --- | --- | --- |
| (raiz) | 12 | `README.md` (enunciado), `docker-compose.yml`, `composer.json`, `composer.lock`, `artisan`, `phpunit.xml`, `pint.json`, `.env.example`, `.gitignore`, `.gitattributes`, `.editorconfig`, `.dockerignore` |
| `app/Agenda/` | 1 | `app/Agenda/Disponibilidade.php` (serviço de disponibilidade, extraído em `e3b2252`) |
| `app/Anexos/` | 1 | `app/Anexos/ArmazenamentoAnexos.php` (usa `temporaryUrl` para download) |
| `app/Console/` | 4 | `app/Console/Kernel.php`; comandos em §4 |
| `app/Criptografia/` | 1 | `app/Criptografia/HashCpf.php` |
| `app/Events/` | 1 | `app/Events/AgendamentoStatusAlterado.php` |
| `app/Exceptions/` | 1 | `app/Exceptions/Handler.php` |
| `app/Http/` | 23 | `app/Http/Kernel.php`; controllers do painel (`AgendaController`, `AgendamentoController`, `AnexoController`, `Auth/LoginController`, `ListaEsperaController`, `PacienteController`, `ProfissionalController`); API `app/Http/Controllers/Api/V1/{AgendamentoController,AuthController,HorarioController}.php`; `app/Http/Middleware/IdentificarTenant.php` + middlewares padrão do Laravel; `app/Http/Resources/AgendamentoResource.php` |
| `app/Jobs/` | 1 | `app/Jobs/EnviarLembreteAgendamento.php` |
| `app/Lembretes/` | 8 | `CanalLembrete.php`, `CanalComFallback.php`, `FabricaDeCanais.php`, `FalhaNoEnvioDoLembrete.php`, `Telefone.php`, `Canais/WhatsAppCloud.php`, `Canais/SmsTwilio.php`, `Canais/LogCanal.php` |
| `app/Listeners/` | 2 | `RegistrarMudancaDeStatus.php`, `AvisarListaEspera.php` |
| `app/Models/` | 10 | `Agendamento`, `Anexo`, `Bloqueio`, `Disponibilidade`, `ListaEspera`, `Paciente`, `Profissional`, `Servico`, `Tenant`, `User` |
| `app/Providers/` | 5 | `AppServiceProvider`, `AuthServiceProvider`, `BroadcastServiceProvider`, `EventServiceProvider`, `RouteServiceProvider` |
| `app/Rules/` | 1 | `app/Rules/Cpf.php` |
| `app/Tenancy/` | 3 | `BelongsToTenant.php`, `TenantContext.php`, `TenantScope.php` |
| `bootstrap/` | 2 | padrão Laravel |
| `config/` | 18 | `app`, `auth`, `broadcasting`, `cache`, `cors`, `database`, `feriados`, `filesystems`, `hashing`, `lembretes`, `logging`, `mail`, `queue`, `sanctum`, `sentry`, `services`, `session`, `view` |
| `contexto/` | 6 | rastros: `contexto/LEIA-ME.md`, `contexto/atas/` (2), `contexto/emails/` (1), `contexto/slack/` (2) |
| `database/` | 32 | 26 migrations (todas em `database/migrations/`, sem subpasta `tenant` no HEAD), 2 factories, 3 seeders, `.gitignore` |
| `docker/` | 6 | `docker/Dockerfile` (`FROM php:8.2.34-fpm-bookworm`, estágio `composer:2.8.12`), `docker/entrypoint.sh`, `docker/aguardar-banco.php`, `docker/nginx/default.conf`, `docker/php/horalis.ini`, `docker/postgres/criar-banco-testes.sql` |
| `docs/` | 2 | rastros: `docs/ARQUITETURA.md`, `docs/postmortems/2022-04-12-deploy-travado.md` |
| `lang/` | 7 | `lang/en/` (4), `lang/pt_BR/` (3) — movidos de `resources/lang/` em `9cae2ef` |
| `public/` | 6 | inclui `public/css/painel.css` |
| `resources/views/` | 8 | Blade: `agenda/index`, `agendamentos/create`, `auth/login`, `layouts/painel`, `lista-espera/index`, `pacientes/index`, `pacientes/show`, `profissionais/index` |
| `routes/` | 4 | `api.php`, `web.php`, `console.php` (só `inspire`), `channels.php` (padrão) |
| `storage/` | 9 | só `.gitignore`s |
| `tests/` | 22 | `tests/Feature/` (16: Agenda, Api, Criptografia, Health, Lembretes, Painel, RelatorioFaltas, Tenancy), `tests/Unit/` (3: `CanalComFallbackTest`, `HashCpfTest`, `TelefoneTest`), `CreatesApplication.php`, `CriaClinica.php`, `TestCase.php` |

Não existem no HEAD: `CLAUDE.md`, `AGENTS.md`, `.github/`, `.cursorrules`, `scripts/`, `database/migrations/tenant/`, `app/Mail/`, `.env`.

## 2. Stack (`composer.json`)

- `require`: `php ^8.2`, `laravel/framework ^10.10`, `laravel/sanctum ^3.3`, `laravel/tinker ^2.8`, `guzzlehttp/guzzle ^7.2`, `league/flysystem-aws-s3-v3 ^3.0`, `predis/predis ^2.2`, `sentry/sentry-laravel ^4.1`.
- `require-dev`: `laravel/pint ^1.0`, `phpunit/phpunit ^10.1`, `mockery/mockery`, `fakerphp/faker`, `nunomaduro/collision`, `spatie/laravel-ignition`.
- Não há Scout, Meilisearch, JWT (`tymon/jwt-auth`) nem php-cs-fixer.

## 3. Serviços do `docker-compose.yml` (7)

| Serviço | Imagem / build | Detalhe |
| --- | --- | --- |
| `nginx` | `nginx:1.27.5-alpine` | porta `8080:80`; monta `public/` e `docker/nginx/default.conf` |
| `app` | build `docker/Dockerfile` (imagem `horalis-app:dev`) | PHP-FPM; depende de `postgres` e `redis` (healthy) e `s3` (started); healthcheck por arquivo `/tmp/horalis-pronto` |
| `worker` | mesma imagem do `app` | `php artisan queue:work redis --queue=notificacoes,default --tries=3 --timeout=60` |
| `scheduler` | mesma imagem do `app` | `php artisan schedule:work` |
| `postgres` | `postgres:16.15-alpine` | banco `horalis`; init em `docker/postgres` (cria o banco de testes) |
| `redis` | `redis:7.2.16-alpine` | healthcheck `redis-cli ping` |
| `s3` | `adobe/s3mock:4.7.0` | bucket inicial `horalis-anexos`; porta `9090:9090` |

Não há `mailhog` (removido em `9ca4b39`), `minio` (era o S3 local desde `72295a3`; trocado por s3mock — ver `23ac85a`) nem `meilisearch` (revertido em `307e564`).

## 4. Rotas

`routes/api.php` (prefixo `/api` do Laravel + `v1`):

| Método e rota | Controller | Middleware |
| --- | --- | --- |
| `POST /api/v1/auth/token` | `Api\V1\AuthController@store` | — |
| `GET /api/v1/horarios` | `Api\V1\HorarioController@index` | `auth:sanctum`, `tenant` |
| `GET /api/v1/agendamentos` | `Api\V1\AgendamentoController@index` | `auth:sanctum`, `tenant` |
| `POST /api/v1/agendamentos` | `Api\V1\AgendamentoController@store` (aceita `reagendar_de` — reagendamento de `09c6423` entra pelo `store`, sem rota própria) | `auth:sanctum`, `tenant` |
| `DELETE /api/v1/agendamentos/{id}` | `Api\V1\AgendamentoController@destroy` | `auth:sanctum`, `tenant` |

`routes/web.php`:

| Método e rota | Controller | Middleware |
| --- | --- | --- |
| `GET /health` | closure (`{"status":"ok"}`) | — |
| `GET /login`, `POST /login` | `Auth\LoginController` | `guest` |
| `POST /logout` | `Auth\LoginController@destroy` | `auth` |
| `GET /` → redireciona para `/agenda` | — | `auth`, `tenant` |
| `GET /agenda` | `AgendaController@index` | `auth`, `tenant` |
| `GET /agendamentos/novo`, `POST /agendamentos`, `PATCH /agendamentos/{id}/status` | `AgendamentoController` | `auth`, `tenant` |
| `POST /agendamentos/{id}/anexos`, `GET /anexos/{id}` | `AnexoController` | `auth`, `tenant` |
| `GET /pacientes`, `GET /pacientes/busca`, `GET /pacientes/{id}`, `POST /pacientes` | `PacienteController` | `auth`, `tenant` |
| `GET /profissionais` | `ProfissionalController@index` | `auth`, `tenant` |
| `GET /lista-espera` | `ListaEsperaController@index` | `auth`, `tenant` |

## 5. Comandos Artisan (`app/Console/Commands/*`) e agendamento

| Arquivo | Assinatura | Descrição (do código) |
| --- | --- | --- |
| `app/Console/Commands/EnfileirarLembretes.php` | `lembretes:enfileirar` | Enfileira os lembretes dos agendamentos das próximas horas |
| `app/Console/Commands/CriptografarDadosPacientes.php` | `pacientes:criptografar` | Criptografa CPF e notas clínicas gravados antes da criptografia por campo |
| `app/Console/Commands/RelatorioFaltas.php` | `relatorios:faltas {clinica} {--mes=}` | Taxa de faltas por profissional no mês |

`app/Console/Kernel.php` → `schedule()`: só `lembretes:enfileirar` `->everyTenMinutes()->withoutOverlapping()`. (No compose, quem executa é o serviço `scheduler` com `schedule:work`.)

## 6. `config/lembretes.php`

- `antecedencia_horas` = 24;
- `canais` = `['whatsapp', 'sms']` (ordem = cadeia de fallback);
- `whatsapp`: `driver` (env `LEMBRETES_WHATSAPP_DRIVER`, padrão `log`), `versao_api` (env `WHATSAPP_API_VERSION`, padrão `v18.0`), `token`, `phone_number_id`, `template` (padrão `lembrete_consulta`);
- `sms`: `driver` (env `LEMBRETES_SMS_DRIVER`, padrão `log`), `sid`, `token`, `from` (Twilio).
- Não há canal de e-mail (`app/Lembretes/Canais/EmailCanal.php` removido em `5b4aca3`).

## 7. Middlewares (`app/Http/Kernel.php`)

- Globais: `TrustProxies`, `HandleCors`, `PreventRequestsDuringMaintenance`, `ValidatePostSize`, `TrimStrings`, `ConvertEmptyStringsToNull` (`TrustHosts` comentado).
- Grupo `web`: `EncryptCookies`, `AddQueuedCookiesToResponse`, `StartSession`, `ShareErrorsFromSession`, `VerifyCsrfToken`, `SubstituteBindings`.
- Grupo `api`: `ThrottleRequests:api`, `SubstituteBindings` (`EnsureFrontendRequestsAreStateful` do Sanctum comentado).
- Aliases: padrão do Laravel 10 + **`tenant` → `IdentificarTenant`** (`app/Http/Middleware/IdentificarTenant.php`).

## 8. Eventos e listeners (`app/Providers/EventServiceProvider.php`)

- `Registered` → `SendEmailVerificationNotification` (padrão do framework);
- `AgendamentoStatusAlterado` → `RegistrarMudancaDeStatus`, `AvisarListaEspera`.

## 9. Configuração padrão relevante (valor default no código de `config/*.php`)

- `config/database.php`: `default` = `env('DB_CONNECTION', 'pgsql')`;
- `config/queue.php`: `default` = `redis`; `config/session.php`: `driver` = `redis`; `config/cache.php`: `default` = `redis`;
- `config/filesystems.php`: `default` = `local` (os anexos usam um disco próprio em `app/Anexos/ArmazenamentoAnexos.php`);
- `config/mail.php`: `default` = `smtp` (o config de e-mail continua no HEAD embora não haja canal de lembrete por e-mail — fato para a Fase 06 conferir, sem conclusão aqui).

## 10. Variáveis do `.env.example` (só nomes)

`APP_NAME APP_ENV APP_KEY APP_DEBUG APP_URL LOG_CHANNEL LOG_DEPRECATIONS_CHANNEL LOG_LEVEL DB_CONNECTION DB_HOST DB_PORT DB_DATABASE DB_USERNAME DB_PASSWORD BROADCAST_DRIVER CACHE_DRIVER FILESYSTEM_DISK QUEUE_CONNECTION SESSION_DRIVER SESSION_LIFETIME REDIS_CLIENT REDIS_HOST REDIS_PASSWORD REDIS_PORT MAIL_MAILER MAIL_FROM_ADDRESS MAIL_FROM_NAME AWS_ACCESS_KEY_ID AWS_SECRET_ACCESS_KEY AWS_DEFAULT_REGION AWS_BUCKET AWS_ENDPOINT AWS_PUBLIC_ENDPOINT AWS_USE_PATH_STYLE_ENDPOINT CPF_HASH_KEY LEMBRETES_WHATSAPP_DRIVER WHATSAPP_TOKEN WHATSAPP_PHONE_NUMBER_ID WHATSAPP_TEMPLATE LEMBRETES_SMS_DRIVER TWILIO_SID TWILIO_TOKEN TWILIO_FROM SENTRY_LARAVEL_DSN SENTRY_TRACES_SAMPLE_RATE`

(Comando: `grep -E '^[A-Z_]+=' .env.example | cut -d= -f1`.)

## 11. Renomeações no histórico (não aparecem em `arquivos-removidos.txt`)

`git log --diff-filter=D` não lista arquivos **movidos**. Para citar caminhos antigos, considerar também `git log --diff-filter=R --name-status 683762f`:

- `7a4da6a` (2019-05-08): migrations da clínica movidas de `database/migrations/` para `database/migrations/tenant/` (5 arquivos);
- `08fab1a` (2022-06-09): 15 migrations voltam de `database/migrations/tenant/` para `database/migrations/` (schema único);
- `2069974` (2021-01-12): `app/Http/Middleware/CheckForMaintenanceMode.php` → `app/Http/Middleware/PreventRequestsDuringMaintenance.php`;
- `110855e` (2021-01-14): `database/seeds/DatabaseSeeder.php` → `database/seeders/DatabaseSeeder.php`;
- `9cae2ef` (2022-09-13): `resources/lang/**` → `lang/**`.

Checagens feitas na Fase 01 com `git log main --oneline -1 -- <caminho>` (confirmar de novo cada caminho na fase que o citar):

| Caminho | Resultado |
| --- | --- |
| `database/migrations/tenant/2019_04_18_171000_create_agendamentos_table.php` | `08fab1a` (só histórico) |
| `scripts/deploy.sh` | `cad4e26` (só histórico) |
| `app/Console/Commands/EnviarLembretes.php` | `d79772d` (só histórico) |
| `public/css/painel.css` | `034da54` |
| `config/filesystems.php` | `97ab0bf` |
| `storage/framework/sessions` | `c5c258b` — **passa** porque `storage/framework/sessions/.gitignore` é versionado (o diretório existe no histórico, vazio de conteúdo) |
| `storage/app/anexos` | **vazio** — nunca versionado; mencionar sem crases |
