package com.socks.library.klog;

import android.util.Log;
import com.socks.library.KLog;
import com.socks.library.KLogUtil;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

public class JsonLog {
  public static void printJson(String paramString1, String paramString2, String paramString3) {
    String str;
    try {
      if (paramString2.startsWith("{")) {
        JSONObject jSONObject = new JSONObject();
        this(paramString2);
        str = jSONObject.toString(4);
      } else {
        str = paramString2;
        if (paramString2.startsWith("[")) {
          JSONArray jSONArray = new JSONArray();
          this(paramString2);
          String str1 = jSONArray.toString(4);
        } 
      } 
    } catch (JSONException jSONException) {
      str = paramString2;
    } 
    KLogUtil.printLine(paramString1, true);
    for (String paramString3 : (paramString3 + KLog.LINE_SEPARATOR + str).split(KLog.LINE_SEPARATOR))
      Log.d(paramString1, "║ " + paramString3); 
    KLogUtil.printLine(paramString1, false);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\socks\library\klog\JsonLog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */