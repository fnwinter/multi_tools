package com.franmontiel.persistentcookiejar.cache;

import java.util.Collection;
import okhttp3.Cookie;

public interface CookieCache extends Iterable<Cookie> {
  void addAll(Collection<Cookie> paramCollection);
  
  void clear();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\franmontiel\persistentcookiejar\cache\CookieCache.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */