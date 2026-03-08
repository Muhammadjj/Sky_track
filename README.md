# Weather Cycle *🌡️☁️

**Weather Cycle** is a user-friendly weather app designed to provide you with highly accurate and up-to-date weather information in the simplest way possible. With **Weather Cycle**, you can easily check the current temperature in your location for today and the next six days, allowing you to plan your activities accordingly. 

The app also offers **detailed hourly forecasts**, providing you with weather updates every three hours throughout the day. Say goodbye to complicated interfaces and overwhelming data—Weather Cycle focuses on delivering essential weather information, making it the go-to choice for anyone seeking a straightforward and reliable weather app.



<p align="center">
  <img src="https://github.com/Muhammadjj/Sky_track/blob/master/images/iPhone%2015%20Mockup%2C%20Perspective.png" alt="Image 1" width="300" height="400"/>
  <img src="https://github.com/Muhammadjj/Sky_track/blob/master/images/iPhone%2015%20Pro%20Max%20Mockup%2C%20Hourly%20Weather.png" alt="Image 2" width="250" height="400"/>
  <img src="https://github.com/Muhammadjj/Sky_track/blob/master/images/weather_multiple.png" alt="Image 3" width="250" height="400"/>
</p>


## Installation Instructions 💥

Before you start, you'll need to obtain API keys from the following services:

### Google Maps API Key:
1. Visit the [Google Cloud Console](https://console.cloud.google.com/).
2. Create a new project and enable the Google Maps API.
3. Generate an API key and restrict its usage as needed.
4. To integrate the map with your project, follow the **configuration steps** mentioned in the official documentation.

### Open-Meteo API:
- Go to the [Open-Meteo website](https://open-meteo.com/).
- No signup required as Open-Meteo API does not require an API key.
- Choose the desired endpoint from the [API Documentation](https://open-meteo.com/en/docs).

### News API Key:
1. Visit the [NewsAPI website](https://newsapi.org/).
2. Sign up for a free account and generate an API key.

> **Note:** Due to insufficient data availability, OpenWeather API is not used in this project. Instead, **Open-Meteo API** provides a variety of weather data options to choose from.

## Techniques Used 🔧

- **Minimum SDK Level:** 21
- **Compile SDK Version:** 34
- **Font Used:** Manrope
- **Architecture:** MVVM

### Libraries & Dependencies:
- **Dio**: A powerful and easy-to-use HTTP client for Flutter and Dart.
- **Permission Handler**: Manages permissions on both Android and iOS platforms.
- **Geolocator**: Provides access to device location services such as GPS and Network.
- **Dartz**: A functional programming library offering tools for handling immutable data, errors, and functional programming concepts.
- **Flutter Bloc**: A predictable state management library that implements the BLoC pattern in Flutter applications.
- **Get It**: A simple Service Locator for managing and accessing objects throughout the app.
- **Lottie**: Displays animations created with Lottie for enhanced UI experience.
- **Iconsax**: A collection of high-quality and customizable icons for Flutter projects.
- **Flutter Local Notifications**: Displays local notifications on Android and iOS devices.
- **Path Provider**: Retrieves commonly used file system locations like temporary and application-specific directories.
- **Equatable**: Simplifies value-based equality checks for Dart objects.
- **Flutter SVG**: Renders SVG files in Flutter applications.
- **Wakelock Plus**: Keeps the device screen awake to prevent sleep mode.
- **Google Maps Flutter**: Integrates Google Maps into the app with features like markers and polylines.
- **Hive Flutter**: A lightweight and fast NoSQL database for Flutter applications.

## Features & Functionalities 📚

### 1. Onboarding Screens 
- The app features **beautiful and attractive onboarding screens**.
- There are **three onboarding pages** displayed only when the app is opened for the first time.
- On subsequent launches, the user is directed **straight to the hourly location-based weather page**.
- An **animated button** with dynamic color-changing effects enhances user experience.

### 2. Weather Data Retrieval
- The app uses **Open-Meteo API** to fetch three types of weather data:
  - **Current Weather**
  - **Hourly Weather Forecasts**
  - **Daily Weather Forecasts**

### 3. Secure API Key Management 🔒
- Uses **.env files** to store API keys securely.
- Prevents exposure of sensitive API credentials for Google Maps and Open-Meteo API.
- **Make sure to add the .env file to your .gitignore** to keep your API keys private and secure in your version control system.

### 4. Offline Support via Hive Database 🔧
Weather Cycle is designed to provide a seamless user experience, even when an internet connection is unavailable.
Since the app primarily relies on **live data** from APIs, it ensures that users always receive the latest weather updates. 
However, to enhance reliability, a robust offline support system has been implemented using Hive Database.

**How It Works:**
Every time the app fetches weather data from the APIs, it **automatically** stores the latest retrieved information in local storage using Hive.
If the user loses **internet connectivity,** instead of showing an error, the app displays the last seen weather data stored in Hive.
This ensures that users can still access weather updates based on the last successful API request, providing a smooth and uninterrupted experience.
The **offline feature** is particularly useful when traveling, in low-network areas, or when switching between networks.
By implementing this smart caching mechanism, Weather Cycle ensures that users never feel disconnected, offering a reliable and user-friendly experience regardless of network availability. 🚀

## User-Friendly Interface ⭐
- The app features a **minimalistic and intuitive design**.
- Ensures **effortless navigation** and quick access to weather information.
- Enhanced **UX with animated elements and interactive widgets**.

## Dependencies
```yaml
wakelock_plus: ^1.2.10
hive_flutter: ^1.1.0
```

## Conclusion
Weather Cycle is a **modern, efficient, and user-friendly** weather app that ensures you have the latest weather updates at your fingertips. With its offline support, animated UI, and **real-time weather data**, this app provides a seamless experience for users worldwide. 

> **Enjoy a hassle-free and beautiful weather experience with Weather Cycle!**

