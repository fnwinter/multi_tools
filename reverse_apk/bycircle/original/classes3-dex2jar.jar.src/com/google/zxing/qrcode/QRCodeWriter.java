package com.google.zxing.qrcode;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.EncodeHintType;
import com.google.zxing.Writer;
import com.google.zxing.WriterException;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.qrcode.decoder.ErrorCorrectionLevel;
import com.google.zxing.qrcode.encoder.ByteMatrix;
import com.google.zxing.qrcode.encoder.Encoder;
import com.google.zxing.qrcode.encoder.QRCode;
import java.util.Map;

public final class QRCodeWriter implements Writer {
  private static final int QUIET_ZONE_SIZE = 4;
  
  private static BitMatrix renderResult(QRCode paramQRCode, int paramInt1, int paramInt2, int paramInt3) {
    ByteMatrix byteMatrix = paramQRCode.getMatrix();
    if (byteMatrix != null) {
      int k = byteMatrix.getWidth();
      int m = byteMatrix.getHeight();
      paramInt3 *= 2;
      int i = k + paramInt3;
      int j = paramInt3 + m;
      paramInt1 = Math.max(paramInt1, i);
      paramInt3 = Math.max(paramInt2, j);
      int n = Math.min(paramInt1 / i, paramInt3 / j);
      j = (paramInt1 - k * n) / 2;
      paramInt2 = (paramInt3 - m * n) / 2;
      BitMatrix bitMatrix = new BitMatrix(paramInt1, paramInt3);
      paramInt1 = 0;
      while (paramInt1 < m) {
        i = 0;
        for (paramInt3 = j; i < k; paramInt3 += n) {
          if (byteMatrix.get(i, paramInt1) == 1)
            bitMatrix.setRegion(paramInt3, paramInt2, n, n); 
          i++;
        } 
        paramInt1++;
        paramInt2 += n;
      } 
      return bitMatrix;
    } 
    throw new IllegalStateException();
  }
  
  public BitMatrix encode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2) throws WriterException {
    return encode(paramString, paramBarcodeFormat, paramInt1, paramInt2, null);
  }
  
  public BitMatrix encode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2, Map<EncodeHintType, ?> paramMap) throws WriterException {
    if (!paramString.isEmpty()) {
      ErrorCorrectionLevel errorCorrectionLevel;
      if (paramBarcodeFormat == BarcodeFormat.QR_CODE) {
        if (paramInt1 >= 0 && paramInt2 >= 0) {
          errorCorrectionLevel = ErrorCorrectionLevel.L;
          byte b = 4;
          int i = b;
          ErrorCorrectionLevel errorCorrectionLevel1 = errorCorrectionLevel;
          if (paramMap != null) {
            if (paramMap.containsKey(EncodeHintType.ERROR_CORRECTION))
              errorCorrectionLevel = ErrorCorrectionLevel.valueOf(paramMap.get(EncodeHintType.ERROR_CORRECTION).toString()); 
            i = b;
            errorCorrectionLevel1 = errorCorrectionLevel;
            if (paramMap.containsKey(EncodeHintType.MARGIN)) {
              i = Integer.parseInt(paramMap.get(EncodeHintType.MARGIN).toString());
              errorCorrectionLevel1 = errorCorrectionLevel;
            } 
          } 
          return renderResult(Encoder.encode(paramString, errorCorrectionLevel1, paramMap), paramInt1, paramInt2, i);
        } 
        throw new IllegalArgumentException("Requested dimensions are too small: " + paramInt1 + 'x' + paramInt2);
      } 
      throw new IllegalArgumentException("Can only encode QR_CODE, but got " + errorCorrectionLevel);
    } 
    throw new IllegalArgumentException("Found empty contents");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\QRCodeWriter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */