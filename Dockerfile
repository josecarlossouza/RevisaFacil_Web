FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS base
WORKDIR /app
EXPOSE 80
EXPOSE 443

FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY ["RevisaFacilApi.csproj", "."]
RUN dotnet restore "./RevisaFacilApi.csproj"
COPY . .
RUN dotnet build "RevisaFacilApi.csproj" -c Release -o /app/build

FROM build AS publish
RUN dotnet publish "RevisaFacilApi.csproj" -c Release -o /app/publish

FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "RevisaFacilApi.dll"]