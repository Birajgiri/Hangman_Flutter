/*
 * Custom Color Scheme for Flutter Hangman Game
 * 
 * COMPLETE REPLACEMENT of original tutorial colors
 * Original used basic Material colors - now using modern deep blue theme
 * Designed for minimal, professional aesthetic with excellent accessibility
 */

import 'package:flutter/material.dart';

/// Static color palette for consistent theming throughout the app
/// MAJOR ENHANCEMENT: Completely redesigned color scheme from tutorial
/// Focus on accessibility, modern design, and cohesive visual experience
class AppColor {
  /// Primary brand color - Deep indigo blue (#1a237e)
  /// Used for: main backgrounds, primary buttons, app bar
  /// CHANGE: More sophisticated than tutorial's basic blue
  static Color primaryColor = Color(0xFF1a237e);
  
  /// Darker variant of primary color for depth and shadows (#0d47a1)
  /// Used for: button pressed states, deep shadows, emphasis
  /// ENHANCEMENT: Added for better Material Design compliance
  static Color primaryColorDark = Color(0xFF0d47a1);
  
  /// Accent color for interactive elements - Cyan (#00acc1)
  /// Used for: selected letters, active states, highlights
  /// CHANGE: Bright contrast against deep blue theme
  static Color accentColor = Color(0xFF00acc1);
  
  /// Success feedback color - Material Green (#4caf50)
  /// Used for: correct guesses, win messages, positive states
  /// STANDARD: Universal success color for good UX
  static Color successColor = Color(0xFF4caf50);       
  
  /// Error feedback color - Material Red (#f44336)
  /// Used for: wrong guesses, loss messages, warnings
  /// STANDARD: Universal error color for clear feedback
  static Color errorColor = Color(0xFFf44336);        
  
  /// Warning/caution color - Material Orange (#ff9800)
  /// Used for: approaching loss state, caution messages
  /// ENHANCEMENT: Added for nuanced feedback system
  static Color warningColor = Color(0xFFff9800);        
  
  /// Card and container background - Dark blue-grey (#263238)
  /// Used for: game board, letter buttons, content containers
  /// ENHANCEMENT: Adds depth and structure to minimal design
  static Color cardBackground = Color(0xFF263238);      
  
  /// Primary text color - Pure white for maximum contrast
  /// Used for: main text, button labels, headings
  /// ACCESSIBILITY: Ensures readability on dark backgrounds
  static Color textPrimary = Colors.white;
  
  /// Secondary text color - Light blue-grey (#b0bec5)
  /// Used for: subtitles, hints, secondary information
  /// ENHANCEMENT: Softer text for hierarchy without sacrificing readability
  static Color textSecondary = Color(0xFFb0bec5);      
}
