package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import java.util.Collection;
import java.util.Collections;

public final class UPCEWriter extends UPCEANWriter {
  private static final int CODE_WIDTH = 51;
  
  public boolean[] encode(String paramString) {
    // Byte code:
    //   0: aload_1
    //   1: invokevirtual length : ()I
    //   4: istore_2
    //   5: iload_2
    //   6: bipush #7
    //   8: if_icmpeq -> 77
    //   11: iload_2
    //   12: bipush #8
    //   14: if_icmpne -> 53
    //   17: aload_1
    //   18: invokestatic convertUPCEtoUPCA : (Ljava/lang/String;)Ljava/lang/String;
    //   21: invokestatic checkStandardUPCEANChecksum : (Ljava/lang/CharSequence;)Z
    //   24: ifeq -> 30
    //   27: goto -> 104
    //   30: new java/lang/IllegalArgumentException
    //   33: astore_1
    //   34: aload_1
    //   35: ldc 'Contents do not pass checksum'
    //   37: invokespecial <init> : (Ljava/lang/String;)V
    //   40: aload_1
    //   41: athrow
    //   42: astore_1
    //   43: new java/lang/IllegalArgumentException
    //   46: dup
    //   47: ldc 'Illegal contents'
    //   49: invokespecial <init> : (Ljava/lang/String;)V
    //   52: athrow
    //   53: new java/lang/IllegalArgumentException
    //   56: dup
    //   57: new java/lang/StringBuilder
    //   60: dup
    //   61: ldc 'Requested contents should be 7 or 8 digits long, but got '
    //   63: invokespecial <init> : (Ljava/lang/String;)V
    //   66: iload_2
    //   67: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   70: invokevirtual toString : ()Ljava/lang/String;
    //   73: invokespecial <init> : (Ljava/lang/String;)V
    //   76: athrow
    //   77: aload_1
    //   78: invokestatic convertUPCEtoUPCA : (Ljava/lang/String;)Ljava/lang/String;
    //   81: invokestatic getStandardUPCEANChecksum : (Ljava/lang/CharSequence;)I
    //   84: istore_2
    //   85: new java/lang/StringBuilder
    //   88: dup
    //   89: invokespecial <init> : ()V
    //   92: aload_1
    //   93: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   96: iload_2
    //   97: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   100: invokevirtual toString : ()Ljava/lang/String;
    //   103: astore_1
    //   104: aload_1
    //   105: invokestatic checkNumeric : (Ljava/lang/String;)V
    //   108: aload_1
    //   109: iconst_0
    //   110: invokevirtual charAt : (I)C
    //   113: bipush #10
    //   115: invokestatic digit : (CI)I
    //   118: istore_2
    //   119: iload_2
    //   120: ifeq -> 141
    //   123: iload_2
    //   124: iconst_1
    //   125: if_icmpne -> 131
    //   128: goto -> 141
    //   131: new java/lang/IllegalArgumentException
    //   134: dup
    //   135: ldc 'Number system must be 0 or 1'
    //   137: invokespecial <init> : (Ljava/lang/String;)V
    //   140: athrow
    //   141: aload_1
    //   142: bipush #7
    //   144: invokevirtual charAt : (I)C
    //   147: bipush #10
    //   149: invokestatic digit : (CI)I
    //   152: istore_3
    //   153: getstatic com/google/zxing/oned/UPCEReader.NUMSYS_AND_CHECK_DIGIT_PATTERNS : [[I
    //   156: iload_2
    //   157: aaload
    //   158: iload_3
    //   159: iaload
    //   160: istore #6
    //   162: bipush #51
    //   164: newarray boolean
    //   166: astore #7
    //   168: aload #7
    //   170: iconst_0
    //   171: getstatic com/google/zxing/oned/UPCEANReader.START_END_PATTERN : [I
    //   174: iconst_1
    //   175: invokestatic appendPattern : ([ZI[IZ)I
    //   178: istore_3
    //   179: iconst_1
    //   180: istore_2
    //   181: iload_2
    //   182: bipush #6
    //   184: if_icmpgt -> 245
    //   187: aload_1
    //   188: iload_2
    //   189: invokevirtual charAt : (I)C
    //   192: bipush #10
    //   194: invokestatic digit : (CI)I
    //   197: istore #5
    //   199: iload #5
    //   201: istore #4
    //   203: iload #6
    //   205: bipush #6
    //   207: iload_2
    //   208: isub
    //   209: ishr
    //   210: iconst_1
    //   211: iand
    //   212: iconst_1
    //   213: if_icmpne -> 223
    //   216: iload #5
    //   218: bipush #10
    //   220: iadd
    //   221: istore #4
    //   223: iload_3
    //   224: aload #7
    //   226: iload_3
    //   227: getstatic com/google/zxing/oned/UPCEANReader.L_AND_G_PATTERNS : [[I
    //   230: iload #4
    //   232: aaload
    //   233: iconst_0
    //   234: invokestatic appendPattern : ([ZI[IZ)I
    //   237: iadd
    //   238: istore_3
    //   239: iinc #2, 1
    //   242: goto -> 181
    //   245: aload #7
    //   247: iload_3
    //   248: getstatic com/google/zxing/oned/UPCEANReader.END_PATTERN : [I
    //   251: iconst_0
    //   252: invokestatic appendPattern : ([ZI[IZ)I
    //   255: pop
    //   256: aload #7
    //   258: areturn
    //   259: astore_1
    //   260: new java/lang/IllegalArgumentException
    //   263: dup
    //   264: aload_1
    //   265: invokespecial <init> : (Ljava/lang/Throwable;)V
    //   268: athrow
    // Exception table:
    //   from	to	target	type
    //   17	27	42	com/google/zxing/FormatException
    //   30	42	42	com/google/zxing/FormatException
    //   77	85	259	com/google/zxing/FormatException
  }
  
  protected Collection<BarcodeFormat> getSupportedWriteFormats() {
    return Collections.singleton(BarcodeFormat.UPC_E);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\UPCEWriter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */