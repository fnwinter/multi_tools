package com.baidu.bbalbscesium.j;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class b {
  public static final String c = "upc";
  
  public static final long d = 9000000L;
  
  public static final String e = "isc";
  
  public static final long f = 8000000L;
  
  private a a;
  
  private Map<String, a> b = new HashMap<>();
  
  public b(a parama) {
    this.a = parama;
    for (a a1 : parama.a())
      this.b.put(a1.a(), a1); 
  }
  
  public a a(String paramString) {
    return this.b.get(paramString);
  }
  
  public List<a> a() {
    return new ArrayList<>(this.b.values());
  }
  
  public static interface a {
    List<a> a();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\j\b.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */