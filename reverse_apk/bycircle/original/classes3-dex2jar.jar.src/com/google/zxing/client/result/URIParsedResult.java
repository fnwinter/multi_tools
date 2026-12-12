package com.google.zxing.client.result;

public final class URIParsedResult extends ParsedResult {
  private final String title;
  
  private final String uri;
  
  public URIParsedResult(String paramString1, String paramString2) {
    super(ParsedResultType.URI);
    this.uri = massageURI(paramString1);
    this.title = paramString2;
  }
  
  private static boolean isColonFollowedByPortNumber(String paramString, int paramInt) {
    int j = paramInt + 1;
    int i = paramString.indexOf('/', j);
    paramInt = i;
    if (i < 0)
      paramInt = paramString.length(); 
    return ResultParser.isSubstringOfDigits(paramString, j, paramInt - j);
  }
  
  private static String massageURI(String paramString) {
    String str = paramString.trim();
    int i = str.indexOf(':');
    if (i >= 0) {
      paramString = str;
      return isColonFollowedByPortNumber(str, i) ? ("http://" + str) : paramString;
    } 
    return "http://" + str;
  }
  
  public String getDisplayResult() {
    StringBuilder stringBuilder = new StringBuilder(30);
    maybeAppend(this.title, stringBuilder);
    maybeAppend(this.uri, stringBuilder);
    return stringBuilder.toString();
  }
  
  public String getTitle() {
    return this.title;
  }
  
  public String getURI() {
    return this.uri;
  }
  
  @Deprecated
  public boolean isPossiblyMaliciousURI() {
    return URIResultParser.isPossiblyMaliciousURI(this.uri);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\URIParsedResult.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */