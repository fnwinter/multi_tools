package com.google.zxing.client.result;

import com.google.zxing.Result;

public final class BookmarkDoCoMoResultParser extends AbstractDoCoMoResultParser {
  public URIParsedResult parse(Result paramResult) {
    URIParsedResult uRIParsedResult;
    String str3 = paramResult.getText();
    boolean bool = str3.startsWith("MEBKM:");
    paramResult = null;
    if (!bool)
      return null; 
    String str1 = matchSingleDoCoMoPrefixedField("TITLE:", str3, true);
    String[] arrayOfString = matchDoCoMoPrefixedField("URL:", str3);
    if (arrayOfString == null)
      return null; 
    String str2 = arrayOfString[0];
    if (URIResultParser.isBasicallyValidURI(str2))
      uRIParsedResult = new URIParsedResult(str2, str1); 
    return uRIParsedResult;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\BookmarkDoCoMoResultParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */