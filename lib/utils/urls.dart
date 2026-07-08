class Urls {
  static String baseurl='https://dummyjson.com';
  static String getproducts='$baseurl/products';
  static String deleteproduct(String id)=>'$baseurl/deleteproduct/$id';
  static String editproduct(String id)=>'$baseurl/editproduct/$id';
  static String createproduct='$baseurl/createproduct';
  

}