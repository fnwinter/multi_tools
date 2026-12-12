package com.google.zxing.client.result;

public enum ParsedResultType {
  ADDRESSBOOK, CALENDAR, EMAIL_ADDRESS, GEO, ISBN, PRODUCT, SMS, TEL, TEXT, URI, VIN, WIFI;
  
  private static final ParsedResultType[] $VALUES;
  
  static {
    ParsedResultType parsedResultType10 = new ParsedResultType("ADDRESSBOOK", 0);
    ADDRESSBOOK = parsedResultType10;
    ParsedResultType parsedResultType1 = new ParsedResultType("EMAIL_ADDRESS", 1);
    EMAIL_ADDRESS = parsedResultType1;
    ParsedResultType parsedResultType11 = new ParsedResultType("PRODUCT", 2);
    PRODUCT = parsedResultType11;
    ParsedResultType parsedResultType8 = new ParsedResultType("URI", 3);
    URI = parsedResultType8;
    ParsedResultType parsedResultType9 = new ParsedResultType("TEXT", 4);
    TEXT = parsedResultType9;
    ParsedResultType parsedResultType3 = new ParsedResultType("GEO", 5);
    GEO = parsedResultType3;
    ParsedResultType parsedResultType2 = new ParsedResultType("TEL", 6);
    TEL = parsedResultType2;
    ParsedResultType parsedResultType4 = new ParsedResultType("SMS", 7);
    SMS = parsedResultType4;
    ParsedResultType parsedResultType7 = new ParsedResultType("CALENDAR", 8);
    CALENDAR = parsedResultType7;
    ParsedResultType parsedResultType5 = new ParsedResultType("WIFI", 9);
    WIFI = parsedResultType5;
    ParsedResultType parsedResultType6 = new ParsedResultType("ISBN", 10);
    ISBN = parsedResultType6;
    ParsedResultType parsedResultType12 = new ParsedResultType("VIN", 11);
    VIN = parsedResultType12;
    $VALUES = new ParsedResultType[] { 
        parsedResultType10, parsedResultType1, parsedResultType11, parsedResultType8, parsedResultType9, parsedResultType3, parsedResultType2, parsedResultType4, parsedResultType7, parsedResultType5, 
        parsedResultType6, parsedResultType12 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\ParsedResultType.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */