package com.baidu.trace;

import android.content.Context;
import android.content.SharedPreferences;
import android.preference.PreferenceManager;
import android.text.TextUtils;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;

public final class u {
  private SharedPreferences a;
  
  private Map<String, String> b;
  
  private Set<String> c;
  
  public u(Context paramContext) {
    this.a = PreferenceManager.getDefaultSharedPreferences(paramContext);
    this.b = new ConcurrentHashMap<>();
    this.c = new HashSet<>();
  }
  
  public final String a(String paramString) {
    if (!this.b.containsKey(paramString)) {
      String str = this.a.getString(paramString, null);
      if (TextUtils.isEmpty(str))
        return null; 
      this.b.put(paramString, str);
    } 
    return this.b.get(paramString);
  }
  
  public final void a() {
    SharedPreferences.Editor editor = this.a.edit();
    for (String str : this.c) {
      if (str != null) {
        String str1 = this.b.get(str);
        if (str1 == null) {
          editor.remove(str);
          continue;
        } 
        editor.putString(str, str1);
      } 
    } 
    editor.apply();
    this.c.clear();
  }
  
  public final void a(String paramString1, String paramString2) {
    if (paramString2 == null)
      return; 
    this.b.put(paramString1, paramString2);
    if (!this.c.contains(paramString1))
      this.c.add(paramString1); 
  }
  
  protected final void b() {
    Map<String, String> map = this.b;
    if (map != null) {
      map.clear();
      this.b = null;
    } 
    Set<String> set = this.c;
    if (set != null) {
      set.clear();
      this.c = null;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trac\\u.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */