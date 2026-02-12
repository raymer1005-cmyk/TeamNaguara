# Stage 1: Build
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /app
COPY . .
# Si no tienes .csproj, omite restore/build/publish
# RUN dotnet restore TeamNaGuara.csproj
# RUN dotnet build TeamNaGuara.csproj -c Release
# RUN dotnet publish TeamNaGuara.csproj -c Release -o out

# Stage 2: Runtime
FROM mcr.microsoft.com/dotnet/aspnet:9.0
WORKDIR /app
COPY . . 
# Cambia el comando de inicio si tu proyecto es un exe o dll
ENTRYPOINT ["dotnet", "TeamNaGuara.dll"]
