package com.baidu.trace.b;

import com.baidu.trace.api.track.CacheTrackInfo;
import com.baidu.trace.az;
import com.baidu.trace.model.LatLng;
import java.util.ArrayList;
import java.util.List;

public final class e {
  private static double a(List<LatLng> paramList) {
    double d1 = 0.0D;
    double d2 = d1;
    if (paramList != null)
      if (paramList.isEmpty()) {
        d2 = d1;
      } else {
        if (paramList.size() < 2)
          return 0.0D; 
        LatLng latLng = paramList.get(0);
        byte b = 1;
        while (true) {
          d2 = d1;
          if (b < paramList.size()) {
            LatLng latLng2 = paramList.get(b);
            d2 = d1;
            LatLng latLng1 = latLng;
            if (g.a(latLng2)) {
              d2 = d1 + g.a(latLng, latLng2);
              latLng1 = latLng2;
            } 
            b++;
            d1 = d2;
            latLng = latLng1;
            continue;
          } 
          break;
        } 
      }  
    return d2;
  }
  
  private static int a(byte[] paramArrayOfbyte, int paramInt) {
    int j = f.a(a(paramArrayOfbyte, 1, 1));
    int i = paramInt + 1;
    for (paramInt = 0; paramInt < j; paramInt++) {
      i = i + 1 + f.a(a(paramArrayOfbyte, 1, i));
      i = i + 2 + f.a(a(paramArrayOfbyte, 2, i), 0);
    } 
    return i - 1;
  }
  
  private static LatLng a(byte[] paramArrayOfbyte, int paramInt, short paramShort) {
    if (f.a(a(paramArrayOfbyte, 2, paramInt + 1), 0) > paramShort && paramShort > 0)
      return null; 
    double d = f.b(a(paramArrayOfbyte, 4, paramInt + 8), 4);
    return new LatLng(f.b(a(paramArrayOfbyte, 4, paramInt + 12), 4) / 600000.0D, d / 600000.0D);
  }
  
  private static LatLng a(byte[] paramArrayOfbyte, short paramShort) {
    byte b;
    String str = f.a(paramArrayOfbyte[0]);
    if (!str.substring(4, 5).equals("1"))
      return null; 
    if (str.substring(3, 4).equals("1")) {
      b = a(paramArrayOfbyte, 1) + 1;
    } else {
      b = 2;
    } 
    return a(paramArrayOfbyte, b, paramShort);
  }
  
  private static List<LatLng> a(ArrayList<az.a> paramArrayList, short paramShort) {
    if (paramArrayList == null || paramArrayList.isEmpty())
      return null; 
    ArrayList<LatLng> arrayList = new ArrayList();
    for (byte b = 0; b < paramArrayList.size(); b++) {
      az.a a = paramArrayList.get(b);
      if (a != null) {
        byte[] arrayOfByte = a.b;
        if (arrayOfByte != null && arrayOfByte.length != 0) {
          d.a(arrayOfByte);
          LatLng latLng = a(arrayOfByte, paramShort);
          if (g.a(latLng))
            arrayList.add(latLng); 
        } 
      } 
    } 
    return arrayList;
  }
  
  public static void a(ArrayList<az.a> paramArrayList, short paramShort, List<CacheTrackInfo> paramList) {
    // Byte code:
    //   0: aload_0
    //   1: ifnull -> 393
    //   4: aload_0
    //   5: invokevirtual isEmpty : ()Z
    //   8: ifeq -> 14
    //   11: goto -> 393
    //   14: aload_0
    //   15: ifnull -> 189
    //   18: aload_0
    //   19: invokevirtual isEmpty : ()Z
    //   22: ifeq -> 28
    //   25: goto -> 189
    //   28: new java/util/ArrayList
    //   31: dup
    //   32: invokespecial <init> : ()V
    //   35: astore #4
    //   37: new java/util/ArrayList
    //   40: dup
    //   41: invokespecial <init> : ()V
    //   44: astore #5
    //   46: iconst_0
    //   47: istore_3
    //   48: iload_3
    //   49: aload_0
    //   50: invokevirtual size : ()I
    //   53: iconst_1
    //   54: isub
    //   55: if_icmpge -> 156
    //   58: aload_0
    //   59: iload_3
    //   60: invokevirtual get : (I)Ljava/lang/Object;
    //   63: checkcast com/baidu/trace/az$a
    //   66: astore #6
    //   68: aload #6
    //   70: ifnonnull -> 76
    //   73: goto -> 150
    //   76: aload_0
    //   77: iload_3
    //   78: iconst_1
    //   79: iadd
    //   80: invokevirtual get : (I)Ljava/lang/Object;
    //   83: checkcast com/baidu/trace/az$a
    //   86: astore #7
    //   88: aload #7
    //   90: ifnonnull -> 96
    //   93: goto -> 150
    //   96: aload #5
    //   98: aload #6
    //   100: invokevirtual add : (Ljava/lang/Object;)Z
    //   103: pop
    //   104: aload #6
    //   106: getfield a : Ljava/lang/String;
    //   109: aload #7
    //   111: getfield a : Ljava/lang/String;
    //   114: invokevirtual equals : (Ljava/lang/Object;)Z
    //   117: ifne -> 150
    //   120: new java/util/ArrayList
    //   123: dup
    //   124: invokespecial <init> : ()V
    //   127: astore #6
    //   129: aload #6
    //   131: aload #5
    //   133: invokevirtual addAll : (Ljava/util/Collection;)Z
    //   136: pop
    //   137: aload #4
    //   139: aload #6
    //   141: invokevirtual add : (Ljava/lang/Object;)Z
    //   144: pop
    //   145: aload #5
    //   147: invokevirtual clear : ()V
    //   150: iinc #3, 1
    //   153: goto -> 48
    //   156: aload #5
    //   158: aload_0
    //   159: aload_0
    //   160: invokevirtual size : ()I
    //   163: iconst_1
    //   164: isub
    //   165: invokevirtual get : (I)Ljava/lang/Object;
    //   168: checkcast com/baidu/trace/az$a
    //   171: invokevirtual add : (Ljava/lang/Object;)Z
    //   174: pop
    //   175: aload #4
    //   177: aload #5
    //   179: invokevirtual add : (Ljava/lang/Object;)Z
    //   182: pop
    //   183: aload #4
    //   185: astore_0
    //   186: goto -> 191
    //   189: aconst_null
    //   190: astore_0
    //   191: aload_0
    //   192: ifnull -> 393
    //   195: aload_0
    //   196: invokevirtual isEmpty : ()Z
    //   199: ifeq -> 205
    //   202: goto -> 393
    //   205: iconst_0
    //   206: istore_3
    //   207: iload_3
    //   208: aload_0
    //   209: invokevirtual size : ()I
    //   212: if_icmpge -> 393
    //   215: aload_0
    //   216: iload_3
    //   217: invokevirtual get : (I)Ljava/lang/Object;
    //   220: checkcast java/util/ArrayList
    //   223: astore #7
    //   225: aload #7
    //   227: ifnull -> 387
    //   230: aload #7
    //   232: invokevirtual isEmpty : ()Z
    //   235: ifne -> 387
    //   238: aload #7
    //   240: ifnull -> 367
    //   243: aload #7
    //   245: invokevirtual isEmpty : ()Z
    //   248: ifeq -> 254
    //   251: goto -> 367
    //   254: new com/baidu/trace/api/track/CacheTrackInfo
    //   257: dup
    //   258: invokespecial <init> : ()V
    //   261: astore #4
    //   263: aload #7
    //   265: iconst_0
    //   266: invokevirtual get : (I)Ljava/lang/Object;
    //   269: checkcast com/baidu/trace/az$a
    //   272: astore #5
    //   274: aload #7
    //   276: aload #7
    //   278: invokevirtual size : ()I
    //   281: iconst_1
    //   282: isub
    //   283: invokevirtual get : (I)Ljava/lang/Object;
    //   286: checkcast com/baidu/trace/az$a
    //   289: astore #6
    //   291: aload #5
    //   293: getfield a : Ljava/lang/String;
    //   296: aload #6
    //   298: getfield a : Ljava/lang/String;
    //   301: invokevirtual equals : (Ljava/lang/Object;)Z
    //   304: ifne -> 310
    //   307: goto -> 367
    //   310: aload #4
    //   312: aload #5
    //   314: getfield a : Ljava/lang/String;
    //   317: invokevirtual setEntityName : (Ljava/lang/String;)V
    //   320: aload #4
    //   322: aload #5
    //   324: getfield c : J
    //   327: invokevirtual setStartTime : (J)V
    //   330: aload #4
    //   332: aload #6
    //   334: getfield c : J
    //   337: invokevirtual setEndTime : (J)V
    //   340: aload #4
    //   342: aload #7
    //   344: invokevirtual size : ()I
    //   347: invokevirtual setTotal : (I)V
    //   350: aload #4
    //   352: aload #7
    //   354: iload_1
    //   355: invokestatic a : (Ljava/util/ArrayList;S)Ljava/util/List;
    //   358: invokestatic a : (Ljava/util/List;)D
    //   361: invokevirtual setCacheDistance : (D)V
    //   364: goto -> 370
    //   367: aconst_null
    //   368: astore #4
    //   370: aload #4
    //   372: ifnonnull -> 378
    //   375: goto -> 387
    //   378: aload_2
    //   379: aload #4
    //   381: invokeinterface add : (Ljava/lang/Object;)Z
    //   386: pop
    //   387: iinc #3, 1
    //   390: goto -> 207
    //   393: return
  }
  
  private static byte[] a(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) {
    byte b = 0;
    if (paramArrayOfbyte == null || paramArrayOfbyte.length <= 0 || paramInt1 <= 0 || paramInt2 < 0)
      return new byte[0]; 
    byte[] arrayOfByte = new byte[paramInt1];
    while (b < paramInt1 && paramInt2 < paramArrayOfbyte.length) {
      arrayOfByte[b] = paramArrayOfbyte[paramInt2];
      b++;
      paramInt2++;
    } 
    return arrayOfByte;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\b\e.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */