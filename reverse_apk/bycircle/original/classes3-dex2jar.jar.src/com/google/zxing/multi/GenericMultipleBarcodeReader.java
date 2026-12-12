package com.google.zxing.multi;

import com.google.zxing.BinaryBitmap;
import com.google.zxing.DecodeHintType;
import com.google.zxing.NotFoundException;
import com.google.zxing.Reader;
import com.google.zxing.Result;
import com.google.zxing.ResultPoint;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public final class GenericMultipleBarcodeReader implements MultipleBarcodeReader {
  static final Result[] EMPTY_RESULT_ARRAY = new Result[0];
  
  private static final int MAX_DEPTH = 4;
  
  private static final int MIN_DIMENSION_TO_RECUR = 100;
  
  private final Reader delegate;
  
  public GenericMultipleBarcodeReader(Reader paramReader) {
    this.delegate = paramReader;
  }
  
  private void doDecodeMultiple(BinaryBitmap paramBinaryBitmap, Map<DecodeHintType, ?> paramMap, List<Result> paramList, int paramInt1, int paramInt2, int paramInt3) {
    // Byte code:
    //   0: iload #6
    //   2: iconst_4
    //   3: if_icmple -> 7
    //   6: return
    //   7: aload_0
    //   8: getfield delegate : Lcom/google/zxing/Reader;
    //   11: aload_1
    //   12: aload_2
    //   13: invokeinterface decode : (Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
    //   18: astore #20
    //   20: aload_3
    //   21: invokeinterface iterator : ()Ljava/util/Iterator;
    //   26: astore #21
    //   28: aload #21
    //   30: invokeinterface hasNext : ()Z
    //   35: ifeq -> 65
    //   38: aload #21
    //   40: invokeinterface next : ()Ljava/lang/Object;
    //   45: checkcast com/google/zxing/Result
    //   48: invokevirtual getText : ()Ljava/lang/String;
    //   51: aload #20
    //   53: invokevirtual getText : ()Ljava/lang/String;
    //   56: invokevirtual equals : (Ljava/lang/Object;)Z
    //   59: ifeq -> 28
    //   62: goto -> 81
    //   65: aload_3
    //   66: aload #20
    //   68: iload #4
    //   70: iload #5
    //   72: invokestatic translateResultPoints : (Lcom/google/zxing/Result;II)Lcom/google/zxing/Result;
    //   75: invokeinterface add : (Ljava/lang/Object;)Z
    //   80: pop
    //   81: aload #20
    //   83: invokevirtual getResultPoints : ()[Lcom/google/zxing/ResultPoint;
    //   86: astore #21
    //   88: aload #21
    //   90: ifnull -> 457
    //   93: aload #21
    //   95: arraylength
    //   96: ifne -> 102
    //   99: goto -> 457
    //   102: aload_1
    //   103: invokevirtual getWidth : ()I
    //   106: istore #17
    //   108: aload_1
    //   109: invokevirtual getHeight : ()I
    //   112: istore #18
    //   114: iload #17
    //   116: i2f
    //   117: fstore #10
    //   119: iload #18
    //   121: i2f
    //   122: fstore #9
    //   124: aload #21
    //   126: arraylength
    //   127: istore #19
    //   129: fconst_0
    //   130: fstore #7
    //   132: fconst_0
    //   133: fstore #11
    //   135: iconst_0
    //   136: istore #16
    //   138: iload #16
    //   140: iload #19
    //   142: if_icmpge -> 292
    //   145: aload #21
    //   147: iload #16
    //   149: aaload
    //   150: astore #20
    //   152: aload #20
    //   154: ifnonnull -> 172
    //   157: fload #10
    //   159: fstore #15
    //   161: fload #11
    //   163: fstore #13
    //   165: fload #9
    //   167: fstore #14
    //   169: goto -> 274
    //   172: aload #20
    //   174: invokevirtual getX : ()F
    //   177: fstore #13
    //   179: aload #20
    //   181: invokevirtual getY : ()F
    //   184: fstore #12
    //   186: fload #10
    //   188: fstore #8
    //   190: fload #13
    //   192: fload #10
    //   194: fcmpg
    //   195: ifge -> 202
    //   198: fload #13
    //   200: fstore #8
    //   202: fload #9
    //   204: fstore #10
    //   206: fload #12
    //   208: fload #9
    //   210: fcmpg
    //   211: ifge -> 218
    //   214: fload #12
    //   216: fstore #10
    //   218: fload #7
    //   220: fstore #9
    //   222: fload #13
    //   224: fload #7
    //   226: fcmpl
    //   227: ifle -> 234
    //   230: fload #13
    //   232: fstore #9
    //   234: fload #8
    //   236: fstore #15
    //   238: fload #11
    //   240: fstore #13
    //   242: fload #9
    //   244: fstore #7
    //   246: fload #10
    //   248: fstore #14
    //   250: fload #12
    //   252: fload #11
    //   254: fcmpl
    //   255: ifle -> 274
    //   258: fload #10
    //   260: fstore #14
    //   262: fload #9
    //   264: fstore #7
    //   266: fload #12
    //   268: fstore #13
    //   270: fload #8
    //   272: fstore #15
    //   274: iinc #16, 1
    //   277: fload #15
    //   279: fstore #10
    //   281: fload #13
    //   283: fstore #11
    //   285: fload #14
    //   287: fstore #9
    //   289: goto -> 138
    //   292: fload #10
    //   294: ldc 100.0
    //   296: fcmpl
    //   297: ifle -> 328
    //   300: aload_0
    //   301: aload_1
    //   302: iconst_0
    //   303: iconst_0
    //   304: fload #10
    //   306: f2i
    //   307: iload #18
    //   309: invokevirtual crop : (IIII)Lcom/google/zxing/BinaryBitmap;
    //   312: aload_2
    //   313: aload_3
    //   314: iload #4
    //   316: iload #5
    //   318: iload #6
    //   320: iconst_1
    //   321: iadd
    //   322: invokespecial doDecodeMultiple : (Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V
    //   325: goto -> 328
    //   328: fload #9
    //   330: ldc 100.0
    //   332: fcmpl
    //   333: ifle -> 361
    //   336: aload_0
    //   337: aload_1
    //   338: iconst_0
    //   339: iconst_0
    //   340: iload #17
    //   342: fload #9
    //   344: f2i
    //   345: invokevirtual crop : (IIII)Lcom/google/zxing/BinaryBitmap;
    //   348: aload_2
    //   349: aload_3
    //   350: iload #4
    //   352: iload #5
    //   354: iload #6
    //   356: iconst_1
    //   357: iadd
    //   358: invokespecial doDecodeMultiple : (Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V
    //   361: fload #7
    //   363: iload #17
    //   365: bipush #100
    //   367: isub
    //   368: i2f
    //   369: fcmpg
    //   370: ifge -> 409
    //   373: fload #7
    //   375: f2i
    //   376: istore #16
    //   378: aload_0
    //   379: aload_1
    //   380: iload #16
    //   382: iconst_0
    //   383: iload #17
    //   385: iload #16
    //   387: isub
    //   388: iload #18
    //   390: invokevirtual crop : (IIII)Lcom/google/zxing/BinaryBitmap;
    //   393: aload_2
    //   394: aload_3
    //   395: iload #4
    //   397: iload #16
    //   399: iadd
    //   400: iload #5
    //   402: iload #6
    //   404: iconst_1
    //   405: iadd
    //   406: invokespecial doDecodeMultiple : (Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V
    //   409: fload #11
    //   411: iload #18
    //   413: bipush #100
    //   415: isub
    //   416: i2f
    //   417: fcmpg
    //   418: ifge -> 457
    //   421: fload #11
    //   423: f2i
    //   424: istore #16
    //   426: aload_0
    //   427: aload_1
    //   428: iconst_0
    //   429: iload #16
    //   431: iload #17
    //   433: iload #18
    //   435: iload #16
    //   437: isub
    //   438: invokevirtual crop : (IIII)Lcom/google/zxing/BinaryBitmap;
    //   441: aload_2
    //   442: aload_3
    //   443: iload #4
    //   445: iload #5
    //   447: iload #16
    //   449: iadd
    //   450: iload #6
    //   452: iconst_1
    //   453: iadd
    //   454: invokespecial doDecodeMultiple : (Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V
    //   457: return
    //   458: astore_1
    //   459: goto -> 457
    // Exception table:
    //   from	to	target	type
    //   7	20	458	com/google/zxing/ReaderException
  }
  
  private static Result translateResultPoints(Result paramResult, int paramInt1, int paramInt2) {
    ResultPoint[] arrayOfResultPoint1 = paramResult.getResultPoints();
    if (arrayOfResultPoint1 == null)
      return paramResult; 
    ResultPoint[] arrayOfResultPoint2 = new ResultPoint[arrayOfResultPoint1.length];
    for (byte b = 0; b < arrayOfResultPoint1.length; b++) {
      ResultPoint resultPoint = arrayOfResultPoint1[b];
      if (resultPoint != null)
        arrayOfResultPoint2[b] = new ResultPoint(resultPoint.getX() + paramInt1, resultPoint.getY() + paramInt2); 
    } 
    Result result = new Result(paramResult.getText(), paramResult.getRawBytes(), paramResult.getNumBits(), arrayOfResultPoint2, paramResult.getBarcodeFormat(), paramResult.getTimestamp());
    result.putAllMetadata(paramResult.getResultMetadata());
    return result;
  }
  
  public Result[] decodeMultiple(BinaryBitmap paramBinaryBitmap) throws NotFoundException {
    return decodeMultiple(paramBinaryBitmap, null);
  }
  
  public Result[] decodeMultiple(BinaryBitmap paramBinaryBitmap, Map<DecodeHintType, ?> paramMap) throws NotFoundException {
    ArrayList<Result> arrayList = new ArrayList();
    doDecodeMultiple(paramBinaryBitmap, paramMap, arrayList, 0, 0, 0);
    if (!arrayList.isEmpty())
      return arrayList.<Result>toArray(EMPTY_RESULT_ARRAY); 
    throw NotFoundException.getNotFoundInstance();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\multi\GenericMultipleBarcodeReader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */