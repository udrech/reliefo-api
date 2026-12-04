# reliefo-api

Reliefo Therapy App API

## Ideen, Wünsche,ToDo

* Checks:
  * Termin nicht ändern, wenn für diesen bereits eine Quittung erstellt wurde.
  * Evtl. Therapie nur teilweise änderbar, wenn für diese bereits eine Quittung erstellt wurde.
  * Evtl. Kunde nur teilweise änderbar, wenn für diesen bereits eine Quittung erstellt wurde.
  * Prüfen ob Quittungsdatei vorhanden ist und andernfalls Quittung markieren.
* CI/CD Pipeline für Container Image Erstellung mit GitHub Actions erstellen

## Begriffsdefinitionen

* **Appointment**: Termin, an dem die Therapie stattfindet.
* **Customer**: Kunde, der die Therapie in Anspruch nimmt.
* **MedicalHistoryRecord**: Medizinische Krankengeschichte Eintrag eines Kunden, der für die Therapie relevant sein könnte. Eintrags-Typen: Anamnese, Allergien, Medikamente, Vorerkrankungen, Verlauf, etc.
* **Bill**: Rechnung/Quittung, welche nach einer Therapie ausgestellt wird.
* **Therapy**: Therapie, welche an dem Termin stattfindet.

## DB erstellen

```bash
sudo -u postgres psql
CREATE DATABASE reliefo;
\l
```

## Benutzer erstellen und für DB berechtigen

```bash
CREATE USER reliefo WITH PASSWORD 'your_secure_password';
GRANT ALL PRIVILEGES ON DATABASE reliefo TO reliefo;
ALTER DATABASE reliefo OWNER TO reliefo;
\c reliefo
GRANT ALL ON SCHEMA public TO reliefo;
```

## Migrationen erstellen

```bash
rm -rf Migrations
dotnet ef migrations add InitialCreate
dotnet ef migrations add <MigrationName>
dotnet ef database update
```

## DB manuell migrieren (API build + dotnet ef database update)

```bash
dotnet build
dotnet ef database update
```

## DB zurücksetzen

```bash
sudo -u postgres psql -d reliefo -f /mnt/c/Users/ursdr/workspace/dotnet/reliefo-api/SQL/Drop\ Tables.sql
```

## Testdaten einfügen

```bash
sudo -u postgres psql -d reliefo -f /mnt/c/Users/ursdr/workspace/dotnet/reliefo-api/SQL/Testdata.sql
```

## API starten während der Entwicklung

```bash
dotnet watch
```

## Code formatieren mit StyleCop

```bash
dotnet add package StyleCop.Analyzers
dotnet format reliefo-api.csproj --exclude **/Migrations/** --verify-no-changes
```

## Container Image erstellen und publizieren mit Skripts (WSL)

Die Skripts im WSL-Clone ausführen (nicht unter `/mnt/c/...`). `reliefo-client` muss neben `reliefo-api` liegen, sonst wird es von `build.sh` geklont.

```bash
cd ~/workspace/reliefo-api
bash scripts/build.sh          # pull API + Client, Client builden, nach wwwroot kopieren, Image reliefo:latest erstellen
bash scripts/publish.sh 6      # Image als latest und 6 nach ghcr.io pushen
```

Voraussetzungen:

* Node.js (via nvm) und `pack` sind installiert.
* PrimeUI-Lizenz liegt unter `/mnt/c/Users/ursdr/workspace/angular/reliefo-client/src/environments/primeui-license.ts` (wird von `build.sh` kopiert).
* GHCR Personal Access Token liegt in `~/.secrets/ghcr-pat.token` (für `publish.sh`).

Testversionen (z.B. `4-test`) werden von den Skripts nicht unterstützt, dafür die manuellen Schritte unten verwenden.

## Container Image erstellen auf WSL (manuell)

1. Client clonen + Build

```bash
nvm ls-remote --lts | tail -5
nvm install --lts
```

```bash
npm ci
```

```bash
git clone https://github.com/udrech/reliefo-client.git
cd reliefo-client
cp /mnt/c/Users/ursdr/workspace/angular/reliefo-client/src/environments/primeui-license.ts ./src/environments/
npx ng build --configuration production
```

1. API clonen + Client in wwwroot kopieren

```bash
git clone https://github.com/udrech/reliefo-api.git
cd reliefo-api
mkdir -p wwwroot
rm -rf ./wwwroot/*
cp -r ../reliefo-client/dist/reliefo-client/browser/* wwwroot/
```

1. Container Image erstellen mit Paketo Buildpack

```bash
sudo docker image rm reliefo:latest
sudo docker image rm ghcr.io/udrech/reliefo/reliefo:latest
sudo docker image prune
sudo pack build reliefo:latest --builder paketobuildpacks/builder-jammy-base
```

1. Container Image erstellen mit Paketo Buildpack (Testversion)

```bash
sudo docker image rm reliefo:4-test
sudo docker image rm ghcr.io/udrech/reliefo/reliefo:4-test
sudo docker image prune
sudo pack build reliefo:4-test --builder paketobuildpacks/builder-jammy-base
```

## Container Image testen mit Docker (ohne DB-Verbindung)

```bash
sudo docker run -d -p 8080:8080 -e PORT=8080 reliefo
curl http://localhost:8080/api/
```

## Container Image testen mit Docker (mit DB-Verbindung)

```bash
sudo docker run -d -p 8080:8080 -e PORT=8080 -e ConnectionStrings__DefaultConnection="Host=192.168.149.60;Database=reliefo;Username=reliefo;Password=your_secure_password" reliefo
curl http://localhost:8080/api/customers/
```

## Container starten mit Docker Compose

```bash
sudo docker-compose up -d
curl http://localhost:8080/api/customers/
```

## Container stoppen mit Docker Compose

```bash
sudo docker-compose down
```

## Open Bash Shell in Container

```bash
sudo docker exec -it <container_id> bash
```

## Container Image in GitHub Container Registry pushen

```bash
echo YOUR_PAT | sudo docker login ghcr.io -u udrech --password-stdin
sudo docker tag reliefo:latest ghcr.io/udrech/reliefo/reliefo:latest
sudo docker tag reliefo:latest ghcr.io/udrech/reliefo/reliefo:5
sudo docker push ghcr.io/udrech/reliefo/reliefo:latest
sudo docker push ghcr.io/udrech/reliefo/reliefo:5
```

## Container Image von GitHub Container Registry pushen (Testversion)

```bash
echo YOUR_PAT | sudo docker login ghcr.io -u udrech --password-stdin
sudo docker tag reliefo:4-test ghcr.io/udrech/reliefo/reliefo:4-test
sudo docker push ghcr.io/udrech/reliefo/reliefo:4-test
```

## Container Images von GitHub Container Registry auflisten

<https://github.com/users/udrech/packages/container/package/reliefo%2Freliefo>

## Datenstruktur für carbone.io Studio

```json
{
  "appointments": [],
  "CreatedAt": "2024-06-01T12:00:00Z",
  "customer": {},
  "Number": 999,
  "TotalPrice": 999
}
```

## carbone.io Test mit curl

```bash
curl --location --request POST "https://api.carbone.io/render/1412795548263211167" \
     --header "carbone-version: 5" \
     --header "Content-Type: application/json" \
     --header "Authorization: Bearer ..." \
     --data @request.json
```

```bash
curl "https://api.carbone.io/render/MTAuMjAuMjEuNTIgICAgKGMtlbG4HoVY5y9KPZO49AcmVwb3J0.pdf" \
     --header "Authorization: Bearer ..." \
     --output bills/MTAuMjAuMjEuNTIgICAgKGMtlbG4HoVY5y9KPZO49AcmVwb3J0.pdf
```

## Update .NET SDK

### Windows (manuell)

1. Download von <https://dotnet.microsoft.com/en-us/download>
1. Installation

### Windows (winget)

```powershell
dotnet --list-sdks                    # installierte SDKs
dotnet sdk check                      # prüfen, ob Updates verfügbar sind
winget search Microsoft.DotNet.SDK    # verfügbare SDK-Versionen
winget upgrade Microsoft.DotNet.SDK.10
```

### WSL (Ubuntu)

Auf WSL ist kein .NET SDK installiert, da der Container mit dem Buildpack erstellt wird.

## Update Packages

```bash
dotnet tool install -g dotnet-outdated-tool
```

1. ```bash
   dotnet outdated
   ```

1. Version ändern in reliefo-api.csproj und

   ```bash
   dotnet restore
   ```

oder

1. ```bash
   dotnet outdated --upgrade
   ```
