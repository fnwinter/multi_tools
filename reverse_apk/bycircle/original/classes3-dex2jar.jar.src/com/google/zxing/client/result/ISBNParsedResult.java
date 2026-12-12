package com.google.zxing.client.result;

public final class ISBNParsedResult extends ParsedResult {
  private final String isbn;
  
  ISBNParsedResult(String paramString) {
    super(ParsedResultType.ISBN);
    this.isbn = paramString;
  }
  
  public String getDisplayResult() {
    return this.isbn;
  }
  
  public String getISBN() {
    return this.isbn;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\ISBNParsedResult.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */