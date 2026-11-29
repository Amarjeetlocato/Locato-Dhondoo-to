import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Privacy Policy',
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
            icon: const Icon(Icons.gavel_outlined),
            tooltip: 'Terms of Service',
            onPressed: () => context.push('/terms'),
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
                            color: Colors.green.withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.privacy_tip_rounded, color: Colors.green, size: 24),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Dhondoo To — Privacy Policy',
                                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Digital Personal Data Protection Act, 2023 (DPDPA) Compliant',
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
                title: '1. Introduction & Scope',
                content:
                    'Dhondoo To ("Dhondoo To", "we", "our", "us", or the "Platform") is committed to respecting your privacy and protecting your personal data. This Privacy Policy details how we collect, process, store, disclose, and safeguard your information when you access or use the Dhondoo To mobile application, website, and associated digital services.\n\n'
                    'This policy applies to all users of the Platform, including visiting guests, registered customers ("Customers"), and registered business operators ("Shopkeepers" or "Merchants").',
              ),

              _buildSection(
                title: '2. Statutory Compliance & Legal Framework',
                content:
                    'This Privacy Policy is formulated and enforced in strict compliance with applicable Indian data protection and cyber legislation:\n\n'
                    '• Digital Personal Data Protection Act, 2023 ("DPDPA 2023") as a Data Fiduciary;\n'
                    '• Information Technology Act, 2000 (Section 43A, Section 72A, Section 79);\n'
                    '• Information Technology (Reasonable Security Practices and Procedures and Sensitive Personal Data or Information) Rules, 2011 ("SPDI Rules");\n'
                    '• Information Technology (Intermediary Guidelines and Digital Media Ethics Code) Rules, 2021 ("IT Rules 2021");\n'
                    '• Consumer Protection (E-Commerce) Rules, 2020.',
              ),

              _buildSection(
                title: '3. Information We Collect',
                content:
                    'We collect personal and technical information strictly necessary to provide hyper-local discovery and commerce functionality:\n\n'
                    '3.1 Account & Authentication Data:\n'
                    '• Full name, email address, mobile phone number, profile photo, and password credentials (stored as salted cryptographic hashes).\n'
                    '• If signing in via Google, we receive your name, verified email, and profile avatar as authorized by your Google account. We never access your Google account password.\n\n'
                    '3.2 Geographic & Location Data (Essential Core Feature):\n'
                    '• Precise GPS coordinates (latitude and longitude) and coarse network location when authorized by device permissions.\n'
                    '• Manually entered locations (state, city, area name, pincode).\n'
                    '• Purpose: Location data is essential to power our progressive radius discovery engine (1km, 2km, 3km, 5km, 10km, expanding up to 100km when local results are scarce), displaying nearby stores, promotional reels, and services. You may modify location permissions in device settings anytime.\n\n'
                    '3.3 Shopkeeper Business Information:\n'
                    '• Business/shop name, registered trade address, GPS store coordinates, business categories, contact numbers, operational hours (opening/closing times), storefront logos, and UPI payment details.\n\n'
                    '3.4 Products, Services, & Video Media:\n'
                    '• Product names, descriptions, categories, prices in INR (₹), stock status (In Stock, Low Stock, Out of Stock), and product photographs.\n'
                    '• Video reels uploaded by shopkeepers showcasing authentic products, store premise, and services.\n\n'
                    '3.5 Premise Verification Documents & Videos:\n'
                    '• Physical premise walkthrough videos, shop signboard footage, and government-issued business registrations (GSTIN, trade license, FSSAI registration) submitted for official verification badges.\n\n'
                    '3.6 Real-Time Chat & Communications:\n'
                    '• Text messages, media attachments, timestamps, and conversation metadata transmitted through the in-app chat system to coordinate orders and customer inquiries.\n\n'
                    '3.7 Digital Receipts & Orders:\n'
                    '• Order itemization, quantities, total billing amounts, timestamps, customer delivery preferences, and digital receipts generated by shopkeepers.\n\n'
                    '3.8 Device, Diagnostics, & Technical Telemetry:\n'
                    '• Device hardware model, operating system version, IP address, network carrier, application version, crash logs, and performance metrics.',
              ),

              _buildSection(
                title: '4. Lawful Grounds & Purpose of Processing',
                content:
                    'Under Section 4 and Section 6 of the DPDPA 2023, we process personal data strictly under lawful grounds:\n\n'
                    '• Consent: Freely given, specific, informed, and unambiguous consent obtained upon account registration or permission prompts;\n'
                    '• Contract Performance: Fulfilling in-app discovery, communication, and order coordination requested by the user;\n'
                    '• Legal Obligation: Complying with Indian statutory mandates, tax recording, law enforcement directives, and prevention of fraudulent activities;\n'
                    '• Purpose Limitation: We never repurpose collected personal data for unrelated commercial activities without explicit prior consent.',
              ),

              _buildSection(
                title: '5. Publicly Visible Information',
                content:
                    'To facilitate local trade, certain business information submitted by shopkeepers is made publicly visible on the Platform:\n\n'
                    '• Shop name, business category, physical address, business hours, and phone number;\n'
                    '• Published products, services, prices, and promotional reels;\n'
                    '• Merchant UPI QR code / UPI ID displayed for direct customer payments;\n'
                    '• Approved premise verification badge and approved storefront video preview;\n'
                    '• Customer ratings and public shop reviews.\n\n'
                    'Personal customer information (such as private chat history, phone number, and physical delivery address) is never published publicly and is disclosed to a merchant only when you initiate an inquiry or order.',
              ),

              _buildSection(
                title: '6. Direct Payments & Financial Information',
                content:
                    'Dhondoo To operates under a zero-commission direct commerce model:\n\n'
                    '• Direct Peer-to-Peer Payments: For in-store or delivery orders, payments are transacted directly between the Customer and the Shopkeeper using merchant UPI QR codes or cash. Dhondoo To does not collect, process, or hold customer bank accounts, debit/credit card numbers, or UPI PINs.\n'
                    '• Merchant Subscriptions: Shopkeepers purchasing premium feature tiers or verification services pay Dhondoo To through RBI-authorized, PCI-DSS Level 1 compliant payment gateways (such as Razorpay). Sensitive card and net banking data are handled directly by the certified payment gateway; Dhondoo To only stores non-sensitive transaction reference IDs, status, and invoices.',
              ),

              _buildSection(
                title: '7. Data Sharing & Third-Party Processors',
                content:
                    'We never sell, rent, or trade your personal data to third parties for monetary gain. We share data only with authorized processors under strict confidentiality contracts:\n\n'
                    '• Cloud Infrastructure & Storage: Cloudflare R2 and Cloudinary for secure high-speed media delivery, image optimization, and encrypted cloud storage;\n'
                    '• Push Notifications: Google Firebase Cloud Messaging (FCM) to deliver order updates, chat alerts, and security notifications;\n'
                    '• Payment Aggregators: Razorpay Software Private Limited for processing merchant subscription fees;\n'
                    '• Law Enforcement & Statutory Authorities: We may disclose information where required by an order under Section 69 or Section 91 of the Code of Criminal Procedure, 1973, or applicable judicial directives in India.',
              ),

              _buildSection(
                title: '8. Data Retention & Account Deletion (Right to Erasure)',
                content:
                    'We retain personal information only for as long as necessary to fulfill the purposes outlined in this policy or as required by statutory retention periods:\n\n'
                    '• Active Accounts: Personal data is retained while your account remains active.\n'
                    '• Account Deletion: Users can delete their account at any time directly through the app (Account Page → Settings → Delete Account) or by emailing privacy@dhondooto.com.\n'
                    '• Erasure Timeline: Upon account deletion, personal profile data, chat history, and uploaded media are permanently purged from active production databases within 30 days, except records strictly required for taxation, dispute resolution, or fraud prevention compliance under Indian law.',
              ),

              _buildSection(
                title: '9. Rights of Data Principals (Under DPDPA 2023)',
                content:
                    'Under Chapter III of the Digital Personal Data Protection Act, 2023, you possess the following rights regarding your personal data:\n\n'
                    '• Right to Access: You may request a summary of personal data processed by Dhondoo To;\n'
                    '• Right to Correction & Updating: You may update or correct inaccurate or incomplete profile data directly in the app or via support;\n'
                    '• Right to Erasure / Deletion: You may request complete erasure of your personal data;\n'
                    '• Right to Grievance Redressal: You have the right to register privacy-related grievances with our designated Grievance Officer;\n'
                    '• Right to Nominate: You may nominate any individual to exercise your data privacy rights in the event of death or incapacity.\n\n'
                    'To exercise any of these statutory rights, please submit a request to privacy@dhondooto.com.',
              ),

              _buildSection(
                title: '10. Data Security Safeguards',
                content:
                    'We enforce industry-standard administrative, physical, and technical safeguards to protect your personal data from unauthorized access, breach, alteration, or loss:\n\n'
                    '• Transport Layer Security (TLS 1.3 / HTTPS) for all data in transit;\n'
                    '• Secure bearer token authentication with JWT;\n'
                    '• Role-based access controls and encrypted cloud storage buckets;\n'
                    '• Automated rate limiting and DDoS protection to prevent malicious abuse.',
              ),

              _buildSection(
                title: '11. Children\'s Privacy',
                content:
                    'Dhondoo To is not intended for individuals under 18 years of age. In accordance with Section 9 of the DPDPA 2023, we do not knowingly collect personal data belonging to children, nor do we engage in targeted advertising directed at minors. If you believe a minor has registered without parental authorization, contact us immediately for account termination and data purge.',
              ),

              _buildSection(
                title: '12. Grievance Officer & Contact Information',
                content:
                    'In accordance with the Information Technology Rules, 2021 and the DPDPA 2023, our designated Grievance Officer details are published below:\n\n'
                    'Designation: Data Protection & Grievance Officer\n'
                    'Platform: Dhondoo To (WhoAmI Technologies)\n'
                    'Email: privacy@dhondooto.com / grievance@dhondooto.com\n'
                    'Secondary Support: support@dhondooto.com\n'
                    'Response Timeline: Acknowledgment within 24 hours; resolution within 15 business days.\n'
                    'Country of Operation: Republic of India.',
              ),

              _buildSection(
                title: '13. Amendments to this Privacy Policy',
                content:
                    'We may revise this Privacy Policy periodically to reflect technological advancements, new features, or legislative changes in India. When material updates occur, we will update the "Last Updated" date and notify you via in-app banner or notification before changes take effect.',
              ),

              const SizedBox(height: 20),

              // Bottom Navigation Actions
              Center(
                child: Column(
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => context.push('/terms'),
                      icon: const Icon(Icons.gavel_rounded),
                      label: const Text('View Terms of Service'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () {
                        if (context.canPop()) {
                          context.pop();
                        } else {
                          context.go('/explore');
                        }
                      },
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Acknowledge & Close'),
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
            style: TextStyle(
              fontSize: 13.5,
              height: 1.55,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
