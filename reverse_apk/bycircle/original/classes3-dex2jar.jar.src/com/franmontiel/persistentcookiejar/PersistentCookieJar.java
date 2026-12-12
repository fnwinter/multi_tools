package com.franmontiel.persistentcookiejar;

import com.franmontiel.persistentcookiejar.cache.CookieCache;
import com.franmontiel.persistentcookiejar.persistence.CookiePersistor;
import java.util.ArrayList;
import java.util.List;
import okhttp3.Cookie;
import okhttp3.HttpUrl;

public class PersistentCookieJar implements ClearableCookieJar {
  private CookieCache cache;
  
  private CookiePersistor persistor;
  
  public PersistentCookieJar(CookieCache paramCookieCache, CookiePersistor paramCookiePersistor) {
    this.cache = paramCookieCache;
    this.persistor = paramCookiePersistor;
    paramCookieCache.addAll(paramCookiePersistor.loadAll());
  }
  
  private static List<Cookie> filterPersistentCookies(List<Cookie> paramList) {
    ArrayList<Cookie> arrayList = new ArrayList();
    for (Cookie cookie : paramList) {
      if (cookie.persistent())
        arrayList.add(cookie); 
    } 
    return arrayList;
  }
  
  private static boolean isCookieExpired(Cookie paramCookie) {
    boolean bool;
    if (paramCookie.expiresAt() < System.currentTimeMillis()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void clear() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield cache : Lcom/franmontiel/persistentcookiejar/cache/CookieCache;
    //   6: invokeinterface clear : ()V
    //   11: aload_0
    //   12: getfield persistor : Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;
    //   15: invokeinterface clear : ()V
    //   20: aload_0
    //   21: monitorexit
    //   22: return
    //   23: astore_1
    //   24: aload_0
    //   25: monitorexit
    //   26: aload_1
    //   27: athrow
    // Exception table:
    //   from	to	target	type
    //   2	20	23	finally
    //   24	26	23	finally
  }
  
  public void clearSession() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield cache : Lcom/franmontiel/persistentcookiejar/cache/CookieCache;
    //   6: invokeinterface clear : ()V
    //   11: aload_0
    //   12: getfield cache : Lcom/franmontiel/persistentcookiejar/cache/CookieCache;
    //   15: aload_0
    //   16: getfield persistor : Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;
    //   19: invokeinterface loadAll : ()Ljava/util/List;
    //   24: invokeinterface addAll : (Ljava/util/Collection;)V
    //   29: aload_0
    //   30: monitorexit
    //   31: return
    //   32: astore_1
    //   33: aload_0
    //   34: monitorexit
    //   35: aload_1
    //   36: athrow
    // Exception table:
    //   from	to	target	type
    //   2	29	32	finally
    //   33	35	32	finally
  }
  
  public List<Cookie> loadForRequest(HttpUrl paramHttpUrl) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/util/ArrayList
    //   5: astore_3
    //   6: aload_3
    //   7: invokespecial <init> : ()V
    //   10: new java/util/ArrayList
    //   13: astore #4
    //   15: aload #4
    //   17: invokespecial <init> : ()V
    //   20: aload_0
    //   21: getfield cache : Lcom/franmontiel/persistentcookiejar/cache/CookieCache;
    //   24: invokeinterface iterator : ()Ljava/util/Iterator;
    //   29: astore #5
    //   31: aload #5
    //   33: invokeinterface hasNext : ()Z
    //   38: ifeq -> 97
    //   41: aload #5
    //   43: invokeinterface next : ()Ljava/lang/Object;
    //   48: checkcast okhttp3/Cookie
    //   51: astore_2
    //   52: aload_2
    //   53: invokestatic isCookieExpired : (Lokhttp3/Cookie;)Z
    //   56: ifeq -> 77
    //   59: aload_3
    //   60: aload_2
    //   61: invokeinterface add : (Ljava/lang/Object;)Z
    //   66: pop
    //   67: aload #5
    //   69: invokeinterface remove : ()V
    //   74: goto -> 31
    //   77: aload_2
    //   78: aload_1
    //   79: invokevirtual matches : (Lokhttp3/HttpUrl;)Z
    //   82: ifeq -> 31
    //   85: aload #4
    //   87: aload_2
    //   88: invokeinterface add : (Ljava/lang/Object;)Z
    //   93: pop
    //   94: goto -> 31
    //   97: aload_0
    //   98: getfield persistor : Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;
    //   101: aload_3
    //   102: invokeinterface removeAll : (Ljava/util/Collection;)V
    //   107: aload_0
    //   108: monitorexit
    //   109: aload #4
    //   111: areturn
    //   112: astore_1
    //   113: aload_0
    //   114: monitorexit
    //   115: aload_1
    //   116: athrow
    // Exception table:
    //   from	to	target	type
    //   2	31	112	finally
    //   31	74	112	finally
    //   77	94	112	finally
    //   97	107	112	finally
    //   113	115	112	finally
  }
  
  public void saveFromResponse(HttpUrl paramHttpUrl, List<Cookie> paramList) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield cache : Lcom/franmontiel/persistentcookiejar/cache/CookieCache;
    //   6: aload_2
    //   7: invokeinterface addAll : (Ljava/util/Collection;)V
    //   12: aload_0
    //   13: getfield persistor : Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;
    //   16: aload_2
    //   17: invokestatic filterPersistentCookies : (Ljava/util/List;)Ljava/util/List;
    //   20: invokeinterface saveAll : (Ljava/util/Collection;)V
    //   25: aload_0
    //   26: monitorexit
    //   27: return
    //   28: astore_1
    //   29: aload_0
    //   30: monitorexit
    //   31: aload_1
    //   32: athrow
    // Exception table:
    //   from	to	target	type
    //   2	25	28	finally
    //   29	31	28	finally
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\franmontiel\persistentcookiejar\PersistentCookieJar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */