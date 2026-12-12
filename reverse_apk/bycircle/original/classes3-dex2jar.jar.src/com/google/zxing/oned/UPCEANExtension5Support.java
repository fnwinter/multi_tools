package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.NotFoundException;
import com.google.zxing.Result;
import com.google.zxing.ResultMetadataType;
import com.google.zxing.ResultPoint;
import com.google.zxing.common.BitArray;
import java.util.EnumMap;
import java.util.Map;

final class UPCEANExtension5Support {
  private static final int[] CHECK_DIGIT_ENCODINGS = new int[] { 24, 20, 18, 17, 12, 6, 3, 10, 9, 5 };
  
  private final int[] decodeMiddleCounters = new int[4];
  
  private final StringBuilder decodeRowStringBuffer = new StringBuilder();
  
  private int decodeMiddle(BitArray paramBitArray, int[] paramArrayOfint, StringBuilder paramStringBuilder) throws NotFoundException {
    int[] arrayOfInt = this.decodeMiddleCounters;
    arrayOfInt[0] = 0;
    arrayOfInt[1] = 0;
    arrayOfInt[2] = 0;
    arrayOfInt[3] = 0;
    int k = paramBitArray.getSize();
    int i = paramArrayOfint[1];
    byte b = 0;
    int j = 0;
    while (b < 5 && i < k) {
      int i1 = UPCEANReader.decodeDigit(paramBitArray, arrayOfInt, i, UPCEANReader.L_AND_G_PATTERNS);
      paramStringBuilder.append((char)(i1 % 10 + 48));
      int n = arrayOfInt.length;
      int m;
      for (m = 0; m < n; m++)
        i += arrayOfInt[m]; 
      n = j;
      if (i1 >= 10)
        n = j | 1 << 4 - b; 
      m = i;
      if (b != 4)
        m = paramBitArray.getNextUnset(paramBitArray.getNextSet(i)); 
      b++;
      j = n;
      i = m;
    } 
    if (paramStringBuilder.length() == 5) {
      int m = determineCheckDigit(j);
      if (extensionChecksum(paramStringBuilder.toString()) == m)
        return i; 
      throw NotFoundException.getNotFoundInstance();
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private static int determineCheckDigit(int paramInt) throws NotFoundException {
    for (byte b = 0; b < 10; b++) {
      if (paramInt == CHECK_DIGIT_ENCODINGS[b])
        return b; 
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private static int extensionChecksum(CharSequence paramCharSequence) {
    int k = paramCharSequence.length();
    int i = k - 2;
    int j = 0;
    while (i >= 0) {
      j += paramCharSequence.charAt(i) - 48;
      i -= 2;
    } 
    j *= 3;
    for (i = k - 1; i >= 0; i -= 2)
      j += paramCharSequence.charAt(i) - 48; 
    return j * 3 % 10;
  }
  
  private static String parseExtension5String(String paramString) {
    // Byte code:
    //   0: iconst_0
    //   1: istore_1
    //   2: aload_0
    //   3: iconst_0
    //   4: invokevirtual charAt : (I)C
    //   7: istore_2
    //   8: iload_2
    //   9: bipush #48
    //   11: if_icmpeq -> 173
    //   14: iload_2
    //   15: bipush #53
    //   17: if_icmpeq -> 167
    //   20: ldc ''
    //   22: astore_3
    //   23: iload_2
    //   24: bipush #57
    //   26: if_icmpeq -> 32
    //   29: goto -> 176
    //   32: aload_0
    //   33: invokevirtual hashCode : ()I
    //   36: pop
    //   37: aload_0
    //   38: invokevirtual hashCode : ()I
    //   41: lookupswitch default -> 76, 54118329 -> 115, 54395376 -> 98, 54395377 -> 81
    //   76: iconst_m1
    //   77: istore_1
    //   78: goto -> 127
    //   81: aload_0
    //   82: ldc '99991'
    //   84: invokevirtual equals : (Ljava/lang/Object;)Z
    //   87: ifne -> 93
    //   90: goto -> 76
    //   93: iconst_2
    //   94: istore_1
    //   95: goto -> 127
    //   98: aload_0
    //   99: ldc '99990'
    //   101: invokevirtual equals : (Ljava/lang/Object;)Z
    //   104: ifne -> 110
    //   107: goto -> 76
    //   110: iconst_1
    //   111: istore_1
    //   112: goto -> 127
    //   115: aload_0
    //   116: ldc '90000'
    //   118: invokevirtual equals : (Ljava/lang/Object;)Z
    //   121: ifne -> 127
    //   124: goto -> 76
    //   127: iload_1
    //   128: tableswitch default -> 156, 0 -> 165, 1 -> 162, 2 -> 159
    //   156: goto -> 176
    //   159: ldc '0.00'
    //   161: areturn
    //   162: ldc 'Used'
    //   164: areturn
    //   165: aconst_null
    //   166: areturn
    //   167: ldc '$'
    //   169: astore_3
    //   170: goto -> 176
    //   173: ldc '£'
    //   175: astore_3
    //   176: aload_0
    //   177: iconst_1
    //   178: invokevirtual substring : (I)Ljava/lang/String;
    //   181: invokestatic parseInt : (Ljava/lang/String;)I
    //   184: istore_2
    //   185: iload_2
    //   186: bipush #100
    //   188: idiv
    //   189: istore_1
    //   190: iload_2
    //   191: bipush #100
    //   193: irem
    //   194: istore_2
    //   195: iload_2
    //   196: bipush #10
    //   198: if_icmpge -> 221
    //   201: new java/lang/StringBuilder
    //   204: dup
    //   205: ldc '0'
    //   207: invokespecial <init> : (Ljava/lang/String;)V
    //   210: iload_2
    //   211: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   214: invokevirtual toString : ()Ljava/lang/String;
    //   217: astore_0
    //   218: goto -> 226
    //   221: iload_2
    //   222: invokestatic valueOf : (I)Ljava/lang/String;
    //   225: astore_0
    //   226: new java/lang/StringBuilder
    //   229: dup
    //   230: invokespecial <init> : ()V
    //   233: aload_3
    //   234: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   237: iload_1
    //   238: invokestatic valueOf : (I)Ljava/lang/String;
    //   241: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   244: bipush #46
    //   246: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   249: aload_0
    //   250: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   253: invokevirtual toString : ()Ljava/lang/String;
    //   256: areturn
  }
  
  private static Map<ResultMetadataType, Object> parseExtensionString(String paramString) {
    if (paramString.length() != 5)
      return null; 
    String str = parseExtension5String(paramString);
    if (str == null)
      return null; 
    EnumMap<ResultMetadataType, Object> enumMap = new EnumMap<>(ResultMetadataType.class);
    enumMap.put(ResultMetadataType.SUGGESTED_PRICE, str);
    return enumMap;
  }
  
  Result decodeRow(int paramInt, BitArray paramBitArray, int[] paramArrayOfint) throws NotFoundException {
    StringBuilder stringBuilder = this.decodeRowStringBuffer;
    stringBuilder.setLength(0);
    int i = decodeMiddle(paramBitArray, paramArrayOfint, stringBuilder);
    String str = stringBuilder.toString();
    Map<ResultMetadataType, Object> map = parseExtensionString(str);
    float f1 = (paramArrayOfint[0] + paramArrayOfint[1]) / 2.0F;
    float f2 = paramInt;
    ResultPoint resultPoint2 = new ResultPoint(f1, f2);
    ResultPoint resultPoint1 = new ResultPoint(i, f2);
    BarcodeFormat barcodeFormat = BarcodeFormat.UPC_EAN_EXTENSION;
    Result result = new Result(str, null, new ResultPoint[] { resultPoint2, resultPoint1 }, barcodeFormat);
    if (map != null)
      result.putAllMetadata(map); 
    return result;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\UPCEANExtension5Support.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */