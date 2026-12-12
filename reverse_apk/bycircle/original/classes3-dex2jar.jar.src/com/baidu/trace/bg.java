package com.baidu.trace;

import com.baidu.trace.b.f;
import com.baidu.trace.b.i;
import java.io.DataInputStream;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONObject;

public final class bg {
  private static int a;
  
  private static Map<Short, i> b;
  
  protected static void a() {
    if (b == null)
      b = new HashMap<>(); 
  }
  
  public static boolean a(DataInputStream paramDataInputStream) throws Exception {
    byte[] arrayOfByte = new byte[1];
    arrayOfByte[0] = 0;
    boolean bool = true;
    while (true) {
      if (bool)
        if (arrayOfByte[0] == 0 && paramDataInputStream.read(arrayOfByte) <= 0) {
          int i = a + 1;
          a = i;
          if (i >= 10) {
            a = 0;
            return false;
          } 
        } else {
          if (arrayOfByte[0] != -1) {
            int i = a + 1;
            a = i;
            if (i >= 10) {
              a = 0;
              return false;
            } 
            continue;
          } 
          a = 0;
          byte[] arrayOfByte1 = new byte[4];
          if (paramDataInputStream.read(arrayOfByte1) >= 4) {
            if ("YING".equals(new String(arrayOfByte1))) {
              byte[] arrayOfByte2 = new byte[2];
              if (paramDataInputStream.read(arrayOfByte2) >= 2) {
                short s = f.a(arrayOfByte2, 0);
                if (s > 2) {
                  short s1 = (short)(s - 2);
                  int j = s1 + 1;
                  byte[] arrayOfByte3 = new byte[j];
                  int i = paramDataInputStream.read(arrayOfByte3);
                  if (i >= s1) {
                    if (i <= s1 || arrayOfByte3[s1] != -1)
                      bool = false; 
                    byte[] arrayOfByte4 = new byte[s1 + 7];
                    arrayOfByte4[0] = arrayOfByte[0];
                    if (bool) {
                      arrayOfByte[0] = arrayOfByte3[s1];
                    } else {
                      arrayOfByte[0] = 0;
                    } 
                    i = 1;
                    byte b = 0;
                    while (b < 4) {
                      arrayOfByte4[i] = arrayOfByte1[b];
                      b++;
                      i++;
                    } 
                    b = 0;
                    while (b < 2) {
                      arrayOfByte4[i] = arrayOfByte2[b];
                      b++;
                      i++;
                    } 
                    b = 0;
                    while (b < j && b < s1) {
                      arrayOfByte4[i] = arrayOfByte3[b];
                      b++;
                      i++;
                    } 
                    arrayOfByte4 = TraceJniInterface.a().parseResponseProtocolData(arrayOfByte4);
                    if (arrayOfByte4 != null && arrayOfByte4.length != 0) {
                      String str = new String(arrayOfByte4);
                      try {
                        i i1;
                        JSONObject jSONObject = new JSONObject();
                        this(str);
                        short s2 = (short)jSONObject.getInt("business_id");
                        Map<Short, i> map = b;
                        if (map != null && map.containsKey(Short.valueOf(s2))) {
                          i1 = b.get(Short.valueOf(s2));
                        } else {
                          i1 = (i)Class.forName(p.a.get(Short.valueOf(s2))).newInstance();
                          b.put(Short.valueOf(s2), i1);
                        } 
                        i1.a(jSONObject);
                        continue;
                      } catch (Exception exception) {
                      
                      } finally {}
                    } 
                    return false;
                  } 
                  return true;
                } 
                continue;
              } 
              return true;
            } 
            continue;
          } 
        }  
      return true;
    } 
  }
  
  public static byte[] a(short paramShort, int paramInt) {
    // Byte code:
    //   0: getstatic com/baidu/trace/bg.b : Ljava/util/Map;
    //   3: astore #4
    //   5: aconst_null
    //   6: astore_2
    //   7: aconst_null
    //   8: astore_3
    //   9: aload #4
    //   11: ifnull -> 47
    //   14: aload #4
    //   16: iload_0
    //   17: invokestatic valueOf : (S)Ljava/lang/Short;
    //   20: invokeinterface containsKey : (Ljava/lang/Object;)Z
    //   25: ifeq -> 47
    //   28: getstatic com/baidu/trace/bg.b : Ljava/util/Map;
    //   31: iload_0
    //   32: invokestatic valueOf : (S)Ljava/lang/Short;
    //   35: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   40: checkcast com/baidu/trace/b/i
    //   43: astore_2
    //   44: goto -> 80
    //   47: getstatic com/baidu/trace/p.a : Ljava/util/Map;
    //   50: iload_0
    //   51: invokestatic valueOf : (S)Ljava/lang/Short;
    //   54: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   59: checkcast java/lang/String
    //   62: astore #4
    //   64: aload #4
    //   66: invokestatic forName : (Ljava/lang/String;)Ljava/lang/Class;
    //   69: invokevirtual newInstance : ()Ljava/lang/Object;
    //   72: checkcast com/baidu/trace/b/i
    //   75: astore #4
    //   77: aload #4
    //   79: astore_2
    //   80: aload_2
    //   81: invokeinterface a : ()V
    //   86: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   89: iload_0
    //   90: iload_1
    //   91: invokevirtual buildRequestProtocolData : (SI)[B
    //   94: astore_2
    //   95: aload_2
    //   96: astore_3
    //   97: aload_2
    //   98: ifnull -> 135
    //   101: new java/lang/StringBuffer
    //   104: dup
    //   105: invokespecial <init> : ()V
    //   108: astore #4
    //   110: iconst_0
    //   111: istore_1
    //   112: aload_2
    //   113: astore_3
    //   114: iload_1
    //   115: aload_2
    //   116: arraylength
    //   117: if_icmpge -> 135
    //   120: aload #4
    //   122: aload_2
    //   123: iload_1
    //   124: baload
    //   125: invokevirtual append : (I)Ljava/lang/StringBuffer;
    //   128: pop
    //   129: iinc #1, 1
    //   132: goto -> 112
    //   135: aload_3
    //   136: areturn
    //   137: astore_3
    //   138: aload_2
    //   139: astore_3
    //   140: goto -> 135
    //   143: astore_2
    //   144: aload_3
    //   145: astore_2
    //   146: goto -> 95
    // Exception table:
    //   from	to	target	type
    //   64	77	137	java/lang/Exception
    //   86	95	143	java/lang/Exception
  }
  
  protected static void b() {
    Map<Short, i> map = b;
    if (map != null) {
      map.clear();
      b = null;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\bg.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */