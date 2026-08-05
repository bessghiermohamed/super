import '../models/product.dart';
import '../models/category.dart';
import '../utils/constants.dart';

/// خدمة البيانات الوهمية - Mock Data Service
/// توفر بيانات تجريبية للتطوير والاختبار قبل ربط Firebase
class MockDataService {
  MockDataService._();

  /// التصنيفات المبدئية
  static List<Category> getCategories() {
    return const [
      Category(id: 'cat1', name: 'خضروات', image: '', icon: '🥬'),
      Category(id: 'cat2', name: 'فواكه', image: '', icon: '🍎'),
      Category(id: 'cat3', name: 'لحوم', image: '', icon: '🥩'),
      Category(id: 'cat4', name: 'ألبان', image: '', icon: '🧀'),
      Category(id: 'cat5', name: 'مخبوزات', image: '', icon: '🍞'),
      Category(id: 'cat6', name: 'مشروبات', image: '', icon: '🥤'),
      Category(id: 'cat7', name: 'حلويات', image: '', icon: '🍰'),
      Category(id: 'cat8', name: 'منتجات جافة', image: '', icon: '🥫'),
    ];
  }

  /// المنتجات المبدئية (20 منتجاً)
  static List<Product> getProducts() {
    return [
      // خضروات
      Product(
        id: 'prod1',
        name: 'طماطم',
        description: 'طماطم طازجة محلية، مثالية للسلطات والطبخ. حمراء ناضجة وغنية بالفيتامينات.',
        price: 12.50,
        image: AppConstants.defaultImageUrl(1),
        category: 'خضروات',
        stock: 50,
        createdAt: DateTime.now(),
      ),
      Product(
        id: 'prod2',
        name: 'خيار',
        description: 'خيار أخضر طازج ومقرمش، مناسب للسلطات والوجبات الخفيفة.',
        price: 8.00,
        image: AppConstants.defaultImageUrl(2),
        category: 'خضروات',
        stock: 40,
        createdAt: DateTime.now(),
      ),
      Product(
        id: 'prod3',
        name: 'بصل أحمر',
        description: 'بصل أحمر عضوي ذو طعم حلو، ممتاز للسلطات والتتبيل.',
        price: 10.00,
        image: AppConstants.defaultImageUrl(3),
        category: 'خضروات',
        stock: 60,
        createdAt: DateTime.now(),
      ),
      // فواكه
      Product(
        id: 'prod4',
        name: 'تفاح أحمر',
        description: 'تفاح أحمر طازج ومقرمش، غني بالألياف ومثالي كوجبة خفيفة صحية.',
        price: 18.00,
        image: AppConstants.defaultImageUrl(4),
        category: 'فواكه',
        stock: 35,
        createdAt: DateTime.now(),
      ),
      Product(
        id: 'prod5',
        name: 'موز',
        description: 'موز أصفر ناضج وطازج، مصدر ممتاز للبوتاسيوم والطاقة.',
        price: 15.00,
        image: AppConstants.defaultImageUrl(5),
        category: 'فواكه',
        stock: 30,
        createdAt: DateTime.now(),
      ),
      Product(
        id: 'prod6',
        name: 'برتقال',
        description: 'برتقال أبو سرة طازج، غني بفيتامين سي ومثالي للعصير.',
        price: 14.00,
        image: AppConstants.defaultImageUrl(6),
        category: 'فواكه',
        stock: 45,
        createdAt: DateTime.now(),
      ),
      // لحوم
      Product(
        id: 'prod7',
        name: 'دجاج كامل',
        description: 'دجاج بلدي طازج كامل، مناسب للشوي والطبخ. وزن تقريبي 1.5 كجم.',
        price: 85.00,
        image: AppConstants.defaultImageUrl(7),
        category: 'لحوم',
        stock: 20,
        createdAt: DateTime.now(),
      ),
      Product(
        id: 'prod8',
        name: 'لحم بقري',
        description: 'لحم بقري طازج ومقطع شرائح، ممتاز للشوي والطبخ.',
        price: 120.00,
        image: AppConstants.defaultImageUrl(8),
        category: 'لحوم',
        stock: 15,
        createdAt: DateTime.now(),
      ),
      // ألبان
      Product(
        id: 'prod9',
        name: 'حليب طازج',
        description: 'حليب كامل الدسم طازج، مصدر ممتاز للكالسيوم والبروتين. 1 لتر.',
        price: 22.00,
        image: AppConstants.defaultImageUrl(9),
        category: 'ألبان',
        stock: 50,
        createdAt: DateTime.now(),
      ),
      Product(
        id: 'prod10',
        name: 'جبنة بيضاء',
        description: 'جبنة بيضاء طرية ومملحة بشكل خفيف، مثالية للفطور والسلطات. 250 جرام.',
        price: 35.00,
        image: AppConstants.defaultImageUrl(10),
        category: 'ألبان',
        stock: 25,
        createdAt: DateTime.now(),
      ),
      Product(
        id: 'prod11',
        name: 'زبادي',
        description: 'زبادي طبيعي كامل الدسم، غني بالبروبيوتيك. 500 جرام.',
        price: 18.00,
        image: AppConstants.defaultImageUrl(11),
        category: 'ألبان',
        stock: 40,
        createdAt: DateTime.now(),
      ),
      // مخبوزات
      Product(
        id: 'prod12',
        name: 'خبز بلدي',
        description: 'خبز بلدي طازج محمص على الحطب، طعم أصيل لا مثيل له.',
        price: 8.00,
        image: AppConstants.defaultImageUrl(12),
        category: 'مخبوزات',
        stock: 60,
        createdAt: DateTime.now(),
      ),
      Product(
        id: 'prod13',
        name: 'كعك طازج',
        description: 'كعك فاخر طازج من المخبز، ناعم ولذيذ. مثالي مع الشاي.',
        price: 25.00,
        image: AppConstants.defaultImageUrl(13),
        category: 'مخبوزات',
        stock: 30,
        createdAt: DateTime.now(),
      ),
      // مشروبات
      Product(
        id: 'prod14',
        name: 'عصير برتقال',
        description: 'عصير برتقال طبيعي 100% بدون سكر مضاف. 1 لتر.',
        price: 30.00,
        image: AppConstants.defaultImageUrl(14),
        category: 'مشروبات',
        stock: 35,
        createdAt: DateTime.now(),
      ),
      Product(
        id: 'prod15',
        name: 'مياه معدنية',
        description: 'مياه معدنية طبيعية نقية. 1.5 لتر.',
        price: 6.00,
        image: AppConstants.defaultImageUrl(15),
        category: 'مشروبات',
        stock: 100,
        createdAt: DateTime.now(),
      ),
      // حلويات
      Product(
        id: 'prod16',
        name: 'شوكولاتة',
        description: 'شوكولاتة داكنة فاخة 70% كاكاو، غنية بمضادات الأكسدة. 100 جرام.',
        price: 45.00,
        image: AppConstants.defaultImageUrl(16),
        category: 'حلويات',
        stock: 40,
        createdAt: DateTime.now(),
      ),
      Product(
        id: 'prod17',
        name: 'بسكويت',
        description: 'بسكويت بالزبدة مقرمش ولذيذ، مثالي مع الشاي والقهوة. 200 جرام.',
        price: 15.00,
        image: AppConstants.defaultImageUrl(17),
        category: 'حلويات',
        stock: 50,
        createdAt: DateTime.now(),
      ),
      // منتجات جافة
      Product(
        id: 'prod18',
        name: 'أرز بسمتي',
        description: 'أرز بسمتي طويل الحبة، رائحته عطرة وحبته طويلة. 1 كجم.',
        price: 38.00,
        image: AppConstants.defaultImageUrl(18),
        category: 'منتجات جافة',
        stock: 45,
        createdAt: DateTime.now(),
      ),
      Product(
        id: 'prod19',
        name: 'معكرونة',
        description: 'معكرونة إيطالية عالية الجودة من القمح الصلب. 500 جرام.',
        price: 20.00,
        image: AppConstants.defaultImageUrl(19),
        category: 'منتجات جافة',
        stock: 55,
        createdAt: DateTime.now(),
      ),
      Product(
        id: 'prod20',
        name: 'زيت زيتون',
        description: 'زيت زيتون بكر ممتاز من أجود الأنواع، مناسب للطبخ والسلطات. 750 مل.',
        price: 65.00,
        image: AppConstants.defaultImageUrl(20),
        category: 'منتجات جافة',
        stock: 30,
        createdAt: DateTime.now(),
      ),
    ];
  }

  /// صور الإعلانات (Banners)
  static List<String> getBanners() {
    return [
      AppConstants.defaultImageUrl(100, width: 800, height: 400),
      AppConstants.defaultImageUrl(101, width: 800, height: 400),
      AppConstants.defaultImageUrl(102, width: 800, height: 400),
    ];
  }
}
