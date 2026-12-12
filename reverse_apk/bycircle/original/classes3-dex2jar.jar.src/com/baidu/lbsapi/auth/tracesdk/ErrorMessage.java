package com.baidu.lbsapi.auth.tracesdk;

import org.json.JSONException;
import org.json.JSONObject;

class ErrorMessage {
  static String a(int paramInt, String paramString) {
    JSONObject jSONObject = new JSONObject();
    try {
      jSONObject.put("status", paramInt);
      jSONObject.put("message", paramString);
    } catch (JSONException jSONException) {}
    return jSONObject.toString();
  }
  
  static String a(String paramString) {
    JSONObject jSONObject = new JSONObject();
    try {
      jSONObject.put("status", -1);
      jSONObject.put("message", paramString);
    } catch (JSONException jSONException) {}
    return jSONObject.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\lbsapi\auth\tracesdk\ErrorMessage.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */