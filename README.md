# 🚀 Mission to Mars Transport

A futuristic web application showcasing the Mars colonization transportation and logistics system. This ASP.NET Core Razor Pages application provides an interactive interface for exploring Mars surface transportation networks, logistics management, and mission command systems.

## Features

### 🏠 Home Page
- Mars mission countdown timer
- Quick navigation to key features
- Futuristic space-themed design

### 🚇 Transportation Network
- Interactive Mars surface transportation map
- Autonomous maglev pod tracking
- Real-time colony hub information
- Visual representation of transport routes between:
  - Base Alpha (Main Colony Hub)
  - Mining Site Zeta (Raw Material Center)
  - Hydroponic Dome (Food Production)
  - Landing Pad ECHO (Freight Station)

### 📦 Logistics Control Center
- Cargo tracking system with Earth-to-Mars transit visualization
- Resource inventory dashboard (Oxygen, Water, Food, Toolkits)
- Satellite ping system for communications
- Supply drop request form for colonists
- Logistics flow timeline

### 🧠 Mission Command AI
- Interactive AI assistant for mission operations
- Real-time Mars atmospheric reports
- Life support systems monitoring
- Weather and radiation alerts

### 🚀 Mars Transit Hub
- 3D visualization of Hyperloop transport pods
- Real-time dashboard with:
  - Active alerts for rovers and dust storms
  - System health gauges (Energy, O₂ levels)
  - Recent activity logs
- Interactive 3D model viewer using Google Model Viewer

## Technology Stack

- **Framework**: ASP.NET Core 8.0
- **UI**: Razor Pages
- **3D Rendering**: Google Model Viewer (for GLB/GLTF models)
- **Styling**: Custom CSS with space-themed design
- **Font**: Orbitron (Google Fonts)
- **Dependencies**: Cohere SDK (v1.0.0)

## Prerequisites

- [.NET 8.0 SDK](https://dotnet.microsoft.com/download/dotnet/8.0) or later
- A modern web browser with WebGL support (for 3D models)

## Getting Started

### Clone the Repository

```bash
git clone https://github.com/mammadow/MissionToMarsTransport.git
cd MissionToMarsTransport
```

### Build the Project

```bash
dotnet build
```

### Run the Application

```bash
cd MissionToMarsTransport
dotnet run
```

The application will start and be available at:
- HTTP: `http://localhost:5000`
- HTTPS: `https://localhost:5001`

### Using Docker

You can also run the application using Docker:

```bash
# Build the Docker image
docker build -t mission-to-mars .

# Run the container
docker run -p 8080:80 mission-to-mars
```

The application will be available at `http://localhost:8080`

## Project Structure

```
MissionToMarsTransport/
├── MissionToMarsTransport/          # Main application directory
│   ├── Pages/                       # Razor Pages
│   │   ├── Index.cshtml            # Home page
│   │   ├── Transportation.cshtml   # Transport network page
│   │   ├── Logistics.cshtml        # Logistics control page
│   │   ├── CommandCenter.cshtml    # AI command interface
│   │   ├── MarsTransitHub.cshtml   # Transit hub with 3D viewer
│   │   └── Shared/                 # Shared layout and components
│   ├── wwwroot/                    # Static files
│   │   ├── css/                    # Stylesheets
│   │   ├── js/                     # JavaScript files
│   │   ├── images/                 # Image assets
│   │   └── models/                 # 3D models (GLB/GLTF)
│   ├── Program.cs                  # Application entry point
│   └── MissionToMarsTransport.csproj
├── Dockerfile                       # Docker configuration
└── MissionToMarsTransport.sln      # Visual Studio solution file
```

## 3D Models

The application includes 3D models of Mars transport vehicles in both GLB and GLTF formats:
- `hyperloop-draco.glb` - Compressed binary format (6.4 MB)
- `hyperloop-draco.gltf` - Text-based format (8.7 MB)

These models are served with proper MIME types configured in `Program.cs`:
- `.glb` → `model/gltf-binary`
- `.gltf` → `model/gltf+json`

## Development

### Configuration

Application settings can be modified in:
- `appsettings.json` - Production settings
- `appsettings.Development.json` - Development-specific settings

### Adding New Pages

1. Create a new `.cshtml` file in the `Pages` directory
2. Create a corresponding `.cshtml.cs` file with the page model
3. Add navigation links in `Pages/Shared/_Layout.cshtml`

### Styling

The main stylesheet is located at `wwwroot/css/site.css` and includes:
- Space-themed color schemes
- Responsive design
- Custom animations for transport pods and UI elements
- Futuristic effects and gradients

## Features in Detail

### Interactive Transport Map
The transportation page features an animated map showing autonomous pods moving between different Mars colonies. Hover over nodes to see detailed information about each location.

### Resource Management
The logistics page provides real-time visualization of resource levels and cargo tracking from Earth to Mars.

### AI Assistant
The Command Center includes a simulated AI that provides mission-critical information and responds to queries about life support, weather, and operations.

### 3D Visualization
The Transit Hub uses Google's Model Viewer to display interactive 3D models of transport vehicles that can be rotated and examined in detail.

## Browser Support

- Chrome 90+
- Firefox 88+
- Safari 14+
- Edge 90+

## Contributing

Contributions are welcome! Please feel free to submit pull requests or open issues for bugs and feature requests.

## License

This project is provided as-is for educational and demonstration purposes.

## Acknowledgments

- Mars imagery and designs are for demonstration purposes
- 3D models are included for visualization
- Google Model Viewer for 3D rendering capabilities

## Contact

For questions or feedback, please open an issue on the GitHub repository.

---

**🚀 Ready to explore the Red Planet? Launch the application and start your Mars mission today!**
