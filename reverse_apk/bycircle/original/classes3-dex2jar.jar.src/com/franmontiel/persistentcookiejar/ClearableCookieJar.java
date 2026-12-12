package com.franmontiel.persistentcookiejar;

import okhttp3.CookieJar;

public interface ClearableCookieJar extends CookieJar {
  void clear();
  
  void clearSession();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\franmontiel\persistentcookiejar\ClearableCookieJar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */