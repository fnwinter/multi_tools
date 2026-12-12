package com.baidu.lbsapi.auth.tracesdk;

import android.content.Context;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

class f {
  private Context a;
  
  private List b = null;
  
  private a c = null;
  
  protected f(Context paramContext) {
    this.a = paramContext;
  }
  
  private List a(HashMap paramHashMap, String[] paramArrayOfString) {
    ArrayList<HashMap<Object, Object>> arrayList = new ArrayList();
    if (paramArrayOfString != null && paramArrayOfString.length > 0) {
      for (byte b = 0; b < paramArrayOfString.length; b++) {
        HashMap<Object, Object> hashMap = new HashMap<>();
        Iterator<String> iterator = paramHashMap.keySet().iterator();
        while (iterator.hasNext()) {
          String str = ((String)iterator.next()).toString();
          hashMap.put(str, paramHashMap.get(str));
        } 
        hashMap.put("mcode", paramArrayOfString[b]);
        arrayList.add(hashMap);
      } 
    } else {
      HashMap<Object, Object> hashMap = new HashMap<>();
      Iterator<String> iterator = paramHashMap.keySet().iterator();
      while (iterator.hasNext()) {
        String str = ((String)iterator.next()).toString();
        hashMap.put(str, paramHashMap.get(str));
      } 
      arrayList.add(hashMap);
    } 
    return arrayList;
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
  
  private void a(List<HashMap> paramList) {
    a.a("syncConnect start Thread id = " + String.valueOf(Thread.currentThread().getId()));
    if (paramList == null || paramList.size() == 0) {
      a.c("syncConnect failed,params list is null or size is 0");
      return;
    } 
    ArrayList<String> arrayList = new ArrayList();
    byte b;
    for (b = 0; b < paramList.size(); b++) {
      a.a("syncConnect resuest " + b + "  start!!!");
      HashMap hashMap = paramList.get(b);
      h h = new h(this.a);
      if (h.a()) {
        String str2 = h.a(hashMap);
        String str1 = str2;
        if (str2 == null)
          str1 = ""; 
        a.a("syncConnect resuest " + b + "  result:" + str1);
        arrayList.add(str1);
        try {
          JSONObject jSONObject = new JSONObject();
          this(str1);
          if (jSONObject.has("status") && jSONObject.getInt("status") == 0) {
            a.a("auth end and break");
            a(str1);
            return;
          } 
        } catch (JSONException jSONException) {
          a.a("continue-------------------------------");
        } 
      } else {
        a.a("Current network is not available.");
        arrayList.add(ErrorMessage.a("Current network is not available."));
      } 
      a.a("syncConnect end");
    } 
    a.a("--iiiiii:" + b + "<><>paramList.size():" + paramList.size() + "<><>authResults.size():" + arrayList.size());
    if (paramList.size() > 0 && b == paramList.size() && arrayList.size() > 0 && b == arrayList.size() && --b > 0)
      try {
        JSONObject jSONObject = new JSONObject();
        this(arrayList.get(b));
        if (jSONObject.has("status") && jSONObject.getInt("status") != 0) {
          a.a("i-1 result is not 0,return first result");
          a(arrayList.get(0));
        } 
        return;
      } catch (JSONException jSONException) {
        a(ErrorMessage.a("JSONException:" + jSONException.getMessage()));
      }  
  }
  
  protected void a(HashMap paramHashMap, String[] paramArrayOfString, a parama) {
    this.b = a(paramHashMap, paramArrayOfString);
    this.c = parama;
    (new Thread(new g(this))).start();
  }
  
  static interface a {
    void a(Object param1Object);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\lbsapi\auth\tracesdk\f.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */