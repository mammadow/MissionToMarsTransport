# Stage 1: Build the app
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# Copy solution and project files
COPY MissionToMarsTransport.sln ./
COPY MissionToMarsTransport/*.csproj ./MissionToMarsTransport/

# Restore NuGet packages
RUN dotnet restore MissionToMarsTransport.sln

# Copy all remaining source files
COPY . .

# Build and publish the app
WORKDIR /src/MissionToMarsTransport
RUN dotnet publish -c Release -o /app/publish

# Stage 2: Run the app
FROM mcr.microsoft.com/dotnet/aspnet:6.0 AS runtime
WORKDIR /app

COPY --from=build /app/publish .

# Required for Railway to map to the correct port
ENV ASPNETCORE_URLS=http://+:80
EXPOSE 80

ENTRYPOINT ["dotnet", "MissionToMarsTransport.dll"]
