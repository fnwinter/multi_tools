package com.blankj.utilcode.util;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

public final class JsonUtils {
  private static final byte TYPE_BOOLEAN = 0;
  
  private static final byte TYPE_DOUBLE = 3;
  
  private static final byte TYPE_INT = 1;
  
  private static final byte TYPE_JSON_ARRAY = 6;
  
  private static final byte TYPE_JSON_OBJECT = 5;
  
  private static final byte TYPE_LONG = 2;
  
  private static final byte TYPE_STRING = 4;
  
  private JsonUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static String formatJson(String paramString) {
    return formatJson(paramString, 4);
  }
  
  public static String formatJson(String paramString, int paramInt) {
    try {
      int i = paramString.length();
      for (byte b = 0; b < i; b++) {
        char c = paramString.charAt(b);
        if (c == '{') {
          JSONObject jSONObject = new JSONObject();
          this(paramString);
          return jSONObject.toString(paramInt);
        } 
        if (c == '[') {
          JSONArray jSONArray = new JSONArray();
          this(paramString);
          return jSONArray.toString(paramInt);
        } 
        boolean bool = Character.isWhitespace(c);
        if (!bool)
          return paramString; 
      } 
    } catch (JSONException jSONException) {
      jSONException.printStackTrace();
    } 
    return paramString;
  }
  
  public static boolean getBoolean(String paramString1, String paramString2) {
    return getBoolean(paramString1, paramString2, false);
  }
  
  public static boolean getBoolean(String paramString1, String paramString2, boolean paramBoolean) {
    return ((Boolean)getValueByType(paramString1, paramString2, Boolean.valueOf(paramBoolean), (byte)0)).booleanValue();
  }
  
  public static boolean getBoolean(JSONObject paramJSONObject, String paramString) {
    return getBoolean(paramJSONObject, paramString, false);
  }
  
  public static boolean getBoolean(JSONObject paramJSONObject, String paramString, boolean paramBoolean) {
    return ((Boolean)getValueByType(paramJSONObject, paramString, Boolean.valueOf(paramBoolean), (byte)0)).booleanValue();
  }
  
  public static double getDouble(String paramString1, String paramString2) {
    return getDouble(paramString1, paramString2, -1.0D);
  }
  
  public static double getDouble(String paramString1, String paramString2, double paramDouble) {
    return ((Double)getValueByType(paramString1, paramString2, Double.valueOf(paramDouble), (byte)3)).doubleValue();
  }
  
  public static double getDouble(JSONObject paramJSONObject, String paramString) {
    return getDouble(paramJSONObject, paramString, -1.0D);
  }
  
  public static double getDouble(JSONObject paramJSONObject, String paramString, double paramDouble) {
    return ((Double)getValueByType(paramJSONObject, paramString, Double.valueOf(paramDouble), (byte)3)).doubleValue();
  }
  
  public static int getInt(String paramString1, String paramString2) {
    return getInt(paramString1, paramString2, -1);
  }
  
  public static int getInt(String paramString1, String paramString2, int paramInt) {
    return ((Integer)getValueByType(paramString1, paramString2, Integer.valueOf(paramInt), (byte)1)).intValue();
  }
  
  public static int getInt(JSONObject paramJSONObject, String paramString) {
    return getInt(paramJSONObject, paramString, -1);
  }
  
  public static int getInt(JSONObject paramJSONObject, String paramString, int paramInt) {
    return ((Integer)getValueByType(paramJSONObject, paramString, Integer.valueOf(paramInt), (byte)1)).intValue();
  }
  
  public static JSONArray getJSONArray(String paramString1, String paramString2, JSONArray paramJSONArray) {
    return getValueByType(paramString1, paramString2, paramJSONArray, (byte)6);
  }
  
  public static JSONArray getJSONArray(JSONObject paramJSONObject, String paramString, JSONArray paramJSONArray) {
    return getValueByType(paramJSONObject, paramString, paramJSONArray, (byte)6);
  }
  
  public static JSONObject getJSONObject(String paramString1, String paramString2, JSONObject paramJSONObject) {
    return getValueByType(paramString1, paramString2, paramJSONObject, (byte)5);
  }
  
  public static JSONObject getJSONObject(JSONObject paramJSONObject1, String paramString, JSONObject paramJSONObject2) {
    return getValueByType(paramJSONObject1, paramString, paramJSONObject2, (byte)5);
  }
  
  public static long getLong(String paramString1, String paramString2) {
    return getLong(paramString1, paramString2, -1L);
  }
  
  public static long getLong(String paramString1, String paramString2, long paramLong) {
    return ((Long)getValueByType(paramString1, paramString2, Long.valueOf(paramLong), (byte)2)).longValue();
  }
  
  public static long getLong(JSONObject paramJSONObject, String paramString) {
    return getLong(paramJSONObject, paramString, -1L);
  }
  
  public static long getLong(JSONObject paramJSONObject, String paramString, long paramLong) {
    return ((Long)getValueByType(paramJSONObject, paramString, Long.valueOf(paramLong), (byte)2)).longValue();
  }
  
  public static String getString(String paramString1, String paramString2) {
    return getString(paramString1, paramString2, "");
  }
  
  public static String getString(String paramString1, String paramString2, String paramString3) {
    return getValueByType(paramString1, paramString2, paramString3, (byte)4);
  }
  
  public static String getString(JSONObject paramJSONObject, String paramString) {
    return getString(paramJSONObject, paramString, "");
  }
  
  public static String getString(JSONObject paramJSONObject, String paramString1, String paramString2) {
    return getValueByType(paramJSONObject, paramString1, paramString2, (byte)4);
  }
  
  private static <T> T getValueByType(String paramString1, String paramString2, T paramT, byte paramByte) {
    if (paramString1 != null && paramString1.length() != 0 && paramString2 != null && paramString2.length() != 0)
      try {
        JSONObject jSONObject = new JSONObject();
        this(paramString1);
        return (T)getValueByType(jSONObject, paramString2, (String)paramT, paramByte);
      } catch (JSONException jSONException) {
        jSONException.printStackTrace();
      }  
    return paramT;
  }
  
  private static <T> T getValueByType(JSONObject paramJSONObject, String paramString, T paramT, byte paramByte) {
    if (paramJSONObject == null || paramString == null || paramString.length() == 0)
      return paramT; 
    if (paramByte == 0) {
      try {
        Boolean bool = Boolean.valueOf(paramJSONObject.getBoolean(paramString));
      } catch (JSONException jSONException) {}
    } else {
      Integer integer;
      if (paramByte == 1) {
        integer = Integer.valueOf(jSONException.getInt(paramString));
      } else {
        Long long_;
        if (paramByte == 2) {
          long_ = Long.valueOf(integer.getLong(paramString));
        } else {
          Double double_;
          if (paramByte == 3) {
            double_ = Double.valueOf(long_.getDouble(paramString));
          } else {
            String str;
            if (paramByte == 4) {
              str = double_.getString(paramString);
            } else {
              JSONObject jSONObject;
              if (paramByte == 5) {
                jSONObject = str.getJSONObject(paramString);
              } else {
                return (T)((paramByte == 6) ? jSONObject.getJSONArray(paramString) : (Object)paramT);
              } 
            } 
          } 
        } 
      } 
    } 
    return (T)jSONException;
  }
  
  public static <T> boolean isJSONArray(T paramT) {
    return paramT instanceof JSONArray;
  }
  
  public static <T> boolean isJSONObject(T paramT) {
    return paramT instanceof JSONObject;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\JsonUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */