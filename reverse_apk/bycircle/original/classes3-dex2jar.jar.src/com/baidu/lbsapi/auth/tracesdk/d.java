package com.baidu.lbsapi.auth.tracesdk;

import android.content.Context;
import java.util.HashMap;
import java.util.Iterator;
import org.json.JSONException;
import org.json.JSONObject;

class d {
  private Context a;
  
  private HashMap b = null;
  
  private a c = null;
  
  protected d(Context paramContext) {
    this.a = paramContext;
  }
  
  private HashMap a(HashMap paramHashMap) {
    HashMap<Object, Object> hashMap = new HashMap<>();
    Iterator<String> iterator = paramHashMap.keySet().iterator();
    while (iterator.hasNext()) {
      String str = ((String)iterator.next()).toString();
      hashMap.put(str, paramHashMap.get(str));
    } 
    return hashMap;
  }
  
  private void a(String paramString) {
    JSONObject jSONObject;
    String str = paramString;
    if (paramString == null)
      str = ""; 
    try {
      JSONObject jSONObject1 = new JSONObject();
      this(str);
      jSONObject = jSONObject1;
      if (!jSONObject1.has("status")) {
        jSONObject1.put("status", -1);
        jSONObject = jSONObject1;
      } 
    } catch (JSONException jSONException) {
      jSONObject = new JSONObject();
      try {
        jSONObject.put("status", -1);
      } catch (JSONException jSONException1) {
        jSONException1.printStackTrace();
      } 
    } 
    a a1 = this.c;
    if (a1 != null)
      a1.a(jSONObject.toString()); 
  }
  
  protected void a(HashMap paramHashMap, a parama) {
    this.b = a(paramHashMap);
    this.c = parama;
    (new Thread(new e(this))).start();
  }
  
  static interface a {
    void a(Object param1Object);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\lbsapi\auth\tracesdk\d.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */