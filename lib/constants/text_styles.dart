import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:expense_tracker/constants/app_colors.dart';

class AppTextStyles {
  static TextStyle get appBarTitle => GoogleFonts.dmSerifDisplay(
    fontSize: 30,
    color: AppColors.inverse,
    fontWeight: FontWeight.w700,
  );

  static TextStyle get pageTitle => GoogleFonts.dmSerifDisplay(
    fontSize: 40,
    fontWeight: FontWeight.bold,
    color: AppColors.inverse.withOpacity(0.99)
  );

  static TextStyle get sectionTitle => GoogleFonts.dmSerifDisplay(
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );

  // Body text
  static TextStyle get bodyLarge => GoogleFonts.dmSans(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static TextStyle get bodyMedium => GoogleFonts.dmSans(
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );

  static TextStyle get bodySmall => GoogleFonts.dmSans(
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );

  // Expense-specific styles
  static TextStyle get expenseTitle => GoogleFonts.dmSans(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static TextStyle get expenseAmount => GoogleFonts.dmSans(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static TextStyle get categoryLabel => GoogleFonts.dmSans(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: Colors.grey[600],
  );

  // Button text
  static TextStyle get buttonText => GoogleFonts.dmSans(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.inverse,
  );

  // Card text
  static TextStyle get cardTitle => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: Colors.grey[700],
  );

  static TextStyle get cardValue => GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );
}