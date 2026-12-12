package com.franmontiel.persistentcookiejar.cache;

import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;
import okhttp3.Cookie;

public class SetCookieCache implements CookieCache {
  private Set<IdentifiableCookie> cookies = new HashSet<>();
  
  public void addAll(Collection<Cookie> paramCollection) {
    for (IdentifiableCookie identifiableCookie : IdentifiableCookie.decorateAll(paramCollection)) {
      this.cookies.remove(identifiableCookie);
      this.cookies.add(identifiableCookie);
    } 
  }
  
  public void clear() {
    this.cookies.clear();
  }
  
  public Iterator<Cookie> iterator() {
    return new SetCookieCacheIterator();
  }
  
  private class SetCookieCacheIterator implements Iterator<Cookie> {
    private Iterator<IdentifiableCookie> iterator = SetCookieCache.this.cookies.iterator();
    
    final SetCookieCache this$0;
    
    public boolean hasNext() {
      return this.iterator.hasNext();
    }
    
    public Cookie next() {
      return ((IdentifiableCookie)this.iterator.next()).getCookie();
    }
    
    public void remove() {
      this.iterator.remove();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\franmontiel\persistentcookiejar\cache\SetCookieCache.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */