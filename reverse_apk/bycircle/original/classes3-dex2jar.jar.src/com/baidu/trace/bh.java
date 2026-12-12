package com.baidu.trace;

import com.baidu.trace.b.i;
import org.json.JSONObject;

public class bh implements i {
  protected static byte a;
  
  protected static int b;
  
  protected static byte[] c = new byte[32];
  
  protected static byte d;
  
  protected static String e;
  
  public final void a() {
    TraceJniInterface.a().setPushResult(b, a);
  }
  
  public final void a(JSONObject paramJSONObject) {
    bl bl = new bl();
    try {
      bl.a = paramJSONObject.getString("ak");
      bl.b = paramJSONObject.getInt("msg_flag");
      bl.c = (byte)paramJSONObject.getInt("info_type");
      bl.d = paramJSONObject.getString("info_content");
      bm.a().a(bl, paramJSONObject.getLong("time_flag"));
      return;
    } catch (Exception exception) {
      return;
    } finally {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\bh.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */