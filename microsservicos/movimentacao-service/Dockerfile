FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build

WORKDIR /app

COPY src/MovimentacaoService/MovimentacaoService.csproj src/MovimentacaoService/

RUN dotnet restore src/MovimentacaoService/MovimentacaoService.csproj

COPY src ./src

RUN dotnet publish src/MovimentacaoService/MovimentacaoService.csproj -c Release -o /app/publish --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:10.0

WORKDIR /app

COPY --from=build /app/publish .

ENV ASPNETCORE_URLS=http://0.0.0.0:8084

EXPOSE 8084

ENTRYPOINT ["dotnet", "MovimentacaoService.dll"]