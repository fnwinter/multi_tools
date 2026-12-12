package com.google.zxing.client.result;

public final class TextParsedResult extends ParsedResult {
  private final String language;
  
  private final String text;
  
  public TextParsedResult(String paramString1, String paramString2) {
    super(ParsedResultType.TEXT);
    this.text = paramString1;
    this.language = paramString2;
  }
  
  public String getDisplayResult() {
    return this.text;
  }
  
  public String getLanguage() {
    return this.language;
  }
  
  public String getText() {
    return this.text;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\TextParsedResult.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */