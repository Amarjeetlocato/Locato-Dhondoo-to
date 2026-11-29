import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TermsOfServicePage extends StatelessWidget {
  const TermsOfServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Terms of Service',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/explore');
            }
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.privacy_tip_outlined),
            tooltip: 'Privacy Policy',
            onPressed: () => context.push('/privacy'),
          ),
        ],
      ),
      body: SelectionArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Badge
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark ? Colors.blueGrey.shade800 : Colors.blueGrey.shade200,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.gavel_rounded, color: theme.colorScheme.primary, size: 24),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Dhondoo To — Terms of Service',
                                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Governed under the Laws of India',
                                style: TextStyle(fontSize: 12, color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    const Wrap(
                      spacing: 16,
                      runSpacing: 6,
                      children: [
                        Text('Effective Date: November 2026', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                        Text('Last Updated: November 30, 2026', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                        Text('Jurisdiction: Republic of India', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              _buildSection(
                title: '1. Introduction & Acceptance of Terms',
                content:
                    'Welcome to Dhondoo To ("Dhondoo To", "we", "us", or the "Platform"). Dhondoo To is a hyper-local discovery and digital marketplace platform operating in India, designed to connect local customers with nearby shops, stores, service providers, restaurants, pharmacies, grocery outlets, and businesses.\n\n'
                    'These Terms of Service ("Terms") constitute a legally binding agreement between you ("User", "Customer", or "Shopkeeper") and Dhondoo To. By downloading, registering, browsing, or using the Dhondoo To mobile application, website, or APIs, you expressly agree to abide by these Terms and our Privacy Policy.\n\n'
                    'If you do not agree to these Terms, you must immediately refrain from accessing or using the Platform.',
              ),

              _buildSection(
                title: '2. Intermediary Status & Regulatory Framework',
                content:
                    'Dhondoo To operates strictly as an "Intermediary" under Section 2(1)(w) and Section 79 of the Information Technology Act, 2000, read together with the Information Technology (Intermediary Guidelines and Digital Media Ethics Code) Rules, 2021 ("IT Rules 2021"), and as an electronic marketplace under the Consumer Protection (E-Commerce) Rules, 2020.\n\n'
                    '• Dhondoo To provides discovery, cataloguing, messaging, and operational tools to facilitate interactions between independent buyers and independent sellers.\n'
                    '• Dhondoo To is not the manufacturer, seller, owner, or supplier of the goods or services displayed by shopkeepers on the Platform.\n'
                    '• All contracts of sale, pricing, warranty, fulfillment, quality guarantees, and customer satisfaction are strictly between the Customer and the respective Shopkeeper.',
              ),

              _buildSection(
                title: '3. Platform Features & Operational Scope',
                content:
                    'The Platform incorporates modern hyper-local technology designed specifically for Indian regional markets:\n\n'
                    '• Location-Based Discovery: Automated nearby business search utilizing device GPS coordinates and customizable radius filters (1km, 2km, 3km, 5km, 10km, up to 100km progressive fallback), as well as manual Area and Pincode pinpoints.\n'
                    '• Shopkeeper Profiles & Stores: Business hours (opening and closing times), business categories, address, contact numbers, and order availability settings (Auto-Mode vs. Manual Acceptance).\n'
                    '• Product & Service Catalogues: Multi-image product showcases, descriptions, prices displayed in Indian Rupees (INR / ₹), and real-time stock status (Available, Low Stock, Out of Stock).\n'
                    '• Promotional Reels & Shorts: Video upload feature allowing shopkeepers to promote authentic products, services, and storefront highlights.\n'
                    '• Real-Time Chat & Orders: Direct customer-to-merchant chat powered by real-time messaging for inquiries, product details, and order coordination.\n'
                    '• Digital Receipts: In-app receipt creation allowing merchants to provide order breakdowns and customer transaction receipts.\n'
                    '• Premise Video Verification: Multi-tier business verification allowing shopkeepers to submit physical shop videos and documentation to receive official verification badges.',
              ),

              _buildSection(
                title: '4. Direct Payments & 0% Marketplace Commission',
                content:
                    'Dhondoo To empowers local Indian merchants through transparent peer-to-peer commerce:\n\n'
                    '• Direct UPI & QR Payments: Shopkeepers display their own UPI IDs and payment QR codes (supporting Google Pay, PhonePe, Paytm, BHIM, and bank apps). Customers pay shopkeepers directly.\n'
                    '• 0% Commission on Direct Orders: Dhondoo To does not deduct percentage commissions from customer orders paid directly to shopkeepers.\n'
                    '• Shopkeeper Subscriptions: Dhondoo To monetizes solely through transparent, optional premium subscriptions and verification tiers processed via RBI-authorized payment aggregators (e.g., Razorpay).\n'
                    '• Financial Responsibility: Dhondoo To does not collect, hold, or escrow funds for customer orders. Customers must verify payment details before sending money, and shopkeepers must verify payment receipt before handing over goods.',
              ),

              _buildSection(
                title: '5. Account Registration & User Obligations',
                content:
                    '• Eligibility: You must be at least 18 years old or possess legal contractual capacity under the Indian Contract Act, 1872 to create an account.\n'
                    '• Accuracy: Users must register with valid credentials (full name, phone number, and email address verified via OTP). Impersonation, fake profiles, and unauthorized phone numbers are strictly prohibited.\n'
                    '• Security: You are solely responsible for safeguarding your login credentials. Notify us immediately at support@dhondooto.com if you suspect unauthorized access.',
              ),

              _buildSection(
                title: '6. Shopkeeper Responsibilities & Statutory Compliance',
                content:
                    'Every shopkeeper listing a business on Dhondoo To warrants that:\n\n'
                    '• They hold all mandatory statutory licenses, registrations, FSSAI permits (for food establishments), and drug licenses (for pharmacies) required under Indian law.\n'
                    '• All prices, images, descriptions, and stock statuses displayed represent genuine, authentic items.\n'
                    '• They are solely responsible for statutory taxes (GST, local trade licenses) and for issuing lawful tax invoices when required.\n'
                    '• They will honor accepted orders and handle cancellations, returns, and refunds in accordance with their disclosed store policy and the Consumer Protection Act, 2019.',
              ),

              _buildSection(
                title: '7. Prohibited Products, Services & Content',
                content:
                    'In compliance with Rule 3(1)(b) of the IT Rules 2021 and applicable Indian laws, the following are strictly prohibited on Dhondoo To:\n\n'
                    '• Illicit narcotics, psychotropic substances, or contraband under the NDPS Act, 1985.\n'
                    '• Prescription drugs sold without prescription or medicines not conforming to the Drugs and Cosmetics Act, 1940.\n'
                    '• Firearms, ammunition, explosives, hazardous chemicals, or weapons prohibited under the Arms Act, 1959.\n'
                    '• Counterfeit items, pirated media, or goods infringing third-party intellectual property or trademarks.\n'
                    '• Obscene, pornographic, sexually explicit, defamatory, or pedophilic content.\n'
                    '• E-cigarettes, vape devices, and unapproved nicotine products under the PECA Act, 2019.\n'
                    '• Alcohol or liquor listings that violate state excise laws or lack statutory retail permits.\n'
                    '• Stolen goods, betting/gambling services, fraudulent schemes, or fake government identity documents.\n\n'
                    'Dhondoo To reserves the right to immediately remove non-compliant listings, suspend offending accounts, and report violations to law enforcement authorities without prior notice.',
              ),

              _buildSection(
                title: '8. Content Moderation & Abuse Reporting',
                content:
                    'Users may report shops, reels, reviews, or messages via the in-app "Report" button. Our moderation team reviews reports within 24 to 36 hours. Dhondoo To reserves the right to disable access, remove media, revoke verification badges, or terminate accounts that breach community guidelines or public order.',
              ),

              _buildSection(
                title: '9. Business Verification Disclaimer',
                content:
                    'A verification badge on Dhondoo To confirms that the shopkeeper has completed our identity and physical premise review. However, verification does not constitute an absolute warranty or endorsement by Dhondoo To regarding the future performance, financial solvency, or product quality of the merchant.',
              ),

              _buildSection(
                title: '10. Limitation of Liability',
                content:
                    'To the maximum extent permitted under applicable Indian law, Dhondoo To shall not be liable for any indirect, punitive, or consequential damages resulting from:\n\n'
                    '• Direct commercial disputes or fulfillment failures between customers and shopkeepers;\n'
                    '• Unverified payments sent to incorrect merchant UPI IDs;\n'
                    '• Temporary service downtime, GPS signal variance, or third-party telecom interruptions;\n'
                    '• Acts of God, governmental restrictions, or force majeure events.',
              ),

              _buildSection(
                title: '11. Grievance Redressal Mechanism (Rule 3(2) IT Rules 2021)',
                content:
                    'In compliance with the Information Technology (Intermediary Guidelines and Digital Media Ethics Code) Rules, 2021 and Consumer Protection (E-Commerce) Rules, 2020, our designated Grievance Officer is:\n\n'
                    'Designation: Grievance Officer, Dhondoo To\n'
                    'Platform: Dhondoo To (WhoAmI Technologies)\n'
                    'Email: grievance@dhondooto.com / support@dhondooto.com\n'
                    'Response Timeline: Acknowledgment within 24 hours; resolution within 15 days.\n'
                    'Jurisdiction: New Delhi / National Capital Region, India.',
              ),

              _buildSection(
                title: '12. Governing Law & Dispute Resolution',
                content:
                    'These Terms of Service are governed by and construed in accordance with the substantive laws of the Republic of India. Any legal dispute, claim, or controversy arising out of or relating to these Terms shall be subject to the exclusive jurisdiction of the competent courts in India.',
              ),

              const SizedBox(height: 20),

              // Bottom Navigation Actions
              Center(
                child: Column(
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => context.push('/privacy'),
                      icon: const Icon(Icons.privacy_tip_rounded, size: 18),
                      label: const Text('Read Privacy Policy'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '© 2026 Dhondoo To. All Rights Reserved.',
                      style: TextStyle(fontSize: 11, color: isDark ? Colors.grey.shade400 : Colors.grey.shade600),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(
              fontSize: 13,
              height: 1.55,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
