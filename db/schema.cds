namespace custdetails;
entity Customers{
    key ID : Integer;
    to_orders : Association to many Orders on to_orders.CUSTOMERID = ID;
    NAME : String;
    CITY : String;
}
entity Orders{
    KEY ORDERID : Integer ;
    ID : Integer;
    CUSTOMERID : Integer;
    to_items : Association to many OrderItems on to_items.ORDERID = ORDERID;
    STATUS : String;

}
entity OrderItems{
    key ID : Integer;
    ORDERID : Integer;
    PRODUCT : String;
    QUANTITY : Integer;
    @UI.IsImageURL
    itemImageUrl : String;

}