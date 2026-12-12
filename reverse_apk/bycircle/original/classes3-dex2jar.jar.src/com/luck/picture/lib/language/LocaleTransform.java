package com.luck.picture.lib.language;

import java.util.Locale;

public class LocaleTransform {
  public static Locale getLanguage(int paramInt) {
    switch (paramInt) {
      default:
        return Locale.CHINESE;
      case 13:
        return new Locale("kk", "rKZ");
      case 12:
        return new Locale("cs", "rCZ");
      case 11:
        return new Locale("ru", "rRU");
      case 10:
        return new Locale("ar", "AE");
      case 9:
        return new Locale("pt", "PT");
      case 8:
        return new Locale("es", "ES");
      case 7:
        return new Locale("vi");
      case 6:
        return Locale.JAPAN;
      case 5:
        return Locale.FRANCE;
      case 4:
        return Locale.GERMANY;
      case 3:
        return Locale.KOREA;
      case 2:
        return Locale.ENGLISH;
      case 1:
        break;
    } 
    return Locale.TRADITIONAL_CHINESE;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\language\LocaleTransform.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */