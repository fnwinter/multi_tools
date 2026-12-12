package com.baidu.trace;

import android.text.TextUtils;
import com.baidu.trace.b.a;
import com.baidu.trace.b.f;
import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.ProcessOption;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Map;
import java.util.TreeMap;
import org.json.JSONObject;

public class av {
  public int a = 0;
  
  public int b;
  
  public ArrayList<Integer> c = new ArrayList<>();
  
  private static String a(TreeMap<String, String> paramTreeMap) throws UnsupportedEncodingException {
    StringBuffer stringBuffer = new StringBuffer();
    for (Map.Entry<String, String> entry : paramTreeMap.entrySet())
      stringBuffer.append((String)entry.getKey()).append("=").append((String)entry.getValue()).append("&"); 
    if (stringBuffer.length() > 0)
      stringBuffer.deleteCharAt(stringBuffer.length() - 1); 
    return stringBuffer.toString();
  }
  
  protected static String a(TreeMap<String, String> paramTreeMap, long paramLong, a.c paramc) {
    StringBuffer stringBuffer = new StringBuffer();
    paramTreeMap.put("service_id", String.valueOf(paramLong));
    paramTreeMap.put("os", s.a);
    paramTreeMap.put("sdk_version", s.b);
    paramTreeMap.put("pcn", s.d);
    paramTreeMap.put("token", d.a);
    try {
      paramTreeMap.put("cuid", URLEncoder.encode(s.c, "UTF-8"));
    } catch (Exception exception) {}
    byte b = 0;
    if (paramTreeMap != null && (paramTreeMap.containsKey("entity_name") || paramTreeMap.containsKey("latitude") || paramTreeMap.containsKey("longitude") || paramTreeMap.containsKey("point_list")) && paramTreeMap != null)
      try {
        String str = paramTreeMap.get("entity_name");
        if (str != null && !str.isEmpty()) {
          paramTreeMap.put("entity_name", b(str));
          bool1 = true;
        } else {
          bool1 = false;
        } 
        str = paramTreeMap.get("latitude");
        boolean bool2 = bool1;
        if (str != null) {
          bool2 = bool1;
          if (!str.isEmpty()) {
            paramTreeMap.put("latitude", b(str));
            bool2 = true;
          } 
        } 
        str = paramTreeMap.get("longitude");
        boolean bool1 = bool2;
        if (str != null) {
          bool1 = bool2;
          if (!str.isEmpty()) {
            paramTreeMap.put("longitude", b(str));
            bool1 = true;
          } 
        } 
        str = paramTreeMap.get("point_list");
        bool2 = bool1;
        if (str != null) {
          bool2 = bool1;
          if (!str.isEmpty()) {
            paramTreeMap.put("point_list", b(str));
            bool2 = true;
          } 
        } 
        if (bool2)
          paramTreeMap.put("from_yy_sdk", "1"); 
      } catch (Exception exception) {} 
    try {
      String str1 = a(paramTreeMap);
      String str2 = new String();
      StringBuilder stringBuilder = new StringBuilder();
      this();
      this(stringBuilder.append(str1).append("99754106633f94d350db34d548d6091a").toString());
      byte[] arrayOfByte = MessageDigest.getInstance("MD5").digest(str2.getBytes());
      StringBuffer stringBuffer1 = new StringBuffer();
      this();
      for (byte b1 = b; b1 < arrayOfByte.length; b1++)
        stringBuffer1.append(Integer.toHexString(arrayOfByte[b1] & 0xFF | 0x100).substring(1, 3)); 
      if (a.c.b == paramc)
        str1 = b(paramTreeMap); 
      stringBuffer.append(str1).append("&sign").append("=").append(stringBuffer1.toString());
    } catch (Exception exception) {}
  }
  
  protected static void a(ProcessOption paramProcessOption, TreeMap<String, String> paramTreeMap) {
    String str;
    StringBuffer stringBuffer = new StringBuffer("");
    if (paramProcessOption != null && paramProcessOption.isNeedDenoise()) {
      str = "need_denoise=1";
    } else {
      str = "need_denoise=0";
    } 
    stringBuffer.append(str);
    if (paramProcessOption != null && paramProcessOption.isNeedVacuate()) {
      str = ",need_vacuate=1";
    } else {
      str = ",need_vacuate=0";
    } 
    stringBuffer.append(str);
    if (paramProcessOption != null && paramProcessOption.isNeedMapMatch()) {
      str = ",need_mapmatch=1";
    } else {
      str = ",need_mapmatch=0";
    } 
    stringBuffer.append(str);
    if (paramProcessOption != null && paramProcessOption.getRadiusThreshold() > 0)
      stringBuffer.append(",radius_threshold=").append(paramProcessOption.getRadiusThreshold()); 
    if (paramProcessOption != null && paramProcessOption.getDenoiseStrength() >= 0)
      stringBuffer.append(",denoise_grade=").append(paramProcessOption.getDenoiseStrength()); 
    if (paramProcessOption != null && paramProcessOption.getVacuateStrength() >= 0)
      stringBuffer.append(",vacuate_grade=").append(paramProcessOption.getVacuateStrength()); 
    if (paramProcessOption != null && paramProcessOption.getTransportMode() != null)
      stringBuffer.append(",transport_mode=").append(paramProcessOption.getTransportMode().name()); 
    if (stringBuffer.length() > 0 && stringBuffer.charAt(0) == ',')
      stringBuffer.replace(0, 1, ""); 
    if (!TextUtils.isEmpty(stringBuffer.toString()))
      paramTreeMap.put("process_option", stringBuffer.toString()); 
  }
  
  protected static void a(String paramString) {
    try {
      JSONObject jSONObject = new JSONObject();
      this(paramString);
      if (jSONObject.has("status") && jSONObject.getInt("status") == 0)
        d.a = URLEncoder.encode(jSONObject.getString("token"), "UTF-8"); 
    } catch (Exception exception) {}
  }
  
  protected static boolean a(String paramString, BaseRequest paramBaseRequest, Object paramObject) {
    StringBuilder stringBuilder;
    if (paramBaseRequest == null) {
      stringBuilder = (new StringBuilder()).append(paramString);
      String str = ", request object is null!";
      g.a("BaiduTraceSDK", stringBuilder.append(str).toString());
      return false;
    } 
    if (paramObject == null) {
      stringBuilder = (new StringBuilder()).append((String)stringBuilder);
      String str = ", listener is null!";
      g.a("BaiduTraceSDK", stringBuilder.append(str).toString());
      return false;
    } 
    return true;
  }
  
  private static String b(String paramString) {
    return f.d(TraceJniInterface.getCipherData(paramString.getBytes()));
  }
  
  private static String b(TreeMap<String, String> paramTreeMap) throws UnsupportedEncodingException {
    StringBuffer stringBuffer = new StringBuffer();
    for (Map.Entry<String, String> entry : paramTreeMap.entrySet()) {
      String str = (String)entry.getValue();
      if (!TextUtils.isEmpty(str)) {
        boolean bool = str.contains("%");
        StringBuffer stringBuffer1 = stringBuffer.append((String)entry.getKey()).append("=");
        String str1 = str;
        if (bool)
          str1 = URLEncoder.encode(str, "UTF-8"); 
        stringBuffer1.append(str1).append("&");
      } 
    } 
    if (stringBuffer.length() > 0)
      stringBuffer.deleteCharAt(stringBuffer.length() - 1); 
    return stringBuffer.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\av.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */