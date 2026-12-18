# Flutter + .NET + SQL Server User Data App

The Flutter app submits a name and message to the .NET API. The API stores the
record in SQL Server and returns it; Flutter then fetches the saved record by ID
and displays it on the next screen.

## Requirements

- Flutter SDK and Dart
- .NET SDK compatible with `backend/backend.csproj` (.NET 11)
- SQL Server running on this computer

## SQL Server setup

The connection string is configured in
[`backend/appsettings.json`](backend/appsettings.json):

```text
Server=localhost\SQLEXPRESS;Database=UserDb;Trusted_Connection=True;TrustServerCertificate=True;
```

You do **not** need to connect to SQL Server manually from the app. When the
backend starts, Entity Framework Core connects using this connection string and
creates the `UserDb` database and `UserData` table if they do not exist. You do
need to have SQL Server installed and running, and the Windows account running
the backend must be allowed to connect and create the database. This
configuration targets the SQL Server Express `SQLEXPRESS` instance. If you use
a different instance, update the `Server` value in `appsettings.json`.

## Start the backend

From the project root, run:

```powershell
dotnet run --project backend\backend.csproj --launch-profile http
```

The API will listen at `http://localhost:5000`. The endpoints are:

- `POST http://localhost:5000/api/userdata`
- `GET http://localhost:5000/api/userdata/{id}`

The backend creates the database/table on startup. If SQL Server is unavailable
or the account lacks permissions, startup will fail with a database connection
error.

## Start the Flutter app

In another terminal:

```powershell
Set-Location frontend
flutter pub get
```

Then start it on your chosen target:

```powershell
flutter run -d chrome
```

For an Android Emulator, start the emulator and run:

```powershell
flutter run
```

The app uses `http://localhost:5000` for web and other non-Android targets, and
`http://10.0.2.2:5000` for Android Emulator. To use a different backend address,
set `API_BASE_URL` when launching Flutter, for example:

```powershell
flutter run --dart-define=API_BASE_URL=http://192.168.1.25:5000
```

For a physical phone, use your computer's reachable LAN address instead of
`localhost` and ensure the firewall allows connections to port `5000`.

## Local development note

CORS allows all origins and Android cleartext HTTP is enabled to support local
development. Before deploying, use HTTPS and restrict CORS to the origins you
intend to serve.
