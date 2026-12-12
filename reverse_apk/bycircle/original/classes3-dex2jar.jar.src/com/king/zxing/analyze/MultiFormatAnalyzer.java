package com.king.zxing.analyze;

import com.google.zxing.Binarizer;
import com.google.zxing.BinaryBitmap;
import com.google.zxing.DecodeHintType;
import com.google.zxing.LuminanceSource;
import com.google.zxing.MultiFormatReader;
import com.google.zxing.Result;
import com.google.zxing.common.GlobalHistogramBinarizer;
import com.google.zxing.common.HybridBinarizer;
import com.king.zxing.DecodeConfig;
import java.util.Map;

public class MultiFormatAnalyzer extends AreaRectAnalyzer {
  MultiFormatReader mReader;
  
  public MultiFormatAnalyzer() {
    this((DecodeConfig)null);
  }
  
  public MultiFormatAnalyzer(DecodeConfig paramDecodeConfig) {
    super(paramDecodeConfig);
    initReader();
  }
  
  public MultiFormatAnalyzer(Map<DecodeHintType, Object> paramMap) {
    this((new DecodeConfig()).setHints(paramMap));
  }
  
  private Result decodeInternal(LuminanceSource paramLuminanceSource, boolean paramBoolean) {
    try {
      MultiFormatReader multiFormatReader = this.mReader;
      BinaryBitmap binaryBitmap = new BinaryBitmap();
      HybridBinarizer hybridBinarizer = new HybridBinarizer();
      this(paramLuminanceSource);
      this((Binarizer)hybridBinarizer);
      Result result = multiFormatReader.decodeWithState(binaryBitmap);
    } catch (Exception exception1) {
      exception1 = null;
    } 
    Exception exception2 = exception1;
    if (paramBoolean) {
      exception2 = exception1;
      if (exception1 == null)
        try {
          MultiFormatReader multiFormatReader = this.mReader;
          BinaryBitmap binaryBitmap = new BinaryBitmap();
          GlobalHistogramBinarizer globalHistogramBinarizer = new GlobalHistogramBinarizer();
          this(paramLuminanceSource);
          this((Binarizer)globalHistogramBinarizer);
          Result result = multiFormatReader.decodeWithState(binaryBitmap);
        } catch (Exception exception) {
          exception2 = exception1;
        }  
    } 
    return (Result)exception2;
  }
  
  private void initReader() {
    this.mReader = new MultiFormatReader();
  }
  
  public Result analyze(byte[] paramArrayOfbyte, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6) {
    // Byte code:
    //   0: invokestatic currentTimeMillis : ()J
    //   3: lstore #12
    //   5: aload_0
    //   6: getfield mReader : Lcom/google/zxing/MultiFormatReader;
    //   9: aload_0
    //   10: getfield mHints : Ljava/util/Map;
    //   13: invokevirtual setHints : (Ljava/util/Map;)V
    //   16: new com/google/zxing/PlanarYUVLuminanceSource
    //   19: astore #16
    //   21: aload #16
    //   23: aload_1
    //   24: iload_2
    //   25: iload_3
    //   26: iload #4
    //   28: iload #5
    //   30: iload #6
    //   32: iload #7
    //   34: iconst_0
    //   35: invokespecial <init> : ([BIIIIIIZ)V
    //   38: aload_0
    //   39: aload #16
    //   41: aload_0
    //   42: getfield isMultiDecode : Z
    //   45: invokespecial decodeInternal : (Lcom/google/zxing/LuminanceSource;Z)Lcom/google/zxing/Result;
    //   48: astore #15
    //   50: aload #15
    //   52: ifnonnull -> 245
    //   55: aload #15
    //   57: astore #14
    //   59: aload_0
    //   60: getfield mDecodeConfig : Lcom/king/zxing/DecodeConfig;
    //   63: ifnull -> 245
    //   66: aload #15
    //   68: astore #14
    //   70: aload_0
    //   71: getfield mDecodeConfig : Lcom/king/zxing/DecodeConfig;
    //   74: invokevirtual isSupportVerticalCode : ()Z
    //   77: ifeq -> 192
    //   80: aload #15
    //   82: astore #14
    //   84: aload_1
    //   85: arraylength
    //   86: newarray byte
    //   88: astore #17
    //   90: iconst_0
    //   91: istore #8
    //   93: iload #8
    //   95: iload_3
    //   96: if_icmpge -> 143
    //   99: iconst_0
    //   100: istore #9
    //   102: iload #9
    //   104: iload_2
    //   105: if_icmpge -> 137
    //   108: aload #17
    //   110: iload #9
    //   112: iload_3
    //   113: imul
    //   114: iload_3
    //   115: iadd
    //   116: iload #8
    //   118: isub
    //   119: iconst_1
    //   120: isub
    //   121: aload_1
    //   122: iload #8
    //   124: iload_2
    //   125: imul
    //   126: iload #9
    //   128: iadd
    //   129: baload
    //   130: bastore
    //   131: iinc #9, 1
    //   134: goto -> 102
    //   137: iinc #8, 1
    //   140: goto -> 93
    //   143: aload #15
    //   145: astore #14
    //   147: new com/google/zxing/PlanarYUVLuminanceSource
    //   150: astore_1
    //   151: aload #15
    //   153: astore #14
    //   155: aload_1
    //   156: aload #17
    //   158: iload_3
    //   159: iload_2
    //   160: iload #5
    //   162: iload #4
    //   164: iload #7
    //   166: iload #6
    //   168: iconst_0
    //   169: invokespecial <init> : ([BIIIIIIZ)V
    //   172: aload #15
    //   174: astore #14
    //   176: aload_0
    //   177: aload_1
    //   178: aload_0
    //   179: getfield mDecodeConfig : Lcom/king/zxing/DecodeConfig;
    //   182: invokevirtual isSupportVerticalCodeMultiDecode : ()Z
    //   185: invokespecial decodeInternal : (Lcom/google/zxing/LuminanceSource;Z)Lcom/google/zxing/Result;
    //   188: astore_1
    //   189: goto -> 195
    //   192: aload #15
    //   194: astore_1
    //   195: aload_1
    //   196: astore #15
    //   198: aload_1
    //   199: ifnonnull -> 245
    //   202: aload_1
    //   203: astore #14
    //   205: aload_1
    //   206: astore #15
    //   208: aload_0
    //   209: getfield mDecodeConfig : Lcom/king/zxing/DecodeConfig;
    //   212: invokevirtual isSupportLuminanceInvert : ()Z
    //   215: ifeq -> 245
    //   218: aload_1
    //   219: astore #14
    //   221: aload_0
    //   222: aload #16
    //   224: invokevirtual invert : ()Lcom/google/zxing/LuminanceSource;
    //   227: aload_0
    //   228: getfield mDecodeConfig : Lcom/king/zxing/DecodeConfig;
    //   231: invokevirtual isSupportLuminanceInvertMultiDecode : ()Z
    //   234: invokespecial decodeInternal : (Lcom/google/zxing/LuminanceSource;Z)Lcom/google/zxing/Result;
    //   237: astore_1
    //   238: goto -> 248
    //   241: astore_1
    //   242: goto -> 320
    //   245: aload #15
    //   247: astore_1
    //   248: aload_1
    //   249: astore #14
    //   251: aload_1
    //   252: ifnull -> 320
    //   255: invokestatic currentTimeMillis : ()J
    //   258: lstore #10
    //   260: new java/lang/StringBuilder
    //   263: astore #14
    //   265: aload #14
    //   267: invokespecial <init> : ()V
    //   270: aload #14
    //   272: ldc 'Found barcode in '
    //   274: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   277: lload #10
    //   279: lload #12
    //   281: lsub
    //   282: invokevirtual append : (J)Ljava/lang/StringBuilder;
    //   285: ldc ' ms'
    //   287: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   290: invokevirtual toString : ()Ljava/lang/String;
    //   293: iconst_0
    //   294: anewarray java/lang/Object
    //   297: invokestatic d : (Ljava/lang/String;[Ljava/lang/Object;)V
    //   300: aload_1
    //   301: astore #14
    //   303: goto -> 320
    //   306: astore_1
    //   307: aload_0
    //   308: getfield mReader : Lcom/google/zxing/MultiFormatReader;
    //   311: invokevirtual reset : ()V
    //   314: aload_1
    //   315: athrow
    //   316: astore_1
    //   317: aconst_null
    //   318: astore #14
    //   320: aload_0
    //   321: getfield mReader : Lcom/google/zxing/MultiFormatReader;
    //   324: invokevirtual reset : ()V
    //   327: aload #14
    //   329: areturn
    //   330: astore #14
    //   332: aload_1
    //   333: astore #14
    //   335: goto -> 320
    // Exception table:
    //   from	to	target	type
    //   0	50	316	java/lang/Exception
    //   0	50	306	finally
    //   59	66	241	java/lang/Exception
    //   59	66	306	finally
    //   70	80	241	java/lang/Exception
    //   70	80	306	finally
    //   84	90	241	java/lang/Exception
    //   84	90	306	finally
    //   147	151	241	java/lang/Exception
    //   147	151	306	finally
    //   155	172	241	java/lang/Exception
    //   155	172	306	finally
    //   176	189	241	java/lang/Exception
    //   176	189	306	finally
    //   208	218	241	java/lang/Exception
    //   208	218	306	finally
    //   221	238	241	java/lang/Exception
    //   221	238	306	finally
    //   255	300	330	java/lang/Exception
    //   255	300	306	finally
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\zxing\analyze\MultiFormatAnalyzer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */