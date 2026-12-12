package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import java.util.Collection;
import java.util.Collections;

public final class EAN13Writer extends UPCEANWriter {
  private static final int CODE_WIDTH = 95;
  
  public boolean[] encode(String paramString) {
    // Byte code:
    //   0: aload_1
    //   1: invokevirtual length : ()I
    //   4: istore_2
    //   5: iload_2
    //   6: bipush #12
    //   8: if_icmpeq -> 74
    //   11: iload_2
    //   12: bipush #13
    //   14: if_icmpne -> 50
    //   17: aload_1
    //   18: invokestatic checkStandardUPCEANChecksum : (Ljava/lang/CharSequence;)Z
    //   21: ifeq -> 27
    //   24: goto -> 98
    //   27: new java/lang/IllegalArgumentException
    //   30: astore_1
    //   31: aload_1
    //   32: ldc 'Contents do not pass checksum'
    //   34: invokespecial <init> : (Ljava/lang/String;)V
    //   37: aload_1
    //   38: athrow
    //   39: astore_1
    //   40: new java/lang/IllegalArgumentException
    //   43: dup
    //   44: ldc 'Illegal contents'
    //   46: invokespecial <init> : (Ljava/lang/String;)V
    //   49: athrow
    //   50: new java/lang/IllegalArgumentException
    //   53: dup
    //   54: new java/lang/StringBuilder
    //   57: dup
    //   58: ldc 'Requested contents should be 12 or 13 digits long, but got '
    //   60: invokespecial <init> : (Ljava/lang/String;)V
    //   63: iload_2
    //   64: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   67: invokevirtual toString : ()Ljava/lang/String;
    //   70: invokespecial <init> : (Ljava/lang/String;)V
    //   73: athrow
    //   74: aload_1
    //   75: invokestatic getStandardUPCEANChecksum : (Ljava/lang/CharSequence;)I
    //   78: istore_2
    //   79: new java/lang/StringBuilder
    //   82: dup
    //   83: invokespecial <init> : ()V
    //   86: aload_1
    //   87: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   90: iload_2
    //   91: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   94: invokevirtual toString : ()Ljava/lang/String;
    //   97: astore_1
    //   98: aload_1
    //   99: invokestatic checkNumeric : (Ljava/lang/String;)V
    //   102: aload_1
    //   103: iconst_0
    //   104: invokevirtual charAt : (I)C
    //   107: bipush #10
    //   109: invokestatic digit : (CI)I
    //   112: istore_2
    //   113: getstatic com/google/zxing/oned/EAN13Reader.FIRST_DIGIT_ENCODINGS : [I
    //   116: iload_2
    //   117: iaload
    //   118: istore #6
    //   120: bipush #95
    //   122: newarray boolean
    //   124: astore #7
    //   126: aload #7
    //   128: iconst_0
    //   129: getstatic com/google/zxing/oned/UPCEANReader.START_END_PATTERN : [I
    //   132: iconst_1
    //   133: invokestatic appendPattern : ([ZI[IZ)I
    //   136: istore_3
    //   137: iconst_1
    //   138: istore_2
    //   139: iload_2
    //   140: bipush #6
    //   142: if_icmpgt -> 203
    //   145: aload_1
    //   146: iload_2
    //   147: invokevirtual charAt : (I)C
    //   150: bipush #10
    //   152: invokestatic digit : (CI)I
    //   155: istore #5
    //   157: iload #5
    //   159: istore #4
    //   161: iload #6
    //   163: bipush #6
    //   165: iload_2
    //   166: isub
    //   167: ishr
    //   168: iconst_1
    //   169: iand
    //   170: iconst_1
    //   171: if_icmpne -> 181
    //   174: iload #5
    //   176: bipush #10
    //   178: iadd
    //   179: istore #4
    //   181: iload_3
    //   182: aload #7
    //   184: iload_3
    //   185: getstatic com/google/zxing/oned/UPCEANReader.L_AND_G_PATTERNS : [[I
    //   188: iload #4
    //   190: aaload
    //   191: iconst_0
    //   192: invokestatic appendPattern : ([ZI[IZ)I
    //   195: iadd
    //   196: istore_3
    //   197: iinc #2, 1
    //   200: goto -> 139
    //   203: iload_3
    //   204: aload #7
    //   206: iload_3
    //   207: getstatic com/google/zxing/oned/UPCEANReader.MIDDLE_PATTERN : [I
    //   210: iconst_0
    //   211: invokestatic appendPattern : ([ZI[IZ)I
    //   214: iadd
    //   215: istore_2
    //   216: bipush #7
    //   218: istore_3
    //   219: iload_3
    //   220: bipush #12
    //   222: if_icmpgt -> 259
    //   225: aload_1
    //   226: iload_3
    //   227: invokevirtual charAt : (I)C
    //   230: bipush #10
    //   232: invokestatic digit : (CI)I
    //   235: istore #4
    //   237: iload_2
    //   238: aload #7
    //   240: iload_2
    //   241: getstatic com/google/zxing/oned/UPCEANReader.L_PATTERNS : [[I
    //   244: iload #4
    //   246: aaload
    //   247: iconst_1
    //   248: invokestatic appendPattern : ([ZI[IZ)I
    //   251: iadd
    //   252: istore_2
    //   253: iinc #3, 1
    //   256: goto -> 219
    //   259: aload #7
    //   261: iload_2
    //   262: getstatic com/google/zxing/oned/UPCEANReader.START_END_PATTERN : [I
    //   265: iconst_1
    //   266: invokestatic appendPattern : ([ZI[IZ)I
    //   269: pop
    //   270: aload #7
    //   272: areturn
    //   273: astore_1
    //   274: new java/lang/IllegalArgumentException
    //   277: dup
    //   278: aload_1
    //   279: invokespecial <init> : (Ljava/lang/Throwable;)V
    //   282: athrow
    // Exception table:
    //   from	to	target	type
    //   17	24	39	com/google/zxing/FormatException
    //   27	39	39	com/google/zxing/FormatException
    //   74	79	273	com/google/zxing/FormatException
  }
  
  protected Collection<BarcodeFormat> getSupportedWriteFormats() {
    return Collections.singleton(BarcodeFormat.EAN_13);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\EAN13Writer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */