package com.baidu.bbalbscesium.k.a;

import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;

public class g {
  private static volatile byte[] a;
  
  public static byte[] a() throws InvalidAlgorithmParameterException, InvalidKeyException, BadPaddingException, IllegalBlockSizeException {
    // Byte code:
    //   0: getstatic com/baidu/bbalbscesium/k/a/g.a : [B
    //   3: ifnonnull -> 257
    //   6: ldc com/baidu/bbalbscesium/k/a/g
    //   8: monitorenter
    //   9: getstatic com/baidu/bbalbscesium/k/a/g.a : [B
    //   12: ifnonnull -> 245
    //   15: invokestatic a : ()[B
    //   18: astore_1
    //   19: bipush #16
    //   21: newarray byte
    //   23: astore_0
    //   24: aload_1
    //   25: iconst_0
    //   26: aload_0
    //   27: iconst_0
    //   28: bipush #16
    //   30: invokestatic arraycopy : (Ljava/lang/Object;ILjava/lang/Object;II)V
    //   33: new com/baidu/bbalbscesium/k/a/c
    //   36: astore_1
    //   37: aload_1
    //   38: invokespecial <init> : ()V
    //   41: aload_1
    //   42: iconst_2
    //   43: aload_0
    //   44: aload_0
    //   45: invokevirtual a : (I[B[B)V
    //   48: aload_1
    //   49: bipush #32
    //   51: newarray byte
    //   53: dup
    //   54: iconst_0
    //   55: ldc -71
    //   57: bastore
    //   58: dup
    //   59: iconst_1
    //   60: ldc -100
    //   62: bastore
    //   63: dup
    //   64: iconst_2
    //   65: ldc -115
    //   67: bastore
    //   68: dup
    //   69: iconst_3
    //   70: ldc 26
    //   72: bastore
    //   73: dup
    //   74: iconst_4
    //   75: ldc 39
    //   77: bastore
    //   78: dup
    //   79: iconst_5
    //   80: ldc -124
    //   82: bastore
    //   83: dup
    //   84: bipush #6
    //   86: ldc 14
    //   88: bastore
    //   89: dup
    //   90: bipush #7
    //   92: ldc 14
    //   94: bastore
    //   95: dup
    //   96: bipush #8
    //   98: ldc -31
    //   100: bastore
    //   101: dup
    //   102: bipush #9
    //   104: ldc -46
    //   106: bastore
    //   107: dup
    //   108: bipush #10
    //   110: ldc -56
    //   112: bastore
    //   113: dup
    //   114: bipush #11
    //   116: ldc 1
    //   118: bastore
    //   119: dup
    //   120: bipush #12
    //   122: ldc 25
    //   124: bastore
    //   125: dup
    //   126: bipush #13
    //   128: ldc -127
    //   130: bastore
    //   131: dup
    //   132: bipush #14
    //   134: ldc -99
    //   136: bastore
    //   137: dup
    //   138: bipush #15
    //   140: ldc -107
    //   142: bastore
    //   143: dup
    //   144: bipush #16
    //   146: ldc -54
    //   148: bastore
    //   149: dup
    //   150: bipush #17
    //   152: ldc 51
    //   154: bastore
    //   155: dup
    //   156: bipush #18
    //   158: ldc 46
    //   160: bastore
    //   161: dup
    //   162: bipush #19
    //   164: ldc 14
    //   166: bastore
    //   167: dup
    //   168: bipush #20
    //   170: ldc 68
    //   172: bastore
    //   173: dup
    //   174: bipush #21
    //   176: ldc -68
    //   178: bastore
    //   179: dup
    //   180: bipush #22
    //   182: ldc -19
    //   184: bastore
    //   185: dup
    //   186: bipush #23
    //   188: ldc 28
    //   190: bastore
    //   191: dup
    //   192: bipush #24
    //   194: ldc 66
    //   196: bastore
    //   197: dup
    //   198: bipush #25
    //   200: ldc 19
    //   202: bastore
    //   203: dup
    //   204: bipush #26
    //   206: ldc -113
    //   208: bastore
    //   209: dup
    //   210: bipush #27
    //   212: ldc 5
    //   214: bastore
    //   215: dup
    //   216: bipush #28
    //   218: ldc 25
    //   220: bastore
    //   221: dup
    //   222: bipush #29
    //   224: ldc -11
    //   226: bastore
    //   227: dup
    //   228: bipush #30
    //   230: ldc -123
    //   232: bastore
    //   233: dup
    //   234: bipush #31
    //   236: ldc 50
    //   238: bastore
    //   239: invokevirtual a : ([B)[B
    //   242: putstatic com/baidu/bbalbscesium/k/a/g.a : [B
    //   245: ldc com/baidu/bbalbscesium/k/a/g
    //   247: monitorexit
    //   248: goto -> 257
    //   251: astore_0
    //   252: ldc com/baidu/bbalbscesium/k/a/g
    //   254: monitorexit
    //   255: aload_0
    //   256: athrow
    //   257: getstatic com/baidu/bbalbscesium/k/a/g.a : [B
    //   260: areturn
    // Exception table:
    //   from	to	target	type
    //   9	245	251	finally
    //   245	248	251	finally
    //   252	255	251	finally
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\k\a\g.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */