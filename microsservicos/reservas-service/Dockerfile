FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build

WORKDIR /app

COPY src/ReservasService/ReservasService.csproj src/ReservasService/

RUN dotnet restore src/ReservasService/ReservasService.csproj

COPY src ./src

RUN dotnet publish src/ReservasService/ReservasService.csproj -c Release -o /app/publish --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:10.0

WORKDIR /app

COPY --from=build /app/publish .

ENV ASPNETCORE_URLS=http://0.0.0.0:8083

EXPOSE 8083

ENTRYPOINT ["dotnet", "ReservasService.dll"]