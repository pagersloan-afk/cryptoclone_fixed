import 'package:flutter/material.dart';

/// ---------------------------------------------------------------------------
/// InvestmentPlan Model
/// ---------------------------------------------------------------------------
/// This model defines the structure of an investment plan shown in the
/// Investments Overview Screen. These plans DO NOT depend on Firestore.
/// They are static offerings that investors can choose from.
///
/// When the investor taps "Invest Now", the selected plan is passed into
/// InvestmentCreationScreen, which writes the final investment document
/// (with planAPY) into Firestore.
/// ---------------------------------------------------------------------------

class InvestmentPlan {
  final String id;
  final String name;
  final String category;
  final double planAPY; // Annual yield for this plan
  final String riskLevel;
  final int durationMonths;
  final double minAmount;
  final String description;
  final IconData icon;

  const InvestmentPlan({
    required this.id,
    required this.name,
    required this.category,
    required this.planAPY,
    required this.riskLevel,
    required this.durationMonths,
    required this.minAmount,
    required this.description,
    required this.icon,
  });
}

/// ---------------------------------------------------------------------------
/// All 9 Investment Plans (GiftPay + IGEG Vault Standard Plans)
/// ---------------------------------------------------------------------------
/// These plans appear in the Investments Overview Screen.
/// They are static and safe for all users, even if Firestore has no
/// Investments collection yet.
/// ---------------------------------------------------------------------------

class InvestmentPlans {
  static const List<InvestmentPlan> all = [
    /// 1. Consumer Loans
    InvestmentPlan(
      id: "consumer_loans",
      name: "Consumer Loans",
      category: "Loans",
      planAPY: 14.5,
      riskLevel: "Medium",
      durationMonths: 12,
      minAmount: 1000,
      description:
          "Earn stable returns by funding short-term consumer credit. "
          "Backed by diversified borrowers with strong repayment history.",
      icon: Icons.account_balance_wallet,
    ),

    /// 2. SME Loans
    InvestmentPlan(
      id: "sme_loans",
      name: "SME Loans",
      category: "Business",
      planAPY: 18.2,
      riskLevel: "Medium-High",
      durationMonths: 18,
      minAmount: 2500,
      description:
          "Support small and medium enterprises while earning higher yields. "
          "Ideal for investors seeking strong growth potential.",
      icon: Icons.storefront,
    ),

    /// 3. Real Estate
    InvestmentPlan(
      id: "real_estate",
      name: "Real Estate",
      category: "Property",
      planAPY: 12.0,
      riskLevel: "Low-Medium",
      durationMonths: 24,
      minAmount: 5000,
      description:
          "Invest in income-generating real estate projects with stable "
          "long-term returns and asset-backed security.",
      icon: Icons.location_city,
    ),

    /// 4. Renewable Energy
    InvestmentPlan(
      id: "renewable_energy",
      name: "Renewable Energy",
      category: "Energy",
      planAPY: 16.0,
      riskLevel: "Medium",
      durationMonths: 20,
      minAmount: 3000,
      description:
          "Participate in clean energy projects such as solar and wind farms. "
          "Strong long-term demand and government-backed incentives.",
      icon: Icons.bolt,
    ),

    /// 5. Short-Term Yield
    InvestmentPlan(
      id: "short_term_yield",
      name: "Short-Term Yield",
      category: "Yield",
      planAPY: 10.0,
      riskLevel: "Low",
      durationMonths: 6,
      minAmount: 500,
      description:
          "Perfect for investors seeking quick returns with minimal risk. "
          "Short-duration, high-liquidity investment cycles.",
      icon: Icons.trending_up,
    ),

    /// 6. Mutual Funds
    InvestmentPlan(
      id: "mutual_funds",
      name: "Mutual Funds",
      category: "Market",
      planAPY: 11.5,
      riskLevel: "Medium",
      durationMonths: 12,
      minAmount: 1000,
      description:
          "Professionally managed portfolios diversified across stocks, "
          "bonds, and money market instruments.",
      icon: Icons.pie_chart,
    ),

    /// 7. Index Funds
    InvestmentPlan(
      id: "index_funds",
      name: "Index Funds",
      category: "Market",
      planAPY: 9.8,
      riskLevel: "Low-Medium",
      durationMonths: 12,
      minAmount: 1000,
      description:
          "Track major market indices with low fees and broad diversification. "
          "Ideal for long-term passive investors.",
      icon: Icons.show_chart,
    ),

    /// 8. Treasury Bills
    InvestmentPlan(
      id: "treasury_bills",
      name: "Treasury Bills",
      category: "Government",
      planAPY: 7.5,
      riskLevel: "Low",
      durationMonths: 3,
      minAmount: 500,
      description:
          "Government-backed short-term securities offering guaranteed returns "
          "and near-zero default risk.",
      icon: Icons.security,
    ),

    /// 9. Corporate Bonds
    InvestmentPlan(
      id: "corporate_bonds",
      name: "Corporate Bonds",
      category: "Fixed Income",
      planAPY: 13.0,
      riskLevel: "Medium",
      durationMonths: 24,
      minAmount: 2000,
      description:
          "Earn predictable interest payments by investing in high-grade "
          "corporate debt instruments.",
      icon: Icons.business_center,
    ),
  ];
}
