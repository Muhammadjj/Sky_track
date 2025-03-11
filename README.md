# Weather Cycle 🌤️

**Clima** is a user-friendly weather app designed to provide almost accurate and up-to-date weather information in the simplest way possible. With **Weather Cycle**, you can easily check the current temperature for your location, including forecasts for today and the next six days. This allows you to plan your activities accordingly. 

The app also offers detailed **hourly forecasts**, updating every three hours throughout the day. Say goodbye to complicated interfaces and overwhelming data—Weather Cycle focuses on delivering essential weather information, making it the go-to choice for anyone seeking a **straightforward and reliable** weather app.

---

## Installation Instructions 💣

Before you start, you'll need to obtain API keys from the following services:

### **Google Maps API Key**
1. Visit the **Google Cloud Console**.
2. Create a **new project** and enable the **Google Maps API**.
3. Generate an API key and restrict its usage as needed.
4. To integrate Google Maps into your project, follow the necessary **configuration steps**.

### **Open-Meteo API**
1. Visit the **Open-Meteo** website.
2. No sign-up is required as this API does **not** require an API key.
3. Check the **documentation** to find the appropriate endpoint for your needs.

### **News API Key**
1. Go to the **NewsAPI** website.
2. Sign up for a **free account** and generate an API key.

>  Open-Meteo API offers **better data options**.

---

## Dependencies 📦
The app utilizes the following Flutter dependencies for various functionalities:

```yaml
cupertino_icons: ^1.0.8

# Location handling (Permissions, Geocoordinates, Current Position)
geolocator: ^13.0.2
geocoding: ^3.0.0

# Google Maps integration
google_maps_flutter: ^2.10.0

# Lottie Animation Support
lottie: ^3.3.1

# Responsive UI for different screen sizes
flutter_screenutil: ^5.9.3

# Logger for better debugging
logger: ^2.5.0

# Auto resizing text for different screen sizes
auto_size_text: ^3.0.0

# State management
flutter_bloc: ^9.0.0
bloc: ^9.0.0
provider: ^6.1.2

# Equatable for easy object comparison
equatable: ^2.0.7

# Functional programming in Dart
fpdart: ^1.1.1

# Beautiful and modern icons
iconsax: ^0.0.8

# HTTP requests handling
dio: ^5.7.0

# Internationalization and localization
intl: ^0.20.2

# Dependency Injection
get_it: ^8.0.3

# Using SVG images in Flutter
flutter_svg: ^2.0.17

# Launch URLs (Web pages, YouTube videos, etc.)
url_launcher: ^6.3.1

# Environment variables management
flutter_dotenv: ^5.2.1

# Prevent screen from sleeping
wakelock_plus: ^1.2.10

# Firebase Setup
firebase_core: ^3.11.0

# Local notifications handling
flutter_local_notifications: ^18.0.1

# Application settings management
app_settings: ^5.2.0

# Smooth onboarding page indicators
smooth_page_indicator: ^1.2.0+3

# Local storage for small data
shared_preferences: ^2.5.2

# Convert image to bytes
image: ^4.5.2

# Internet connectivity check
connectivity_plus: ^6.1.3

# Local database storage
hive: ^2.2.3
hive_flutter: ^1.1.0
```

---

## Features 🚀

### **1. Onboarding Screens** 🏁
- A beautifully designed onboarding experience with **three pages**.
- The onboarding screens are **only shown the first time** the app is opened.
- Uses **animated buttons** that change colors dynamically.

### **2. Weather Data Fetching** ☁️
- Utilizes **Open-Meteo API** to fetch three types of weather data:
  - **Current Weather**
  - **Hourly Weather Forecast**
  - **Daily Weather Forecast**

### **3. Secure API Keys Management** 🔐
- Uses `.env` files to **secure API keys**.
- Hides sensitive API credentials for **Google APIs and Open-Meteo** API.

### **4. Offline Data Storage** 🗄️
- The app primarily relies on **real-time API calls** for weather updates.
- However, it uses the **Hive Database** to store the **last seen weather data**.
- This ensures that **even without internet access**, users can still view the **last fetched weather data**.

---

## Why Use Weather Cycle? 🌍
✅ Simple and **user-friendly** interface.
✅ **Accurate** and **detailed** weather updates.
✅ **Offline mode** using Hive database storage.
✅ **Secure** API key management with `.env`.
✅ **Beautiful animations** and smooth UI transitions.

---

## Conclusion 🎯
Weather Cycle is designed to be an **efficient and reliable** weather app. It brings an intuitive experience to users by focusing on **clarity and simplicity** while providing essential weather details. Whether you're planning your day or just checking the temperature, Weather Cycle ensures that you have access to the most relevant and **real-time weather data**. 🚀

**Happy Coding! 💻🌦️**
