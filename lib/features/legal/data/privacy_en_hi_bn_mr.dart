import 'package:locato/features/legal/domain/legal_section.dart';

const Map<String, List<LegalSection>> privacyContentPart1 = {
  'en': [
    LegalSection(
      title: '1. Introduction & Scope',
      content:
          'Dhondoo To ("Dhondoo To", "we", "our", "us", or the "Platform") is committed to respecting your privacy and protecting your personal data. This Privacy Policy details how we collect, process, store, disclose, and safeguard your information across the Dhondoo To mobile application, web application, and APIs.\n\n'
          'This policy applies to all visiting guests, registered customers ("Customers"), and business operators ("Shopkeepers" or "Merchants").',
    ),
    LegalSection(
      title: '2. Statutory Compliance Framework',
      content:
          'This Privacy Policy is formulated in strict compliance with applicable Indian data protection and cyber laws:\n\n'
          '• Digital Personal Data Protection Act, 2023 ("DPDPA 2023") as a Data Fiduciary;\n'
          '• Information Technology Act, 2000 (Sections 43A, 72A, and 79);\n'
          '• IT (Reasonable Security Practices and Procedures and Sensitive Personal Data or Information) Rules, 2011;\n'
          '• Information Technology (Intermediary Guidelines and Digital Media Ethics Code) Rules, 2021 ("IT Rules 2021");\n'
          '• Consumer Protection (E-Commerce) Rules, 2020.',
    ),
    LegalSection(
      title: '3. Information We Collect',
      content:
          'We collect only information strictly necessary to operate hyper-local commerce:\n\n'
          '• Account & Auth Data: Full name, email address, phone number, profile avatar, and cryptographically hashed passwords. If using Google Sign-In, we receive your authorized name, email, and profile image (we never access your Google password).\n'
          '• Geographic & Location Data: GPS latitude/longitude coordinates and manual area/pincode pinpoints to power progressive radius discovery (1km, 2km, 3km, 5km, 10km, expanding up to 100km when local inventory is sparse).\n'
          '• Business Profile Data: Shop name, trade address, GPS store coordinates, categories, contact numbers, business hours, and merchant UPI ID/QR.\n'
          '• Catalogues & Video Reels: Product/service names, descriptions, INR (₹) prices, stock status, images, and promotional reels.\n'
          '• Premise Verification Media: Walkthrough storefront videos, signboard footage, and GST/FSSAI/trade licenses submitted for verification.\n'
          '• Chat & Digital Receipts: In-app messages, media attachments, timestamps, order items, and digital receipts.\n'
          '• Device & Technical Telemetry: Hardware model, OS version, IP address, app version, crash logs, and diagnostics.',
    ),
    LegalSection(
      title: '4. Device Permissions & Why We Request Them',
      content:
          '• Location (Fine/Coarse GPS): To measure distance to nearby shops and show relevant local results.\n'
          '• Camera & Photo/Video Gallery: To upload product images, record promotional Reels, and capture premise verification videos.\n'
          '• Microphone: Strictly when recording audio inside Reels or verification videos.\n'
          '• Push Notifications: To deliver instant order alerts, chat replies, and account security notices.\n\n'
          'You can revoke any permission anytime via your device Settings (though some location or upload features may require manual alternatives).',
    ),
    LegalSection(
      title: '5. Lawful Grounds & Purpose Limitation (DPDPA 2023)',
      content:
          'Under Sections 4 and 6 of the DPDPA 2023, we process personal data solely on lawful bases:\n\n'
          '• Explicit Consent obtained during sign-up or permission prompts;\n'
          '• Contract Performance to facilitate discovery, messaging, and order coordination;\n'
          '• Statutory & Legal Obligations for tax, fraud prevention, and lawful compliance.\n\n'
          'We adhere strictly to purpose limitation and never repurpose private data for unrelated activities.',
    ),
    LegalSection(
      title: '6. Feature Improvement, Analytics & AI Optimization',
      content:
          'To continually improve Dhondoo To for Indian users and merchants, we process usage and behavioral signals for:\n\n'
          '• Hyper-local Search & Ranking: Optimizing progressive radius search (1km–100km) and matching relevant shops;\n'
          '• Reels & Product Recommendations: Improving feed personalization based on category interactions;\n'
          '• Performance, Crash & Bug Resolution: Diagnosing app latency, memory usage, and network failures;\n'
          '• Fraud & Spam Prevention: Detecting fake profiles, abusive chat, and bogus orders;\n'
          '• Future AI Capabilities: Enhancing smart shopping lists, OCR list scanning, and product auto-categorization.\n\n'
          'Anonymization & No-Sale Guarantee: Feature improvement and analytics use primarily anonymized, de-identified, and aggregated datasets. Dhondoo To NEVER sells, rents, or trades your personal data or phone numbers to data brokers or third-party advertisers.',
    ),
    LegalSection(
      title: '7. Publicly Visible vs. Private Information',
      content:
          '• Publicly Visible: Shop name, category, physical address, operating hours, product/service catalogues, INR prices, promotional reels, approved verification badge/video, public reviews, and merchant UPI QR codes.\n'
          '• Strictly Private: Customer password hashes, private home delivery address, private chat history, and personal account logs. Customer contact details are disclosed to a specific shopkeeper ONLY when the customer initiates an inquiry or order.',
    ),
    LegalSection(
      title: '8. Anti-Spam & Merchant Data Confidentiality Rule',
      content:
          'Shopkeepers receiving a customer’s phone number, name, or delivery address via an inquiry or order may use that information strictly to fulfill that specific order.\n\n'
          'Merchants are strictly prohibited from exporting customer contact lists, selling customer data, or sending unsolicited promotional/marketing spam.',
    ),
    LegalSection(
      title: '9. Direct Payments & Subscription Financial Data',
      content:
          '• Direct P2P UPI / Cash Orders: Customers pay merchants directly. Dhondoo To never collects, processes, or stores customer bank account credentials, debit/credit card numbers, CVVs, or UPI PINs.\n'
          '• Shopkeeper Subscriptions (Present & Future): Optional merchant subscription fees are processed via RBI-authorized, PCI-DSS Level-1 compliant payment aggregators (e.g., Razorpay). Sensitive financial credentials stay strictly on the gateway. Dhondoo To stores only non-sensitive billing metadata (Subscription tier, Razorpay Payment/Order ID, status, validity dates, and GST invoice details).',
    ),
    LegalSection(
      title: '10. Third-Party Infrastructure & Law Enforcement Disclosures',
      content:
          'We partner only with vetted infrastructure providers under strict confidentiality obligations:\n\n'
          '• Cloudflare R2 & Cloudinary: Encrypted cloud storage and media delivery;\n'
          '• Google Firebase Cloud Messaging (FCM): Real-time push notifications;\n'
          '• Razorpay Software Pvt. Ltd.: Merchant subscription checkout.\n\n'
          'Legal Disclosures: We disclose data to government/law enforcement authorities only upon valid legal orders under Section 69 / Section 91 CrPC / BNSS or judicial directives in India.',
    ),
    LegalSection(
      title: '11. Transactional Notifications & TRAI Compliance',
      content:
          'By registering, you consent to receive essential transactional communications (OTP verification, order status alerts, chat notifications, verification status, and security alerts) via Push, Email, SMS, or WhatsApp in accordance with TRAI DND regulations. Non-essential alerts can be managed in Notification Settings.',
    ),
    LegalSection(
      title: '12. Data Security Safeguards & Disclaimer',
      content:
          'We enforce TLS 1.3 / HTTPS transport encryption, JWT token authentication, salted cryptographic password hashing, role-based access control, and automated DDoS/rate limiting.\n\n'
          'While we maintain industry-standard safeguards, no internet system is 100% impenetrable. You are responsible for protecting your account password and immediately reporting unauthorized access.',
    ),
    LegalSection(
      title: '13. Data Retention & In-App Account Deletion',
      content:
          '• Active Retention: Personal data is kept only while your account remains active or as required by statutory retention rules.\n'
          '• Direct In-App Deletion: Users can delete their account anytime without contacting support via Account → Settings → Delete Account, or by emailing privacy@dhondooto.com.\n'
          '• Erasure Timeline: Upon deletion confirmation, personal profile data, chat history, and uploaded media are permanently purged from active production servers within 30 days (except statutory tax/fraud audit logs mandated by Indian law).',
    ),
    LegalSection(
      title: '14. Rights of Data Principals (DPDPA 2023 Chapter III)',
      content:
          'Under the Digital Personal Data Protection Act, 2023, you hold the following rights:\n\n'
          '• Right to Access: Obtain a summary of your personal data processed by us;\n'
          '• Right to Correction & Updating: Edit inaccurate or outdated details;\n'
          '• Right to Erasure: Request complete deletion of personal data;\n'
          '• Right to Grievance Redressal: Lodge complaints with our Data Protection Officer;\n'
          '• Right to Nominate: Appoint a nominee to exercise your rights in case of death or incapacity.\n\n'
          'Exercise any right anytime at privacy@dhondooto.com.',
    ),
    LegalSection(
      title: '15. Children\'s Privacy (Section 9 DPDPA 2023)',
      content:
          'Dhondoo To is strictly for users aged 18 and older. In compliance with Section 9 of the DPDPA 2023, we do not knowingly collect personal data from minors or run targeted behavioral advertising directed at children. Parents/guardians may report underage accounts for immediate removal.',
    ),
    LegalSection(
      title: '16. Right to Amend Policy, Deemed Acceptance & Grievance Officer',
      content:
          'Right to Amend: Dhondoo To reserves the sole right to modify or update this Privacy Policy at any time. Material updates will be indicated by updating the "Last Updated" date and in-app notification. Continued usage after revision constitutes Deemed Acceptance.\n\n'
          'Data Protection & Grievance Officer:\n'
          '• Designation: Data Protection & Grievance Officer, Dhondoo To\n'
          '• Entity: Dhondoo To (WhoAmI Technologies)\n'
          '• Correspondence Address: New Delhi, Republic of India\n'
          '• Email: privacy@dhondooto.com / grievance@dhondooto.com\n'
          '• Response Timeline: Acknowledgment within 24 hours; resolution within 15 days.\n'
          '• Governing Law: Republic of India.',
    ),
  ],

  'hi': [
    LegalSection(
      title: '1. परिचय और कार्यक्षेत्र',
      content:
          'Dhondoo To ("ढूंढो तो", "प्लेटफ़ॉर्म", "हम") आपकी गोपनीयता का सम्मान करने और आपके व्यक्तिगत डेटा की रक्षा करने के लिए प्रतिबद्ध है। यह गोपनीयता नीति बताती है कि हम Dhondoo To मोबाइल ऐप, वेबसाइट और API के माध्यम से आपकी जानकारी कैसे एकत्र, उपयोग और सुरक्षित करते हैं।\n\n'
          'यह नीति सभी अतिथि आगंतुकों, पंजीकृत ग्राहकों और व्यापारिक दुकानदारों पर लागू होती है।',
    ),
    LegalSection(
      title: '2. कानूनी अनुपालन ढांचा',
      content:
          'यह गोपनीयता नीति भारतीय डेटा संरक्षण कानूनों के पूर्ण अनुरूप है:\n\n'
          '• डिजिटल व्यक्तिगत डेटा संरक्षण अधिनियम, 2023 ("DPDPA 2023") डेटा फ़िड्यूशियरी के रूप में;\n'
          '• सूचना प्रौद्योगिकी अधिनियम, 2000 (धारा 43A, 72A और 79);\n'
          '• IT (SPDI) नियम, 2011 एवं IT (मध्यस्थ दिशानिर्देश) नियम, 2021;\n'
          '• उपभोक्ता संरक्षण (ई-कॉमर्स) नियम, 2020।',
    ),
    LegalSection(
      title: '3. हम कौनसी जानकारी एकत्र करते हैं',
      content:
          '• खाता और प्रमाणीकरण डेटा: पूरा नाम, ईमेल, मोबाइल नंबर, प्रोफ़ाइल फ़ोटो और एन्क्रिप्टेड पासवर्ड। Google Sign-In से हमें आपका नाम, ईमेल और फ़ोटो मिलती है (हम आपका Google पासवर्ड नहीं देखते)।\n'
          '• स्थान (Location) डेटा: 1km, 2km, 3km, 5km, 10km से 100km तक नजदीकी दुकानें खोजने के लिए GPS निर्देशांक और मैनुअल पिनकोड/एरिया।\n'
          '• व्यवसाय जानकारी: दुकान का नाम, पता, खुलने का समय, संपर्क और UPI ID/QR।\n'
          '• कैटलॉग और रील्स: उत्पाद विवरण, रुपये (₹) कीमत, स्टॉक, फ़ोटो और वीडियो रील्स।\n'
          '• सत्यापन मीडिया: दुकान का वॉकथ्रू वीडियो, साइनबोर्ड और GST/FSSAI दस्तावेज।\n'
          '• चैट और डिजिटल रसीदें: इन-ऐप संदेश, ऑर्डर विवरण और डिजिटल रसीदें।\n'
          '• डिवाइस और तकनीकी डेटा: मोबाइल मॉडल, OS वर्जन, IP पता, क्रैश लॉग।',
    ),
    LegalSection(
      title: '4. डिवाइस अनुमतियाँ (Permissions) और उनका उद्देश्य',
      content:
          '• लोकेशन (GPS): आस-पास की दुकानों की दूरी मापने और स्थानीय परिणाम दिखाने के लिए।\n'
          '• कैमरा और गैलरी: उत्पाद फ़ोटो, रील्स और दुकान सत्यापन वीडियो अपलोड करने के लिए।\n'
          '• माइक्रोफ़ोन: केवल रील्स या सत्यापन वीडियो रिकॉर्ड करते समय ऑडियो के लिए।\n'
          '• नोटिफिकेशन: ऑर्डर अपडेट, चैट संदेश और सुरक्षा अलर्ट भेजने के लिए।\n\n'
          'आप फोन सेटिंग्स से कभी भी कोई भी अनुमति बंद कर सकते हैं।',
    ),
    LegalSection(
      title: '5. डेटा प्रोसेसिंग का कानूनी आधार (DPDPA 2023)',
      content:
          'DPDPA 2023 की धारा 4 और 6 के अंतर्गत हम डेटा केवल वैध आधार पर संसाधित करते हैं: आपकी स्पष्ट सहमति, सेवा/ऑर्डर पूरा करने का अनुबंध, और कानूनी दायित्व। हम डेटा का दुरुपयोग नहीं करते।',
    ),
    LegalSection(
      title: '6. फीचर सुधार, एनालिटिक्स और AI अनुकूलन के लिए उपयोग',
      content:
          'Dhondoo To को लगातार बेहतर बनाने के लिए हम उपयोग पैटर्न का विश्लेषण करते हैं:\n\n'
          '• हाइपर-लोकल सर्च और रैंकिंग सुधार (1km–100km खोज को सटीक बनाना);\n'
          '• रील्स और उत्पाद सुझाव (बेहतर स्थानीय अनुशंसा);\n'
          '• ऐप स्पीड, बग और क्रैश फिक्स करना;\n'
          '• धोखाधड़ी, स्पैम और फर्जी खातों को रोकना;\n'
          '• भविष्य के AI फीचर्स (स्मार्ट शॉपिंग लिस्ट, OCR स्कैनिंग) को बेहतर बनाना।\n\n'
          'गोपनीयता गारंटी: सुधार कार्यों में मुख्यतः अनाम और समेकित (Anonymized/Aggregated) डेटा का उपयोग होता है। Dhondoo To आपका व्यक्तिगत डेटा या नंबर किसी तीसरे पक्ष या विज्ञापनदाताओं को कभी नहीं बेचता है।',
    ),
    LegalSection(
      title: '7. सार्वजनिक बनाम निजी जानकारी',
      content:
          '• सार्वजनिक जानकारी: दुकान का नाम, पता, समय, उत्पाद कैटलॉग, कीमतें, रील्स, सत्यापित बैज, सार्वजनिक समीक्षाएं और दुकानदार का UPI QR।\n'
          '• निजी जानकारी: ग्राहक का पासवर्ड, घर का पता, निजी चैट इतिहास और लॉग। ग्राहक की संपर्क जानकारी दुकानदार को केवल तभी मिलती है जब ग्राहक स्वयं पूछताछ या ऑर्डर शुरू करे।',
    ),
    LegalSection(
      title: '8. एंटी-स्पैम और दुकानदार गोपनीयता नियम',
      content:
          'ऑर्डर या पूछताछ से प्राप्त ग्राहक के फोन नंबर या पते का उपयोग दुकानदार केवल उस ऑर्डर को पूरा करने के लिए कर सकता है। ग्राहक डेटा बेचना या बिना अनुमति मार्केटिंग स्पैम भेजना सख्त वर्जित है।',
    ),
    LegalSection(
      title: '9. सीधा भुगतान और सब्सक्रिप्शन वित्तीय डेटा',
      content:
          '• सीधा UPI/नकद भुगतान: ग्राहक सीधे दुकानदार को भुगतान करते हैं। Dhondoo To कभी भी ग्राहकों के बैंक खाते, कार्ड नंबर, CVV या UPI पिन को स्टोर नहीं करता।\n'
          '• दुकानदार सब्सक्रिप्शन: पेड प्लान की प्रोसेसिंग Razorpay जैसे PCI-DSS प्रमाणित RBI गेटवे द्वारा होती है। प्लेटफ़ॉर्म केवल गैर-संवेदनशील बिलिंग जानकारी (प्लान का नाम, Payment ID, स्थिति, वैधता और GST चालान) रखता है।',
    ),
    LegalSection(
      title: '10. थर्ड-पार्टी इंफ्रास्ट्रक्चर और कानूनी प्रकटीकरण',
      content:
          '• Cloudflare R2 एवं Cloudinary: सुरक्षित मीडिया स्टोरेज;\n'
          '• Firebase Cloud Messaging (FCM): पुश नोटिफिकेशन;\n'
          '• Razorpay: सब्सक्रिप्शन भुगतान गेटवे।\n\n'
          'कानूनी प्रकटीकरण: केवल भारतीय न्यायालय के आदेश या CrPC/BNSS धारा 91 / IT धारा 69 के तहत वैध सरकारी आदेश पर ही डेटा साझा किया जाता है।',
    ),
    LegalSection(
      title: '11. लेनदेन संबंधी सूचनाएं और TRAI अनुपालन',
      content:
          'रजिस्टर करके आप OTP, ऑर्डर अपडेट, चैट अलर्ट और सुरक्षा सूचनाएं Push, ईमेल, SMS या WhatsApp द्वारा प्राप्त करने की सहमति देते हैं (TRAI DND ट्रांजैक्शनल नियमों के अनुसार)।',
    ),
    LegalSection(
      title: '12. डेटा सुरक्षा उपाय',
      content:
          'हम TLS 1.3 / HTTPS एन्क्रिप्शन, JWT टोकन, सुरक्षित पासवर्ड हैशिंग और DDoS सुरक्षा का उपयोग करते हैं। फिर भी इंटरनेट पर 100% सुरक्षा की गारंटी नहीं हो सकती; कृपया अपना पासवर्ड सुरक्षित रखें।',
    ),
    LegalSection(
      title: '13. डेटा प्रतिधारण और इन-ऐप खाता विलोपन (Account Deletion)',
      content:
          '• सक्रिय अवधि: डेटा केवल खाता सक्रिय रहने तक रखा जाता है।\n'
          '• सीधा विलोपन: उपयोगकर्ता ऐप में Account → Settings → Delete Account पर जाकर या privacy@dhondooto.com पर लिखकर अपना खाता हटा सकते हैं।\n'
          '• समय-सीमा: 30 दिनों के भीतर मुख्य डेटाबेस से आपका व्यक्तिगत डेटा और मीडिया स्थायी रूप से हटा दिया जाएगा (कानूनी/टैक्स रिकॉर्ड को छोड़कर)।',
    ),
    LegalSection(
      title: '14. डेटा प्रिंसिपल के अधिकार (DPDPA 2023)',
      content:
          'DPDPA 2023 के तहत आपको डेटा तक पहुँच (Access), सुधार (Correction), विलोपन (Erasure), शिकायत निवारण और नॉमिनी नियुक्त करने (Right to Nominate) का अधिकार है। संपर्क: privacy@dhondooto.com',
    ),
    LegalSection(
      title: '15. बच्चों की गोपनीयता (धारा 9 DPDPA 2023)',
      content:
          'Dhondoo To 18 वर्ष से कम आयु के बच्चों के लिए नहीं है। हम जानबूझकर नाबालिगों का डेटा एकत्र नहीं करते हैं और न ही उन पर लक्षित विज्ञापन चलाते हैं।',
    ),
    LegalSection(
      title: '16. नीति में संशोधन का अधिकार और शिकायत अधिकारी',
      content:
          'संशोधन का अधिकार: Dhondoo To किसी भी समय इस गोपनीयता नीति को अपडेट करने का अधिकार रखता है। बदलाव के बाद ऐप उपयोग जारी रखना आपकी स्वीकृति माना जाएगा।\n\n'
          'डेटा संरक्षण एवं शिकायत अधिकारी:\n'
          '• पद: Data Protection & Grievance Officer, Dhondoo To (WhoAmI Technologies)\n'
          '• पत्राचार पता: नई दिल्ली, भारत गणराज्य (New Delhi, Republic of India)\n'
          '• ईमेल: privacy@dhondooto.com / grievance@dhondooto.com\n'
          '• समय-सीमा: 24 घंटे में पावती; 15 दिनों में समाधान। देश: भारत गणराज्य।',
    ),
  ],

  'bn': [
    LegalSection(
      title: '১. ভূমিকা ও পরিধি',
      content:
          'Dhondoo To আপনার গোপনীয়তাকে সম্মান করতে এবং আপনার ব্যক্তিগত ডেটা সুরক্ষিত রাখতে প্রতিশ্রুতিবদ্ধ। এই গোপনীয়তা নীতিতে বর্ণনা করা হয়েছে আমরা কীভাবে আমাদের মোবাইল অ্যাপ ও ওয়েবসাইটের মাধ্যমে তথ্য সংগ্রহ, প্রক্রিয়াকরণ এবং সুরক্ষিত করি।\n\n'
          'এই নীতি সকল ভিজিটর, নিবন্ধিত গ্রাহক এবং দোকানদারদের জন্য প্রযোজ্য।',
    ),
    LegalSection(
      title: '২. আইনি সম্মতি কাঠামো',
      content:
          'এই নীতি ডিজিটাল পার্সোনাল ডেটা প্রোটেকশন অ্যাক্ট, ২০২৩ (DPDPA 2023), তথ্য প্রযুক্তি আইন ২০০০ (ধারা 43A, 72A, 79), IT বিধি ২০১১/২০২১ এবং ভোক্তা সুরক্ষা (ই-কমার্স) বিধি ২০২০-এর সাথে সম্পূর্ণ সঙ্গতিপূর্ণ।',
    ),
    LegalSection(
      title: '৩. আমরা যে তথ্য সংগ্রহ করি',
      content:
          '• অ্যাকাউন্ট তথ্য: নাম, ইমেল, ফোন নম্বর, প্রোফাইল ছবি এবং এনক্রিপ্টেড পাসওয়ার্ড (Google Sign-In থেকে আমরা পাসওয়ার্ড নিই না)।\n'
          '• লোকেশন ডেটা: ১ কিমি থেকে ১০০ কিমি পর্যন্ত কাছাকাছি দোকান খুঁজতে GPS স্থানাঙ্ক ও ম্যানুয়াল পিনকোড।\n'
          '• ব্যবসার তথ্য: দোকানের নাম, ঠিকানা, সময় এবং UPI ID/QR।\n'
          '• ক্যাটালগ ও রিলস: পণ্যের বিবরণ, মূল্য (₹), ছবি ও ভিডিও রিলস।\n'
          '• যাচাইকরণ মিডিয়া: দোকানের ভিডিও এবং GST/FSSAI নথি।\n'
          '• চ্যাট ও ডিজিটাল রসিদ: বার্তা ও অর্ডার রসিদ।\n'
          '• ডিভাইস তথ্য: ডিভাইস মডেল, OS, IP ঠিকানা ও ক্র্যাশ লগ।',
    ),
    LegalSection(
      title: '৪. ডিভাইস অনুমতি (Permissions)',
      content:
          '• লোকেশন: কাছাকাছি দোকান খোঁজার জন্য।\n'
          '• ক্যামেরা ও গ্যালারি: পণ্যের ছবি, রিলস ও যাচাইকরণ ভিডিও আপলোডের জন্য।\n'
          '• মাইক্রোফোন: ভিডিও রেকর্ডিংয়ের অডিওর জন্য।\n'
          '• নোটিফিকেশন: অর্ডার ও চ্যাট সতর্কতার জন্য। ডিভাইস সেটিংস থেকে যেকোনো সময় বন্ধ করা যাবে।',
    ),
    LegalSection(
      title: '৫. প্রক্রিয়াকরণের আইনি ভিত্তি (DPDPA 2023)',
      content:
          'DPDPA 2023 ধারা ৪ ও ৬ অনুযায়ী আমরা কেবল স্পষ্ট সম্মতি, চুক্তি সম্পাদন এবং আইনি বাধ্যবাধকতার ভিত্তিতে ডেটা প্রক্রিয়া করি।',
    ),
    LegalSection(
      title: '৬. ফিচার উন্নয়ন, অ্যানালিটিক্স ও AI অপ্টিমাইজেশন',
      content:
          'অ্যাপের মানোন্নয়নের জন্য আমরা ডেটা বিশ্লেষণ করি:\n'
          '• স্থানীয় সার্চ ও র‍্যাঙ্কিং উন্নত করা (১ কিমি–১০০ কিমি);\n'
          '• রিলস ও পণ্যের সুপারিশ উন্নত করা;\n'
          '• বাগ ও ক্র্যাশ সমাধান করা;\n'
          '• জালিয়াতি ও স্প্যাম প্রতিরোধ এবং ভবিষ্যৎ AI ফিচার উন্নত করা।\n\n'
          'ডেটা বিক্রি না করার গ্যারান্টি: উন্নয়নে মূলত বেনামী/সমষ্টিগত ডেটা ব্যবহৃত হয়। Dhondoo To কখনোই আপনার ব্যক্তিগত তথ্য বা ফোন নম্বর বিক্রি করে না।',
    ),
    LegalSection(
      title: '৭. সর্বজনীন বনাম ব্যক্তিগত তথ্য',
      content:
          '• সর্বজনীন: দোকানের নাম, ঠিকানা, ক্যাটালগ, দাম, রিলস, ভেরিফায়েড ব্যাজ ও UPI QR।\n'
          '• ব্যক্তিগত: পাসওয়ার্ড, বাড়ির ঠিকানা ও ব্যক্তিগত চ্যাট। গ্রাহক অর্ডার বা মেসেজ করলেই কেবল দোকানদারের সাথে যোগাযোগের তথ্য শেয়ার হয়।',
    ),
    LegalSection(
      title: '৮. অ্যান্টি-স্প্যাম ও মার্চেন্ট গোপনীয়তা নিয়ম',
      content:
          'অর্ডারের মাধ্যমে প্রাপ্ত গ্রাহকের ফোন নম্বর বা ঠিকানা দোকানদার কেবল সেই অর্ডার পূরণের জন্যই ব্যবহার করতে পারবেন। স্প্যাম মেসেজ পাঠানো বা ডেটা বিক্রি করা সম্পূর্ণ নিষিদ্ধ।',
    ),
    LegalSection(
      title: '৯. সরাসরি পেমেন্ট ও সাবস্ক্রিপশন আর্থিক ডেটা',
      content:
          '• সরাসরি UPI/নগদ: Dhondoo To কখনোই গ্রাহকের ব্যাংক, কার্ড নম্বর বা UPI পিন সংরক্ষণ করে না।\n'
          '• সাবস্ক্রিপশন: পেইড প্ল্যানের পেমেন্ট PCI-DSS অনুমোদিত Razorpay-এর মাধ্যমে হয়; আমরা কেবল প্ল্যান, Payment ID ও ইনভয়েস তথ্য সংরক্ষণ করি।',
    ),
    LegalSection(
      title: '১০. তৃতীয় পক্ষের পরিষেবা ও আইনি প্রকাশ',
      content:
          'আমরা Cloudflare R2 ও Cloudinary (স্টোরেজ), Firebase FCM (নোটিফিকেশন) এবং Razorpay (সাবস্ক্রিপশন) ব্যবহার করি। কেবল বৈধ ভারতীয় আদালতের নির্দেশেই সরকারি সংস্থার সাথে তথ্য শেয়ার করা হয়।',
    ),
    LegalSection(
      title: '১১. লেনদেনের বিজ্ঞপ্তি ও TRAI সম্মতি',
      content:
          'নিবন্ধনের মাধ্যমে আপনি TRAI নিয়ম অনুযায়ী OTP, অর্ডার আপডেট ও নিরাপত্তা সতর্কতা পাওয়ার সম্মতি দেন।',
    ),
    LegalSection(
      title: '১২. ডেটা নিরাপত্তা ব্যবস্থা',
      content:
          'আমরা TLS 1.3 / HTTPS এনক্রিপশন, JWT এবং পাসওয়ার্ড হ্যাশিং ব্যবহার করি। অনুগ্রহ করে আপনার পাসওয়ার্ড সুরক্ষিত রাখুন।',
    ),
    LegalSection(
      title: '১৩. ডেটা সংরক্ষণ ও অ্যাকাউন্ট মুছে ফেলা',
      content:
          '• অ্যাকাউন্ট সক্রিয় থাকা পর্যন্ত ডেটা রাখা হয়।\n'
          '• সরাসরি মুছুন: Account → Settings → Delete Account থেকে অথবা privacy@dhondooto.com-এ ইমেল করে অ্যাকাউন্ট মুছে ফেলা যায়।\n'
          '• ৩০ দিনের মধ্যে মূল সার্ভার থেকে সমস্ত ব্যক্তিগত ডেটা মুছে ফেলা হয় (আইনি/ট্যাক্স রেকর্ড ব্যতীত)।',
    ),
    LegalSection(
      title: '১৪. ডেটা প্রিন্সিপালের অধিকার (DPDPA 2023)',
      content:
          'আপনার ডেটা দেখার, সংশোধনের, মুছে ফেলার, অভিযোগ জানানোর এবং নমিনি মনোনীত করার অধিকার রয়েছে। যোগাযোগ: privacy@dhondooto.com',
    ),
    LegalSection(
      title: '১৫. শিশুদের গোপনীয়তা (ধারা ৯ DPDPA 2023)',
      content:
          'Dhondoo To ১৮ বছরের কম বয়সীদের জন্য নয়। আমরা জেনেশুনে অপ্রাপ্তবয়স্কদের ডেটা সংগ্রহ করি না।',
    ),
    LegalSection(
      title: '১৬. নীতি পরিবর্তনের অধিকার ও অভিযোগ কর্মকর্তা',
      content:
          'Dhondoo To যেকোনো সময় এই নীতি আপডেট করার অধিকার রাখে। আপডেটের পর অ্যাপ ব্যবহার চালিয়ে যাওয়ার অর্থ হলো নতুন নীতি মেনে নেওয়া।\n\n'
          'তথ্য সুরক্ষা ও অভিযোগ কর্মকর্তা:\n'
          '• পদবি: Data Protection & Grievance Officer, Dhondoo To (WhoAmI Technologies)\n'
          '• যোগাযোগের ঠিকানা: নয়াদিল্লি, ভারতীয় প্রজাতন্ত্র (New Delhi, Republic of India)\n'
          '• ইমেল: privacy@dhondooto.com / grievance@dhondooto.com\n'
          '• সময়সীমা: ২৪ ঘণ্টায় প্রাপ্তিস্বীকার, ১৫ দিনে সমাধান। প্রযোজ্য আইন: ভারতীয় প্রজাতন্ত্র।',
    ),
  ],

  'mr': [
    LegalSection(
      title: '१. परिचय आणि व्याप्ती',
      content:
          'Dhondoo To तुमच्या गोपनीयतेचा आदर करण्यासाठी आणि वैयक्तिक डेटा संरक्षित करण्यासाठी कटिबद्ध आहे. हे धोरण आम्ही मोबाईल अ‍ॅप आणि वेबसाइटद्वारे माहिती कशी गोळा करतो आणि सुरक्षित ठेवतो याचे स्पष्टीकरण देते.\n\n'
          'हे धोरण सर्व अभ्यागत, ग्राहक आणि दुकानदारांना लागू आहे.',
    ),
    LegalSection(
      title: '२. कायदेशीर अनुपालन चौकट',
      content:
          'हे धोरण डिजिटल वैयक्तिक डेटा संरक्षण कायदा, २०२३ (DPDPA 2023), माहिती तंत्रज्ञान कायदा २००० (कलम 43A, 72A, 79), IT नियम २०११/२०२१ आणि ग्राहक संरक्षण (ई-कॉमर्स) नियम २०२० यांच्याशी सुसंगत आहे.',
    ),
    LegalSection(
      title: '३. आम्ही गोळा करत असलेली माहिती',
      content:
          '• खाते माहिती: नाव, ईमेल, फोन नंबर, प्रोफाइल फोटो आणि एन्क्रिप्टेड पासवर्ड (Google Sign-In मधून आम्ही पासवर्ड घेत नाही).\n'
          '• स्थान (Location) डेटा: १ किमी ते १०० किमी पर्यंत जवळची दुकाने शोधण्यासाठी GPS आणि पिनकोड.\n'
          '• व्यवसाय माहिती: दुकानाचे नाव, पत्ता, वेळ आणि UPI ID/QR.\n'
          '• कॅटलॉग आणि रील्स: उत्पादनांचे दर (₹), फोटो आणि व्हिडिओ.\n'
          '• पडताळणी मीडिया: दुकानाचा व्हिडिओ आणि GST/FSSAI कागदपत्रे.\n'
          '• चॅट आणि डिजिटल पावत्या: अ‍ॅपमधील संदेश आणि पावत्या.\n'
          '• डिव्हाइस डेटा: डिव्हाइस मॉडेल, OS, IP पत्ता आणि क्रॅश लॉग.',
    ),
    LegalSection(
      title: '४. डिव्हाइस परवानग्या (Permissions)',
      content:
          '• लोकेशन: जवळची दुकाने शोधण्यासाठी.\n'
          '• कॅमेरा आणि गॅलरी: उत्पादनाचे फोटो, रील्स आणि पडताळणी व्हिडिओसाठी.\n'
          '• मायक्रोफोन: व्हिडिओ रेकॉर्डिंगमधील ऑडिओसाठी.\n'
          '• नोटिफिकेशन्स: ऑर्डर आणि चॅट अलर्टसाठी. फोन सेटिंग्जमधून कधीही बदलता येते.',
    ),
    LegalSection(
      title: '५. प्रक्रियेचा कायदेशीर आधार (DPDPA 2023)',
      content:
          'DPDPA 2023 कलम ४ व ६ नुसार आम्ही फक्त स्पष्ट संमती, करार पूर्तता आणि कायदेशीर कर्तव्यांसाठीच डेटा वापरतो.',
    ),
    LegalSection(
      title: '६. वैशिष्ट्य सुधारणा, अ‍ॅनालिटिक्स आणि AI सुधारणा',
      content:
          'अ‍ॅप अधिक चांगले करण्यासाठी आम्ही डेटाचे विश्लेषण करतो:\n'
          '• स्थानिक शोध आणि रँकिंग सुधारणा (१ किमी–१०० किमी);\n'
          '• रील्स आणि उत्पादनांच्या शिफारसी सुधारणे;\n'
          '• बग आणि क्रॅश दुरुस्त करणे;\n'
          '• फसवणूक रोखणे आणि भविष्यातील AI वैशिष्ट्ये सुधारणे.\n\n'
          'डेटा न विकण्याची हमी: सुधारणांसाठी अज्ञात/एकत्रित डेटा वापरला जातो. Dhondoo To तुमचा वैयक्तिक डेटा किंवा नंबर कधीही विकत नाही.',
    ),
    LegalSection(
      title: '७. सार्वजनिक विरुद्ध खाजगी माहिती',
      content:
          '• सार्वजनिक: दुकानाचे नाव, पत्ता, कॅटलॉग, दर, रील्स, पडताळणी बॅज आणि UPI QR.\n'
          '• खाजगी: पासवर्ड, घरचा पत्ता आणि खाजगी चॅट. ग्राहकाने चौकशी किंवा ऑर्डर सुरू केल्यावरच दुकानदाराला संपर्क माहिती मिळते.',
    ),
    LegalSection(
      title: '८. अँटी-स्पॅम आणि व्यापारी गोपनीयता नियम',
      content:
          'ऑर्डरद्वारे मिळालेला ग्राहकाचा फोन नंबर किंवा पत्ता दुकानदार फक्त तीच ऑर्डर पूर्ण करण्यासाठी वापरू शकतो. स्पॅम संदेश पाठवणे किंवा डेटा विकणे सक्त मनाई आहे.',
    ),
    LegalSection(
      title: '९. थेट पेमेंट आणि सबस्क्रिप्शन आर्थिक डेटा',
      content:
          '• थेट UPI/रोख: Dhondoo To ग्राहकाचे बँक खाते, कार्ड नंबर किंवा UPI पिन कधीही साठवत नाही.\n'
          '• सबस्क्रिप्शन: पेड प्लॅनचे पेमेंट PCI-DSS प्रमाणित Razorpay द्वारे होते; आम्ही फक्त प्लॅन, Payment ID आणि बिलिंग नोंदी ठेवतो.',
    ),
    LegalSection(
      title: '१०. तृतीय-पक्ष सेवा आणि कायदेशीर प्रकटीकरण',
      content:
          'आम्ही Cloudflare R2 व Cloudinary (स्टोरेज), Firebase FCM (सूचना) आणि Razorpay (सबस्क्रिप्शन) वापरतो. केवळ भारतीय न्यायालयाच्या वैध आदेशावरच सरकारी यंत्रणांना माहिती दिली जाते.',
    ),
    LegalSection(
      title: '११. व्यवहार सूचना आणि TRAI अनुपालन',
      content:
          'नोंदणी करून तुम्ही TRAI नियमांनुसार OTP, ऑर्डर अपडेट आणि सुरक्षा अलर्ट मिळवण्यास संमती देता.',
    ),
    LegalSection(
      title: '१२. डेटा सुरक्षा उपाय',
      content:
          'आम्ही TLS 1.3 / HTTPS एन्क्रिप्शन, JWT आणि पासवर्ड हॅशिंग वापरतो. कृपया तुमचा पासवर्ड सुरक्षित ठेवा.',
    ),
    LegalSection(
      title: '१३. डेटा साठवणूक आणि खाते हटवणे (Account Deletion)',
      content:
          '• खाते सक्रिय असेपर्यंत डेटा ठेवला जातो.\n'
          '• थेट हटवा: अ‍ॅपमध्ये Account → Settings → Delete Account द्वारे किंवा privacy@dhondooto.com वर ईमेल करून खाते हटवता येते.\n'
          '• ३० दिवसांत सर्व वैयक्तिक डेटा कायमचा हटवला जातो (कायदेशीर/कर नोंदी वगळून).',
    ),
    LegalSection(
      title: '१४. डेटा प्रिन्सिपलचे हक्क (DPDPA 2023)',
      content:
          'तुम्हाला डेटा पाहण्याचा, दुरुस्त करण्याचा, हटवण्याचा, तक्रार करण्याचा आणि नॉमिनी नेमण्याचा हक्क आहे. संपर्क: privacy@dhondooto.com',
    ),
    LegalSection(
      title: '१५. मुलांची गोपनीयता (कलम ९ DPDPA 2023)',
      content:
          'Dhondoo To १८ वर्षांखालील मुलांसाठी नाही. आम्ही जाणूनबुजून अल्पवयीन मुलांचा डेटा गोळा करत नाही.',
    ),
    LegalSection(
      title: '१६. धोरण बदलण्याचा अधिकार आणि तक्रार अधिकारी',
      content:
          'Dhondoo To कधीही हे धोरण अद्ययावत करण्याचा अधिकार राखते. बदलानंतर अ‍ॅप वापरणे सुरू ठेवल्यास नवीन धोरण मान्य मानले जाईल.\n\n'
          'डेटा संरक्षण आणि तक्रार अधिकारी:\n'
          '• पदनाम: Data Protection & Grievance Officer, Dhondoo To (WhoAmI Technologies)\n'
          '• पत्रव्यवहाराचा पत्ता: नवी दिल्ली, भारत गणराज्य (New Delhi, Republic of India)\n'
          '• ईमेल: privacy@dhondooto.com / grievance@dhondooto.com\n'
          '• कालावधी: २४ तासांत पोचपावती, १५ दिवसांत निवारण. लागू कायदा: भारत गणराज्य.',
    ),
  ],
};
