class Applinkapi {
  static const String server = "http://192.168.8.145:5090/api/eccomerce";
  static const String getimageStatic =
      "http://192.168.8.145:5090/api/Images/GetImage";
  static const String AllCat = "http://192.168.8.145:5090/api/Categorles";
  static const String StaticItems = "http://192.168.8.145:5090/api/Items";
  static const String staticfavorite = "http://192.168.8.145:5090/api/Favorete";
  static const String staticCart = "http://192.168.8.145:5090/api/Cart";
  //http://192.168.8.133:5090/api/Cart/Items_ID/1
  //=======================Images==========================
  /* static const String imageCategores ="";
static const String imageItems ="";
 */
  //=============================================================
  static const String getallusers = "$server/All";
  static const String getuserbyid = "$server/GetById";

  //===========================Auth===========================
  static const String adduser = "$server/Add";
  static const String login = "$server/login";

  //===========================ForgetPassword===========================
  static const String ResetPassword = "$server/ResetPassword";

  //HomePagehttp://192.168.8.133:5090/api/Items/AllItems

  //Categorles
  static const String CategorlesData = "$AllCat/AllCategorles";
  //Items
  // ignore: constant_identifier_names
  static const String AllItems = "$StaticItems/AllItems";
  static const String GetAllcateforyItemswithdescount =
      "$StaticItems/AllItemsWithDescount";
  static const String GetItemsByCategoryId = "$StaticItems/category";

  //Favorite
  static const String FavoriteAdd = "$staticfavorite/Add";
  static const String FavoriteRemove = "$staticfavorite";
  static const String GetFavoritebyuserid = "$staticfavorite/userid";
  static const String DeleteByFavoriteID = "$staticfavorite/FavorieID";

  //cart
  static const String CartAdd = "$staticCart/Add";
  static const String CartDelete = "$staticCart";
  static const String GetCartbyItemID = "$staticCart/Items_ID";
  static const String GetCountItems = "$staticCart";
  static const String GetAllCartInfo = "$staticCart/All";
  static const String GetTatalByuserID = "$staticCart/GetTatalByuserID";

  //search

    static const String search = "$StaticItems/FelterItemName";

}

//http://192.168.8.145:5090/api/Items/FelterItemName/