abstract class AppConstants {
  // Replace with your Firebase Hosting URL after deployment
  static const webBaseUrl = 'https://silhouette-boutique.web.app';

  // Firestore collection names
  static const colCustomers  = 'customers';
  static const colOrders     = 'orders';
  static const colOrderItems = 'orderItems';
  static const colPayments   = 'payments';

  // Work type display labels
  static const workTypes = [
    'Stitching', 'Embroidery', 'Alteration',
    'Fall / Pico', 'Custom Design',
  ];

  static const List<String> pakistaniCities = [
    'Lahore', 'Karachi', 'Islamabad', 'Rawalpindi', 'Faisalabad',
    'Multan', 'Peshawar', 'Quetta', 'Sialkot', 'Gujranwala',
    'Hyderabad', 'Bahawalpur', 'Sargodha', 'Sukkur', 'Larkana',
  ];

  // Max orders per page in list views
  static const pageSize = 20;
}