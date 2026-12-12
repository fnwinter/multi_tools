package com.franmontiel.persistentcookiejar.persistence;

import android.content.Context;
import android.content.SharedPreferences;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import okhttp3.Cookie;

public class SharedPrefsCookiePersistor implements CookiePersistor {
  private final SharedPreferences sharedPreferences;
  
  public SharedPrefsCookiePersistor(Context paramContext) {
    this(paramContext.getSharedPreferences("CookiePersistence", 0));
  }
  
  public SharedPrefsCookiePersistor(SharedPreferences paramSharedPreferences) {
    this.sharedPreferences = paramSharedPreferences;
  }
  
  private static String createCookieKey(Cookie paramCookie) {
    String str;
    StringBuilder stringBuilder = new StringBuilder();
    if (paramCookie.secure()) {
      str = "https";
    } else {
      str = "http";
    } 
    return stringBuilder.append(str).append("://").append(paramCookie.domain()).append(paramCookie.path()).append("|").append(paramCookie.name()).toString();
  }
  
  public void clear() {
    this.sharedPreferences.edit().clear().commit();
  }
  
  public List<Cookie> loadAll() {
    ArrayList<Cookie> arrayList = new ArrayList(this.sharedPreferences.getAll().size());
    Iterator<Map.Entry> iterator = this.sharedPreferences.getAll().entrySet().iterator();
    while (iterator.hasNext()) {
      String str = (String)((Map.Entry)iterator.next()).getValue();
      Cookie cookie = (new SerializableCookie()).decode(str);
      if (cookie != null)
        arrayList.add(cookie); 
    } 
    return arrayList;
  }
  
  public void removeAll(Collection<Cookie> paramCollection) {
    SharedPreferences.Editor editor = this.sharedPreferences.edit();
    Iterator<Cookie> iterator = paramCollection.iterator();
    while (iterator.hasNext())
      editor.remove(createCookieKey(iterator.next())); 
    editor.commit();
  }
  
  public void saveAll(Collection<Cookie> paramCollection) {
    SharedPreferences.Editor editor = this.sharedPreferences.edit();
    for (Cookie cookie : paramCollection)
      editor.putString(createCookieKey(cookie), (new SerializableCookie()).encode(cookie)); 
    editor.commit();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\franmontiel\persistentcookiejar\persistence\SharedPrefsCookiePersistor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */