# SchoolAppCodeFirst — Lab 8 (ASP.NET Core, Code First)

Software Engineering Lab 8 — Entity Framework Core **Code First** with ASP.NET Core.
Author: Nguyen Minh Duc (523C0007).

The school application from Lab 7 (Database First) is rebuilt the other way round: the C# model classes
are written first and EF Core **migrations** create the SQL Server database.

| Exercise | Project | Database | URL |
|---|---|---|---|
| 1 — Razor Pages | `Exercise1_RazorPages/SchoolAppCoreRazor` | `SchoolDBCodeFirstRazor` | http://localhost:5002 |
| 2 — MVC | `Exercise2_MVC/SchoolAppCoreMVC` | `SchoolDBCodeFirstMVC` | http://localhost:5099 |

Both projects share the same model: `Department`, `Course`, `Instructor`, `Student`, `Enrollment`
(+ `SchoolContext`). The `Budget` column is configured as `decimal(18,2)`.

## Requirements
- .NET SDK 10
- SQL Server Express (`.\SQLEXPRESS`, Windows authentication) — change `SchoolDBConnectionString` in `appsettings.json` if yours differs
- EF Core CLI (restored as a local tool): `dotnet tool restore`

## Run an exercise
```powershell
dotnet tool restore
cd Exercise1_RazorPages\SchoolAppCoreRazor      # or Exercise2_MVC\SchoolAppCoreMVC
dotnet ef database update      # applies the InitialCreate migration and creates the database
dotnet run --launch-profile http
```
Optional sample data: run `Database\SeedData.sql` against the database
(5 departments, 5 instructors, 8 students, 8 courses, 17 enrollments).

## How the migrations were created
```powershell
dotnet ef migrations add InitialCreate
dotnet ef database update
```
`Database\Exercise1_RazorPages_InitialCreate.sql` and `Database\Exercise2_MVC_InitialCreate.sql` are the
idempotent scripts generated with `dotnet ef migrations script --idempotent`.

## Scaffolding
```powershell
dotnet aspnet-codegenerator razorpage -m Student -dc SchoolContext -udl -outDir Pages/Students --referenceScriptLibraries   # Razor Pages
dotnet aspnet-codegenerator controller -name StudentsController -m Student -dc SchoolContext --relativeFolderPath Controllers --useDefaultLayout --referenceScriptLibraries   # MVC
```
Create/Edit forms show foreign keys as drop-downs in the form `ID - Name`.
