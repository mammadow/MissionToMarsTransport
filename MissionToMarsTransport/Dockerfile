# 1) Use the official .NET SDK to build
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /app

# 2) Copy only the solution and project files first (caching)
COPY MissionToMarsTransport.sln ./
COPY MissionToMarsTransport/MissionToMarsTransport.csproj ./MissionToMarsTransport/

# 3) Restore nuget packages for the project
RUN dotnet restore MissionToMarsTransport/MissionToMarsTransport.csproj

# 4) Copy the rest of your code
COPY . .

# 5) Build & publish the app to /app/publish
WORKDIR /app/MissionToMarsTransport
RUN dotnet publish -c Release -o /app/publish

# 6) Runtime image
FROM mcr.microsoft.com/dotnet/aspnet:6.0 AS runtime
WORKDIR /app

# 7) Copy published output
COPY --from=build /app/publish ./

# 8) Tell ASP.NET to listen on port 80
ENV ASPNETCORE_URLS=http://+:80
EXPOSE 80

# 9) Run the app
ENTRYPOINT ["dotnet", "MissionToMarsTransport.dll"]
