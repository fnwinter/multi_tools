package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.EncodeHintType;
import com.google.zxing.Writer;
import com.google.zxing.common.BitMatrix;
import java.util.Map;

public final class UPCAWriter implements Writer {
  private final EAN13Writer subWriter = new EAN13Writer();
  
  public BitMatrix encode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2) {
    return encode(paramString, paramBarcodeFormat, paramInt1, paramInt2, null);
  }
  
  public BitMatrix encode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2, Map<EncodeHintType, ?> paramMap) {
    if (paramBarcodeFormat == BarcodeFormat.UPC_A)
      return this.subWriter.encode("0" + paramString, BarcodeFormat.EAN_13, paramInt1, paramInt2, paramMap); 
    throw new IllegalArgumentException("Can only encode UPC-A, but got " + paramBarcodeFormat);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\UPCAWriter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */