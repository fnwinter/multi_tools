package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import java.util.Collection;
import java.util.Collections;

public final class EAN8Writer extends UPCEANWriter {
  private static final int CODE_WIDTH = 67;
  
  public boolean[] encode(String paramString) {
    // Byte code:
    //   0: aload_1
    //   1: invokevirtual length : ()I
    //   4: istore_2
    //   5: iload_2
    //   6: bipush #7
    //   8: if_icmpeq -> 74
    //   11: iload_2
    //   12: bipush #8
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
    //   58: ldc 'Requested contents should be 7 or 8 digits long, but got '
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
    //   102: bipush #67
    //   104: newarray boolean
    //   106: astore #5
    //   108: aload #5
    //   110: iconst_0
    //   111: getstatic com/google/zxing/oned/UPCEANReader.START_END_PATTERN : [I
    //   114: iconst_1
    //   115: invokestatic appendPattern : ([ZI[IZ)I
    //   118: istore_3
    //   119: iconst_0
    //   120: istore_2
    //   121: iload_2
    //   122: iconst_3
    //   123: if_icmpgt -> 160
    //   126: aload_1
    //   127: iload_2
    //   128: invokevirtual charAt : (I)C
    //   131: bipush #10
    //   133: invokestatic digit : (CI)I
    //   136: istore #4
    //   138: iload_3
    //   139: aload #5
    //   141: iload_3
    //   142: getstatic com/google/zxing/oned/UPCEANReader.L_PATTERNS : [[I
    //   145: iload #4
    //   147: aaload
    //   148: iconst_0
    //   149: invokestatic appendPattern : ([ZI[IZ)I
    //   152: iadd
    //   153: istore_3
    //   154: iinc #2, 1
    //   157: goto -> 121
    //   160: iload_3
    //   161: aload #5
    //   163: iload_3
    //   164: getstatic com/google/zxing/oned/UPCEANReader.MIDDLE_PATTERN : [I
    //   167: iconst_0
    //   168: invokestatic appendPattern : ([ZI[IZ)I
    //   171: iadd
    //   172: istore_3
    //   173: iconst_4
    //   174: istore_2
    //   175: iload_2
    //   176: bipush #7
    //   178: if_icmpgt -> 215
    //   181: aload_1
    //   182: iload_2
    //   183: invokevirtual charAt : (I)C
    //   186: bipush #10
    //   188: invokestatic digit : (CI)I
    //   191: istore #4
    //   193: iload_3
    //   194: aload #5
    //   196: iload_3
    //   197: getstatic com/google/zxing/oned/UPCEANReader.L_PATTERNS : [[I
    //   200: iload #4
    //   202: aaload
    //   203: iconst_1
    //   204: invokestatic appendPattern : ([ZI[IZ)I
    //   207: iadd
    //   208: istore_3
    //   209: iinc #2, 1
    //   212: goto -> 175
    //   215: aload #5
    //   217: iload_3
    //   218: getstatic com/google/zxing/oned/UPCEANReader.START_END_PATTERN : [I
    //   221: iconst_1
    //   222: invokestatic appendPattern : ([ZI[IZ)I
    //   225: pop
    //   226: aload #5
    //   228: areturn
    //   229: astore_1
    //   230: new java/lang/IllegalArgumentException
    //   233: dup
    //   234: aload_1
    //   235: invokespecial <init> : (Ljava/lang/Throwable;)V
    //   238: athrow
    // Exception table:
    //   from	to	target	type
    //   17	24	39	com/google/zxing/FormatException
    //   27	39	39	com/google/zxing/FormatException
    //   74	79	229	com/google/zxing/FormatException
  }
  
  protected Collection<BarcodeFormat> getSupportedWriteFormats() {
    return Collections.singleton(BarcodeFormat.EAN_8);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\EAN8Writer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */