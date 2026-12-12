package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.NotFoundException;
import com.google.zxing.Result;
import com.google.zxing.ResultMetadataType;
import com.google.zxing.ResultPoint;
import com.google.zxing.common.BitArray;
import java.util.EnumMap;
import java.util.Map;

final class UPCEANExtension2Support {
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
    while (b < 2 && i < k) {
      int i1 = UPCEANReader.decodeDigit(paramBitArray, arrayOfInt, i, UPCEANReader.L_AND_G_PATTERNS);
      paramStringBuilder.append((char)(i1 % 10 + 48));
      int n = arrayOfInt.length;
      int m;
      for (m = 0; m < n; m++)
        i += arrayOfInt[m]; 
      n = j;
      if (i1 >= 10)
        n = j | 1 << 1 - b; 
      m = i;
      if (b != 1)
        m = paramBitArray.getNextUnset(paramBitArray.getNextSet(i)); 
      b++;
      j = n;
      i = m;
    } 
    if (paramStringBuilder.length() == 2) {
      if (Integer.parseInt(paramStringBuilder.toString()) % 4 == j)
        return i; 
      throw NotFoundException.getNotFoundInstance();
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private static Map<ResultMetadataType, Object> parseExtensionString(String paramString) {
    if (paramString.length() != 2)
      return null; 
    EnumMap<ResultMetadataType, Object> enumMap = new EnumMap<>(ResultMetadataType.class);
    enumMap.put(ResultMetadataType.ISSUE_NUMBER, Integer.valueOf(paramString));
    return enumMap;
  }
  
  Result decodeRow(int paramInt, BitArray paramBitArray, int[] paramArrayOfint) throws NotFoundException {
    StringBuilder stringBuilder = this.decodeRowStringBuffer;
    stringBuilder.setLength(0);
    int i = decodeMiddle(paramBitArray, paramArrayOfint, stringBuilder);
    String str = stringBuilder.toString();
    Map<ResultMetadataType, Object> map = parseExtensionString(str);
    float f2 = (paramArrayOfint[0] + paramArrayOfint[1]) / 2.0F;
    float f1 = paramInt;
    ResultPoint resultPoint2 = new ResultPoint(f2, f1);
    ResultPoint resultPoint1 = new ResultPoint(i, f1);
    BarcodeFormat barcodeFormat = BarcodeFormat.UPC_EAN_EXTENSION;
    Result result = new Result(str, null, new ResultPoint[] { resultPoint2, resultPoint1 }, barcodeFormat);
    if (map != null)
      result.putAllMetadata(map); 
    return result;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\UPCEANExtension2Support.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */