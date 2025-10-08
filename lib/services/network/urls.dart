class Urls{
  static String _baseUrl = 'http://35.73.30.144:2008/api/v1';

  // All Api End point are here
  static String createProduct = '$_baseUrl/CreateProduct';
  static String readProduct = '$_baseUrl/ReadProduct';
  static String updateProduct( String id ) => '$_baseUrl/UpdateProduct/$id';
  static String deleteProduct( String id ) => '$_baseUrl/DeleteProduct/$id';
}