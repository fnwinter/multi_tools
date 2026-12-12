package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.EncodeHintType;
import com.google.zxing.Writer;
import com.google.zxing.common.BitMatrix;
import java.util.Collection;
import java.util.Map;
import java.util.regex.Pattern;

public abstract class OneDimensionalCodeWriter implements Writer {
  private static final Pattern NUMERIC = Pattern.compile("[0-9]+");
  
  protected static int appendPattern(boolean[] paramArrayOfboolean, int paramInt, int[] paramArrayOfint, boolean paramBoolean) {
    int k = paramArrayOfint.length;
    byte b = 0;
    int i = 0;
    int j = paramInt;
    for (paramInt = b; paramInt < k; paramInt++) {
      int n = paramArrayOfint[paramInt];
      b = 0;
      while (b < n) {
        paramArrayOfboolean[j] = paramBoolean;
        b++;
        j++;
      } 
      i += n;
      int m = paramBoolean ^ true;
    } 
    return i;
  }
  
  protected static void checkNumeric(String paramString) {
    if (NUMERIC.matcher(paramString).matches())
      return; 
    throw new IllegalArgumentException("Input should only contain digits 0-9");
  }
  
  private static BitMatrix renderResult(boolean[] paramArrayOfboolean, int paramInt1, int paramInt2, int paramInt3) {
    int i = paramArrayOfboolean.length;
    int j = paramInt3 + i;
    int k = Math.max(paramInt1, j);
    paramInt3 = Math.max(1, paramInt2);
    j = k / j;
    paramInt1 = (k - i * j) / 2;
    BitMatrix bitMatrix = new BitMatrix(k, paramInt3);
    paramInt2 = 0;
    while (paramInt2 < i) {
      if (paramArrayOfboolean[paramInt2])
        bitMatrix.setRegion(paramInt1, 0, j, paramInt3); 
      paramInt2++;
      paramInt1 += j;
    } 
    return bitMatrix;
  }
  
  public final BitMatrix encode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2) {
    return encode(paramString, paramBarcodeFormat, paramInt1, paramInt2, null);
  }
  
  public BitMatrix encode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2, Map<EncodeHintType, ?> paramMap) {
    if (!paramString.isEmpty()) {
      if (paramInt1 >= 0 && paramInt2 >= 0) {
        Collection<BarcodeFormat> collection = getSupportedWriteFormats();
        if (collection == null || collection.contains(paramBarcodeFormat)) {
          int j = getDefaultMargin();
          int i = j;
          if (paramMap != null) {
            i = j;
            if (paramMap.containsKey(EncodeHintType.MARGIN))
              i = Integer.parseInt(paramMap.get(EncodeHintType.MARGIN).toString()); 
          } 
          return renderResult(encode(paramString, paramMap), paramInt1, paramInt2, i);
        } 
        throw new IllegalArgumentException("Can only encode " + collection + ", but got " + paramBarcodeFormat);
      } 
      throw new IllegalArgumentException("Negative size is not allowed. Input: " + paramInt1 + 'x' + paramInt2);
    } 
    throw new IllegalArgumentException("Found empty contents");
  }
  
  public abstract boolean[] encode(String paramString);
  
  public boolean[] encode(String paramString, Map<EncodeHintType, ?> paramMap) {
    return encode(paramString);
  }
  
  public int getDefaultMargin() {
    return 10;
  }
  
  protected Collection<BarcodeFormat> getSupportedWriteFormats() {
    return null;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\OneDimensionalCodeWriter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */