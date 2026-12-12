package com.google.zxing.aztec;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.EncodeHintType;
import com.google.zxing.Writer;
import com.google.zxing.aztec.encoder.AztecCode;
import com.google.zxing.aztec.encoder.Encoder;
import com.google.zxing.common.BitMatrix;
import java.nio.charset.Charset;
import java.util.Map;

public final class AztecWriter implements Writer {
  private static BitMatrix encode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2, Charset paramCharset, int paramInt3, int paramInt4) {
    if (paramBarcodeFormat == BarcodeFormat.AZTEC)
      return renderResult(Encoder.encode(paramString, paramInt3, paramInt4, paramCharset), paramInt1, paramInt2); 
    throw new IllegalArgumentException("Can only encode AZTEC, but got " + paramBarcodeFormat);
  }
  
  private static BitMatrix renderResult(AztecCode paramAztecCode, int paramInt1, int paramInt2) {
    BitMatrix bitMatrix = paramAztecCode.getMatrix();
    if (bitMatrix != null) {
      int m = bitMatrix.getWidth();
      int k = bitMatrix.getHeight();
      int i = Math.max(paramInt1, m);
      paramInt2 = Math.max(paramInt2, k);
      int n = Math.min(i / m, paramInt2 / k);
      int j = (i - m * n) / 2;
      paramInt1 = (paramInt2 - k * n) / 2;
      BitMatrix bitMatrix1 = new BitMatrix(i, paramInt2);
      paramInt2 = 0;
      while (paramInt2 < k) {
        byte b = 0;
        for (i = j; b < m; i += n) {
          if (bitMatrix.get(b, paramInt2))
            bitMatrix1.setRegion(i, paramInt1, n, n); 
          b++;
        } 
        paramInt2++;
        paramInt1 += n;
      } 
      return bitMatrix1;
    } 
    throw new IllegalStateException();
  }
  
  public BitMatrix encode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2) {
    return encode(paramString, paramBarcodeFormat, paramInt1, paramInt2, null);
  }
  
  public BitMatrix encode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2, Map<EncodeHintType, ?> paramMap) {
    Charset charset2 = null;
    Charset charset1 = null;
    int i = 33;
    byte b = 0;
    int j = i;
    int k = b;
    if (paramMap != null) {
      if (paramMap.containsKey(EncodeHintType.CHARACTER_SET))
        charset1 = Charset.forName(paramMap.get(EncodeHintType.CHARACTER_SET).toString()); 
      if (paramMap.containsKey(EncodeHintType.ERROR_CORRECTION))
        i = Integer.parseInt(paramMap.get(EncodeHintType.ERROR_CORRECTION).toString()); 
      charset2 = charset1;
      j = i;
      k = b;
      if (paramMap.containsKey(EncodeHintType.AZTEC_LAYERS)) {
        k = Integer.parseInt(paramMap.get(EncodeHintType.AZTEC_LAYERS).toString());
        j = i;
        charset2 = charset1;
      } 
    } 
    return encode(paramString, paramBarcodeFormat, paramInt1, paramInt2, charset2, j, k);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\aztec\AztecWriter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */