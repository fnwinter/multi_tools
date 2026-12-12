package com.franmontiel.persistentcookiejar.cache;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import okhttp3.Cookie;

class IdentifiableCookie {
  private Cookie cookie;
  
  IdentifiableCookie(Cookie paramCookie) {
    this.cookie = paramCookie;
  }
  
  static List<IdentifiableCookie> decorateAll(Collection<Cookie> paramCollection) {
    ArrayList<IdentifiableCookie> arrayList = new ArrayList(paramCollection.size());
    Iterator<Cookie> iterator = paramCollection.iterator();
    while (iterator.hasNext())
      arrayList.add(new IdentifiableCookie(iterator.next())); 
    return arrayList;
  }
  
  public boolean equals(Object paramObject) {
    boolean bool = paramObject instanceof IdentifiableCookie;
    boolean bool1 = false;
    if (!bool)
      return false; 
    paramObject = paramObject;
    bool = bool1;
    if (((IdentifiableCookie)paramObject).cookie.name().equals(this.cookie.name())) {
      bool = bool1;
      if (((IdentifiableCookie)paramObject).cookie.domain().equals(this.cookie.domain())) {
        bool = bool1;
        if (((IdentifiableCookie)paramObject).cookie.path().equals(this.cookie.path())) {
          bool = bool1;
          if (((IdentifiableCookie)paramObject).cookie.secure() == this.cookie.secure()) {
            bool = bool1;
            if (((IdentifiableCookie)paramObject).cookie.hostOnly() == this.cookie.hostOnly())
              bool = true; 
          } 
        } 
      } 
    } 
    return bool;
  }
  
  Cookie getCookie() {
    return this.cookie;
  }
  
  public int hashCode() {
    return ((((527 + this.cookie.name().hashCode()) * 31 + this.cookie.domain().hashCode()) * 31 + this.cookie.path().hashCode()) * 31 + (this.cookie.secure() ^ true)) * 31 + (this.cookie.hostOnly() ^ true);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\franmontiel\persistentcookiejar\cache\IdentifiableCookie.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */