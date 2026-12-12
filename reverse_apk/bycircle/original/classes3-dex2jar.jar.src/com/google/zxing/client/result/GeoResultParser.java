package com.google.zxing.client.result;

import com.google.zxing.Result;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class GeoResultParser extends ResultParser {
  private static final Pattern GEO_URL_PATTERN = Pattern.compile("geo:([\\-0-9.]+),([\\-0-9.]+)(?:,([\\-0-9.]+))?(?:\\?(.*))?", 2);
  
  public GeoParsedResult parse(Result paramResult) {
    String str1 = getMassagedText(paramResult);
    Matcher matcher = GEO_URL_PATTERN.matcher(str1);
    if (!matcher.matches())
      return null; 
    String str2 = matcher.group(4);
    try {
      double d = Double.parseDouble(matcher.group(1));
      if (d <= 90.0D && d >= -90.0D) {
        double d1 = Double.parseDouble(matcher.group(2));
        if (d1 <= 180.0D && d1 >= -180.0D) {
          str1 = matcher.group(3);
          double d2 = 0.0D;
          if (str1 != null) {
            d2 = Double.parseDouble(matcher.group(3));
            if (d2 < 0.0D)
              return null; 
          } 
          return new GeoParsedResult(d, d1, d2, str2);
        } 
      } 
    } catch (NumberFormatException numberFormatException) {}
    return null;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\GeoResultParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */