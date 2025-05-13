# Stage 1: Build with .NET 8 SDK
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /app

# Copy sln and csproj for restore caching
COPY MissionToMarsTransport.sln ./
COPY MissionToMarsTransport/*.csproj ./MissionToMarsTransport/
RUN dotnet restore MissionToMarsTransport/MissionToMarsTransport.csproj

# Copy the rest and publish
COPY . .
WORKDIR /app/MissionToMarsTransport
RUN dotnet publish -c Release -o out

# Stage 2: Runtime on .NET 8
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS runtime
WORKDIR /app
COPY --from=build /app/MissionToMarsTransport/out ./

# Listen on port 80
ENV ASPNETCORE_URLS=http://+:80
EXPOSE 80

ENTRYPOINT ["dotnet", "MissionToMarsTransport.dll"]
