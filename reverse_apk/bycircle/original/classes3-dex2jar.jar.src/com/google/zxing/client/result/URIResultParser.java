package com.google.zxing.client.result;

import com.google.zxing.Result;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class URIResultParser extends ResultParser {
  private static final Pattern ALLOWED_URI_CHARS_PATTERN = Pattern.compile("[-._~:/?#\\[\\]@!$&'()*+,;=%A-Za-z0-9]+");
  
  private static final Pattern URL_WITHOUT_PROTOCOL_PATTERN;
  
  private static final Pattern URL_WITH_PROTOCOL_PATTERN;
  
  private static final Pattern USER_IN_HOST = Pattern.compile(":/*([^/@]+)@[^/]+");
  
  static {
    URL_WITH_PROTOCOL_PATTERN = Pattern.compile("[a-zA-Z][a-zA-Z0-9+-.]+:");
    URL_WITHOUT_PROTOCOL_PATTERN = Pattern.compile("([a-zA-Z0-9\\-]+\\.){1,6}[a-zA-Z]{2,}(:\\d{1,5})?(/|\\?|$)");
  }
  
  static boolean isBasicallyValidURI(String paramString) {
    boolean bool = paramString.contains(" ");
    boolean bool1 = false;
    if (bool)
      return false; 
    Matcher matcher2 = URL_WITH_PROTOCOL_PATTERN.matcher(paramString);
    if (matcher2.find() && matcher2.start() == 0)
      return true; 
    Matcher matcher1 = URL_WITHOUT_PROTOCOL_PATTERN.matcher(paramString);
    bool = bool1;
    if (matcher1.find()) {
      bool = bool1;
      if (matcher1.start() == 0)
        bool = true; 
    } 
    return bool;
  }
  
  static boolean isPossiblyMaliciousURI(String paramString) {
    return (!ALLOWED_URI_CHARS_PATTERN.matcher(paramString).matches() || USER_IN_HOST.matcher(paramString).find());
  }
  
  public URIParsedResult parse(Result paramResult) {
    String str = getMassagedText(paramResult);
    if (str.startsWith("URL:") || str.startsWith("URI:"))
      return new URIParsedResult(str.substring(4).trim(), null); 
    str = str.trim();
    return (!isBasicallyValidURI(str) || isPossiblyMaliciousURI(str)) ? null : new URIParsedResult(str, null);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\URIResultParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */