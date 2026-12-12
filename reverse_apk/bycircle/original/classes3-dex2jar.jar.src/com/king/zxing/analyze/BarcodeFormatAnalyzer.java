package com.king.zxing.analyze;

import com.google.zxing.Binarizer;
import com.google.zxing.BinaryBitmap;
import com.google.zxing.DecodeHintType;
import com.google.zxing.LuminanceSource;
import com.google.zxing.Reader;
import com.google.zxing.Result;
import com.google.zxing.common.GlobalHistogramBinarizer;
import com.google.zxing.common.HybridBinarizer;
import com.king.zxing.DecodeConfig;
import java.util.Map;

public abstract class BarcodeFormatAnalyzer extends AreaRectAnalyzer {
  private Reader mReader;
  
  public BarcodeFormatAnalyzer(DecodeConfig paramDecodeConfig) {
    super(paramDecodeConfig);
    initReader();
  }
  
  public BarcodeFormatAnalyzer(Map<DecodeHintType, Object> paramMap) {
    this((new DecodeConfig()).setHints(paramMap));
  }
  
  private Result decodeInternal(LuminanceSource paramLuminanceSource, boolean paramBoolean) {
    try {
      Reader reader = this.mReader;
      BinaryBitmap binaryBitmap = new BinaryBitmap();
      HybridBinarizer hybridBinarizer = new HybridBinarizer();
      this(paramLuminanceSource);
      this((Binarizer)hybridBinarizer);
      Result result = reader.decode(binaryBitmap, this.mHints);
    } catch (Exception exception1) {
      exception1 = null;
    } 
    Exception exception2 = exception1;
    if (paramBoolean) {
      exception2 = exception1;
      if (exception1 == null)
        try {
          Reader reader = this.mReader;
          BinaryBitmap binaryBitmap = new BinaryBitmap();
          GlobalHistogramBinarizer globalHistogramBinarizer = new GlobalHistogramBinarizer();
          this(paramLuminanceSource);
          this((Binarizer)globalHistogramBinarizer);
          Result result = reader.decode(binaryBitmap, this.mHints);
        } catch (Exception exception) {
          exception2 = exception1;
        }  
    } 
    return (Result)exception2;
  }
  
  private void initReader() {
    this.mReader = createReader();
  }
  
  public Result analyze(byte[] paramArrayOfbyte, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6) {
    // Byte code:
    //   0: aload_0
    //   1: getfield mReader : Lcom/google/zxing/Reader;
    //   4: ifnull -> 327
    //   7: invokestatic currentTimeMillis : ()J
    //   10: lstore #12
    //   12: new com/google/zxing/PlanarYUVLuminanceSource
    //   15: astore #16
    //   17: aload #16
    //   19: aload_1
    //   20: iload_2
    //   21: iload_3
    //   22: iload #4
    //   24: iload #5
    //   26: iload #6
    //   28: iload #7
    //   30: iconst_0
    //   31: invokespecial <init> : ([BIIIIIIZ)V
    //   34: aload_0
    //   35: aload #16
    //   37: aload_0
    //   38: getfield isMultiDecode : Z
    //   41: invokespecial decodeInternal : (Lcom/google/zxing/LuminanceSource;Z)Lcom/google/zxing/Result;
    //   44: astore #15
    //   46: aload #15
    //   48: ifnonnull -> 240
    //   51: aload #15
    //   53: astore #14
    //   55: aload_0
    //   56: getfield mDecodeConfig : Lcom/king/zxing/DecodeConfig;
    //   59: ifnull -> 240
    //   62: aload #15
    //   64: astore #14
    //   66: aload_0
    //   67: getfield mDecodeConfig : Lcom/king/zxing/DecodeConfig;
    //   70: invokevirtual isSupportVerticalCode : ()Z
    //   73: ifeq -> 188
    //   76: aload #15
    //   78: astore #14
    //   80: aload_1
    //   81: arraylength
    //   82: newarray byte
    //   84: astore #17
    //   86: iconst_0
    //   87: istore #8
    //   89: iload #8
    //   91: iload_3
    //   92: if_icmpge -> 139
    //   95: iconst_0
    //   96: istore #9
    //   98: iload #9
    //   100: iload_2
    //   101: if_icmpge -> 133
    //   104: aload #17
    //   106: iload #9
    //   108: iload_3
    //   109: imul
    //   110: iload_3
    //   111: iadd
    //   112: iload #8
    //   114: isub
    //   115: iconst_1
    //   116: isub
    //   117: aload_1
    //   118: iload #8
    //   120: iload_2
    //   121: imul
    //   122: iload #9
    //   124: iadd
    //   125: baload
    //   126: bastore
    //   127: iinc #9, 1
    //   130: goto -> 98
    //   133: iinc #8, 1
    //   136: goto -> 89
    //   139: aload #15
    //   141: astore #14
    //   143: new com/google/zxing/PlanarYUVLuminanceSource
    //   146: astore_1
    //   147: aload #15
    //   149: astore #14
    //   151: aload_1
    //   152: aload #17
    //   154: iload_3
    //   155: iload_2
    //   156: iload #5
    //   158: iload #4
    //   160: iload #7
    //   162: iload #6
    //   164: iconst_0
    //   165: invokespecial <init> : ([BIIIIIIZ)V
    //   168: aload #15
    //   170: astore #14
    //   172: aload_0
    //   173: aload_1
    //   174: aload_0
    //   175: getfield mDecodeConfig : Lcom/king/zxing/DecodeConfig;
    //   178: invokevirtual isSupportVerticalCodeMultiDecode : ()Z
    //   181: invokespecial decodeInternal : (Lcom/google/zxing/LuminanceSource;Z)Lcom/google/zxing/Result;
    //   184: astore_1
    //   185: goto -> 191
    //   188: aload #15
    //   190: astore_1
    //   191: aload_1
    //   192: astore #14
    //   194: aload_1
    //   195: astore #15
    //   197: aload_0
    //   198: getfield mDecodeConfig : Lcom/king/zxing/DecodeConfig;
    //   201: invokevirtual isSupportLuminanceInvert : ()Z
    //   204: ifeq -> 240
    //   207: aload_1
    //   208: astore #14
    //   210: aload_0
    //   211: aload #16
    //   213: invokevirtual invert : ()Lcom/google/zxing/LuminanceSource;
    //   216: aload_0
    //   217: getfield mDecodeConfig : Lcom/king/zxing/DecodeConfig;
    //   220: invokevirtual isSupportLuminanceInvertMultiDecode : ()Z
    //   223: invokespecial decodeInternal : (Lcom/google/zxing/LuminanceSource;Z)Lcom/google/zxing/Result;
    //   226: astore_1
    //   227: aload_1
    //   228: astore #14
    //   230: goto -> 244
    //   233: astore_1
    //   234: aload #14
    //   236: astore_1
    //   237: goto -> 315
    //   240: aload #15
    //   242: astore #14
    //   244: aload #14
    //   246: astore_1
    //   247: aload #14
    //   249: ifnull -> 315
    //   252: invokestatic currentTimeMillis : ()J
    //   255: lstore #10
    //   257: new java/lang/StringBuilder
    //   260: astore_1
    //   261: aload_1
    //   262: invokespecial <init> : ()V
    //   265: aload_1
    //   266: ldc 'Found barcode in '
    //   268: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   271: lload #10
    //   273: lload #12
    //   275: lsub
    //   276: invokevirtual append : (J)Ljava/lang/StringBuilder;
    //   279: ldc ' ms'
    //   281: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   284: invokevirtual toString : ()Ljava/lang/String;
    //   287: iconst_0
    //   288: anewarray java/lang/Object
    //   291: invokestatic d : (Ljava/lang/String;[Ljava/lang/Object;)V
    //   294: aload #14
    //   296: astore_1
    //   297: goto -> 315
    //   300: astore_1
    //   301: aload_0
    //   302: getfield mReader : Lcom/google/zxing/Reader;
    //   305: invokeinterface reset : ()V
    //   310: aload_1
    //   311: athrow
    //   312: astore_1
    //   313: aconst_null
    //   314: astore_1
    //   315: aload_0
    //   316: getfield mReader : Lcom/google/zxing/Reader;
    //   319: invokeinterface reset : ()V
    //   324: goto -> 329
    //   327: aconst_null
    //   328: astore_1
    //   329: aload_1
    //   330: areturn
    //   331: astore_1
    //   332: aload #14
    //   334: astore_1
    //   335: goto -> 315
    // Exception table:
    //   from	to	target	type
    //   7	46	312	java/lang/Exception
    //   7	46	300	finally
    //   55	62	233	java/lang/Exception
    //   55	62	300	finally
    //   66	76	233	java/lang/Exception
    //   66	76	300	finally
    //   80	86	233	java/lang/Exception
    //   80	86	300	finally
    //   143	147	233	java/lang/Exception
    //   143	147	300	finally
    //   151	168	233	java/lang/Exception
    //   151	168	300	finally
    //   172	185	233	java/lang/Exception
    //   172	185	300	finally
    //   197	207	233	java/lang/Exception
    //   197	207	300	finally
    //   210	227	233	java/lang/Exception
    //   210	227	300	finally
    //   252	294	331	java/lang/Exception
    //   252	294	300	finally
  }
  
  public abstract Reader createReader();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\zxing\analyze\BarcodeFormatAnalyzer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */