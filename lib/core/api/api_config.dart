import 'dart:async';
import 'package:locato/core/config/environment_config.dart';

// Stream to broadcast global auth events (like token expiration)
final authEventStreamController = StreamController<String>.broadcast();

// --- CONNECTION CONFIGURATION ---
// Refactored to use centralized EnvironmentConfig for production-ready Docker deployment.

// The active base URL for API calls. 
// In production, this usually points to the load balancer or reverse proxy.
String get activeGatewayUrl => EnvironmentConfig.apiUrl;




// Aliases for different service URLs if they ever diverge
String get active8080Url => activeGatewayUrl;
String get active8084Url => activeGatewayUrl;

// Base URL for QR codes and deep links (points to the web app domain, not backend API)
String get qrBaseUrl => EnvironmentConfig.webUrl;

// WebSocket host/URL
String get wsHostUrl => EnvironmentConfig.wsUrl;
String get wsHost => Uri.parse(EnvironmentConfig.wsUrl).host;
