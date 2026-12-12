package com.franmontiel.persistentcookiejar.persistence;

import java.util.Collection;
import java.util.List;
import okhttp3.Cookie;

public interface CookiePersistor {
  void clear();
  
  List<Cookie> loadAll();
  
  void removeAll(Collection<Cookie> paramCollection);
  
  void saveAll(Collection<Cookie> paramCollection);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\franmontiel\persistentcookiejar\persistence\CookiePersistor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */