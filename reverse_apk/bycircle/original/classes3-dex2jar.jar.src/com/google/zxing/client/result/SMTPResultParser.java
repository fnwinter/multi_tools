package com.google.zxing.client.result;

import com.google.zxing.Result;

public final class SMTPResultParser extends ResultParser {
  public EmailAddressParsedResult parse(Result paramResult) {
    String str2;
    String str1 = getMassagedText(paramResult);
    if (!str1.startsWith("smtp:") && !str1.startsWith("SMTP:"))
      return null; 
    String str3 = str1.substring(5);
    int i = str3.indexOf(':');
    if (i >= 0) {
      str1 = str3.substring(i + 1);
      str3 = str3.substring(0, i);
      i = str1.indexOf(':');
      if (i >= 0) {
        str2 = str1.substring(i + 1);
        str1 = str1.substring(0, i);
      } else {
        str2 = null;
      } 
    } else {
      str1 = null;
      str2 = null;
    } 
    return new EmailAddressParsedResult(new String[] { str3 }, null, null, str1, str2);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\SMTPResultParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */