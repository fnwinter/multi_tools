package com.baidu.trace;

import android.content.Context;
import com.baidu.lbsapi.auth.tracesdk.LBSAuthManager;
import com.baidu.trace.b.g;
import com.baidu.trace.b.h;
import com.baidu.trace.b.i;
import org.json.JSONObject;

public class ab implements i {
  protected static String a = "";
  
  protected static long b = 0L;
  
  protected static String c = "";
  
  protected static String d = "";
  
  protected static String e = "";
  
  protected static String f = "";
  
  protected static String g = "";
  
  protected static String h = "";
  
  protected static String i = "";
  
  protected static String j = "";
  
  protected static String k = "";
  
  protected static String l = "";
  
  protected static String m = "";
  
  protected static byte n = 0;
  
  protected static byte o = 0;
  
  protected static byte p = 15;
  
  protected static byte q = 30;
  
  protected static byte r = 0;
  
  protected static byte s = 1;
  
  protected static byte t = 0;
  
  protected static byte u = 0;
  
  protected static byte v = 0;
  
  protected static byte w = 5;
  
  public static byte x;
  
  protected static void a(Context paramContext) {
    k = LBSAuthManager.getInstance(paramContext).getCUID();
    j = g.c();
    f = h.c;
    g = "3.2.2";
    l = h.a;
    m = h.b;
  }
  
  public final void a() {}
  
  public final void a(JSONObject paramJSONObject) {
    bi.b = 0;
    ae ae = new ae();
    try {
      ae.a = (byte)paramJSONObject.getInt("operat_result");
      ae.i = (byte)paramJSONObject.getInt("is_activated");
      ae.b = (byte)paramJSONObject.getInt("heartbeat_period");
      ae.c = (byte)paramJSONObject.getInt("packed_data_transmit_period");
      ae.d = (byte)paramJSONObject.getInt("packed_data_capacity");
      ae.e = (byte)paramJSONObject.getInt("packed_data_need_response");
      ae.f = (byte)paramJSONObject.getInt("module_switch");
      ae.g = (byte)paramJSONObject.getInt("sensor_wakeup_threshold");
      ae.h = (byte)paramJSONObject.getInt("volume_size");
      ae.j = (byte)paramJSONObject.getInt("location_info_sample_period");
      ae.k = (byte)paramJSONObject.getInt("ext_info_wifi_counts");
    } catch (Exception exception) {
    
    } finally {}
    bm.a().a(ae);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\ab.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */