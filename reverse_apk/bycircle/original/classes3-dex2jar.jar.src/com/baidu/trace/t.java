package com.baidu.trace;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

public class t {
  public byte a;
  
  public static void a(String paramString) {
    try {
      JSONArray jSONArray = new JSONArray();
      this(paramString);
      byte b3 = 15;
      byte b2 = 30;
      byte b = 0;
      byte b1;
      for (b1 = 5; b < jSONArray.length(); b1 = b7) {
        byte b5;
        byte b6;
        byte b7;
        JSONObject jSONObject = jSONArray.getJSONObject(b);
        int i = jSONObject.getInt("id");
        byte b4 = (byte)jSONObject.getInt("value");
        if (i != 1) {
          if (i != 2) {
            if (i != 3) {
              if (i != 4) {
                if (i != 12) {
                  b5 = b3;
                  b6 = b2;
                  b7 = b1;
                } else {
                  b5 = b3;
                  b6 = b2;
                  b7 = b1;
                  if (b4 >= az.c) {
                    b5 = b3;
                    b6 = b2;
                    b7 = b4;
                  } 
                } 
              } else {
                ab.s = b4;
                b5 = b3;
                b6 = b2;
                b7 = b1;
              } 
            } else {
              b5 = b3;
              b6 = b2;
              b7 = b1;
              if (b4 >= 5) {
                b5 = b3;
                b6 = b2;
                b7 = b1;
                if (b4 <= 128) {
                  ab.r = b4;
                  b5 = b3;
                  b6 = b2;
                  b7 = b1;
                } 
              } 
            } 
          } else {
            b5 = b3;
            b6 = b2;
            b7 = b1;
            if (b4 >= 2) {
              b5 = b3;
              b6 = b4;
              b7 = b1;
            } 
          } 
        } else {
          b5 = b3;
          b6 = b2;
          b7 = b1;
          if (b4 >= 5) {
            b7 = b1;
            b6 = b2;
            b5 = b4;
          } 
        } 
        b++;
        b3 = b5;
        b2 = b6;
      } 
      ab.p = b3;
      if (b1 != 0 && b2 != 0 && b2 % b1 == 0) {
        az.b = b1 * 1000;
        ab.w = b1;
        bn.i = b2 * 1000;
        ab.q = b2;
        bn.d();
      } 
      return;
    } catch (JSONException jSONException) {
      return;
    } finally {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\t.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */