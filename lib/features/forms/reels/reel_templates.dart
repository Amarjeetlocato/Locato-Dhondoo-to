/// Preset categories and quick templates for Reels & Status creation
class ReelTemplateItem {
  final String id;
  final String title;
  final String iconEmoji;
  final String defaultCaption;
  final List<String> hashtags;
  final String category;

  const ReelTemplateItem({
    required this.id,
    required this.title,
    required this.iconEmoji,
    required this.defaultCaption,
    required this.hashtags,
    required this.category,
  });
}

class ReelTemplates {
  static const List<ReelTemplateItem> templates = [
    ReelTemplateItem(
      id: 'new_arrival',
      title: 'New Arrivals',
      iconEmoji: '🔥',
      defaultCaption:
          'Fresh new stock has just arrived at our store! Visit us today or order directly through Dhondoo To.',
      hashtags: ['#NewArrivals', '#ShopLocal', '#FreshStock', '#DhondooTo'],
      category: 'Product Spotlight',
    ),
    ReelTemplateItem(
      id: 'flash_sale',
      title: 'Flash Sale / Offer',
      iconEmoji: '⚡',
      defaultCaption:
          'Special Limited-Time Offer! Huge discounts available today on select items. Don\'t miss out!',
      hashtags: ['#FlashSale', '#SpecialOffer', '#BestDeals', '#DiscountAlert'],
      category: 'Promotional',
    ),
    ReelTemplateItem(
      id: 'shop_tour',
      title: 'Shop Tour / BTS',
      iconEmoji: '🎬',
      defaultCaption:
          'Behind the scenes at our shop! Here is how we prepare fresh quality products for you every day.',
      hashtags: [
        '#BehindTheScenes',
        '#ShopTour',
        '#LocalBusiness',
        '#QualityFirst'
      ],
      category: 'Brand Story',
    ),
    ReelTemplateItem(
      id: 'bestseller',
      title: 'Bestseller Feature',
      iconEmoji: '⭐',
      defaultCaption:
          'Our customer favorite item of the week! Highly recommended and top-rated by locals.',
      hashtags: ['#Bestseller', '#TopRated', '#CustomerFavorite', '#MustTry'],
      category: 'Product Spotlight',
    ),
    ReelTemplateItem(
      id: 'service_demo',
      title: 'Service Showcase',
      iconEmoji: '🛠️',
      defaultCaption:
          'Professional service guaranteed! Book our expert service now with convenient home visit options.',
      hashtags: [
        '#ServiceExpert',
        '#HomeService',
        '#ProfessionalCare',
        '#BookNow'
      ],
      category: 'Services',
    ),
    ReelTemplateItem(
      id: 'announcement',
      title: 'Store Update',
      iconEmoji: '📢',
      defaultCaption:
          'Important update for all our valued customers! Check out our new store timings and availability.',
      hashtags: [
        '#StoreUpdate',
        '#Announcement',
        '#CustomerNotice',
        '#OpenNow'
      ],
      category: 'Information',
    ),
  ];

  static const List<String> trendingHashtags = [
    '#ShopLocal',
    '#DhondooTo',
    '#FreshArrivals',
    '#BestPrices',
    '#LocalDeals',
    '#FastDelivery',
    '#TopQuality',
    '#TrendingNow',
  ];
}
