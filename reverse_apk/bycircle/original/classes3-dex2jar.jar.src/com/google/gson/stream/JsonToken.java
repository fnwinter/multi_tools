package com.google.gson.stream;

public enum JsonToken {
  BEGIN_ARRAY, BEGIN_OBJECT, BOOLEAN, END_ARRAY, END_DOCUMENT, END_OBJECT, NAME, NULL, NUMBER, STRING;
  
  private static final JsonToken[] $VALUES;
  
  static {
    JsonToken jsonToken2 = new JsonToken("BEGIN_ARRAY", 0);
    BEGIN_ARRAY = jsonToken2;
    JsonToken jsonToken9 = new JsonToken("END_ARRAY", 1);
    END_ARRAY = jsonToken9;
    JsonToken jsonToken1 = new JsonToken("BEGIN_OBJECT", 2);
    BEGIN_OBJECT = jsonToken1;
    JsonToken jsonToken5 = new JsonToken("END_OBJECT", 3);
    END_OBJECT = jsonToken5;
    JsonToken jsonToken10 = new JsonToken("NAME", 4);
    NAME = jsonToken10;
    JsonToken jsonToken8 = new JsonToken("STRING", 5);
    STRING = jsonToken8;
    JsonToken jsonToken7 = new JsonToken("NUMBER", 6);
    NUMBER = jsonToken7;
    JsonToken jsonToken4 = new JsonToken("BOOLEAN", 7);
    BOOLEAN = jsonToken4;
    JsonToken jsonToken6 = new JsonToken("NULL", 8);
    NULL = jsonToken6;
    JsonToken jsonToken3 = new JsonToken("END_DOCUMENT", 9);
    END_DOCUMENT = jsonToken3;
    $VALUES = new JsonToken[] { jsonToken2, jsonToken9, jsonToken1, jsonToken5, jsonToken10, jsonToken8, jsonToken7, jsonToken4, jsonToken6, jsonToken3 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\stream\JsonToken.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */