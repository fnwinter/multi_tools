package com.google.zxing.client.result;

public abstract class ParsedResult {
  private final ParsedResultType type;
  
  protected ParsedResult(ParsedResultType paramParsedResultType) {
    this.type = paramParsedResultType;
  }
  
  public static void maybeAppend(String paramString, StringBuilder paramStringBuilder) {
    if (paramString != null && !paramString.isEmpty()) {
      if (paramStringBuilder.length() > 0)
        paramStringBuilder.append('\n'); 
      paramStringBuilder.append(paramString);
    } 
  }
  
  public static void maybeAppend(String[] paramArrayOfString, StringBuilder paramStringBuilder) {
    if (paramArrayOfString != null) {
      int i = paramArrayOfString.length;
      for (byte b = 0; b < i; b++)
        maybeAppend(paramArrayOfString[b], paramStringBuilder); 
    } 
  }
  
  public abstract String getDisplayResult();
  
  public final ParsedResultType getType() {
    return this.type;
  }
  
  public final String toString() {
    return getDisplayResult();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\ParsedResult.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */