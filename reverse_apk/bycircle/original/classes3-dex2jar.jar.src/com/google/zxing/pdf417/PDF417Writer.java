package com.google.zxing.pdf417;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.EncodeHintType;
import com.google.zxing.Writer;
import com.google.zxing.WriterException;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.pdf417.encoder.Compaction;
import com.google.zxing.pdf417.encoder.Dimensions;
import com.google.zxing.pdf417.encoder.PDF417;
import java.nio.charset.Charset;
import java.util.Map;

public final class PDF417Writer implements Writer {
  private static final int DEFAULT_ERROR_CORRECTION_LEVEL = 2;
  
  private static final int WHITE_SPACE = 30;
  
  private static BitMatrix bitMatrixFromBitArray(byte[][] paramArrayOfbyte, int paramInt) {
    int i = (paramArrayOfbyte[0]).length;
    int j = paramInt * 2;
    BitMatrix bitMatrix = new BitMatrix(i + j, paramArrayOfbyte.length + j);
    bitMatrix.clear();
    j = bitMatrix.getHeight() - paramInt - 1;
    i = 0;
    while (i < paramArrayOfbyte.length) {
      byte[] arrayOfByte = paramArrayOfbyte[i];
      for (byte b = 0; b < (paramArrayOfbyte[0]).length; b++) {
        if (arrayOfByte[b] == 1)
          bitMatrix.set(b + paramInt, j); 
      } 
      i++;
      j--;
    } 
    return bitMatrix;
  }
  
  private static BitMatrix bitMatrixFromEncoder(PDF417 paramPDF417, String paramString, int paramInt1, int paramInt2, int paramInt3, int paramInt4, boolean paramBoolean) throws WriterException {
    byte b;
    paramPDF417.generateBarcodeLogic(paramString, paramInt1, paramBoolean);
    byte[][] arrayOfByte = paramPDF417.getBarcodeMatrix().getScaledMatrix(1, 4);
    if (paramInt3 > paramInt2) {
      paramInt1 = 1;
    } else {
      paramInt1 = 0;
    } 
    if ((arrayOfByte[0]).length < arrayOfByte.length) {
      b = 1;
    } else {
      b = 0;
    } 
    if (paramInt1 != b) {
      arrayOfByte = rotateArray(arrayOfByte);
      paramInt1 = 1;
    } else {
      paramInt1 = 0;
    } 
    paramInt2 = Math.min(paramInt2 / (arrayOfByte[0]).length, paramInt3 / arrayOfByte.length);
    if (paramInt2 > 1) {
      arrayOfByte = paramPDF417.getBarcodeMatrix().getScaledMatrix(paramInt2, paramInt2 * 4);
      byte[][] arrayOfByte1 = arrayOfByte;
      if (paramInt1 != 0)
        arrayOfByte1 = rotateArray(arrayOfByte); 
      return bitMatrixFromBitArray(arrayOfByte1, paramInt4);
    } 
    return bitMatrixFromBitArray(arrayOfByte, paramInt4);
  }
  
  private static byte[][] rotateArray(byte[][] paramArrayOfbyte) {
    int i = (paramArrayOfbyte[0]).length;
    int j = paramArrayOfbyte.length;
    byte[][] arrayOfByte = new byte[i][j];
    for (i = 0; i < paramArrayOfbyte.length; i++) {
      int k = paramArrayOfbyte.length;
      for (j = 0; j < (paramArrayOfbyte[0]).length; j++)
        arrayOfByte[j][k - i - 1] = paramArrayOfbyte[i][j]; 
    } 
    return arrayOfByte;
  }
  
  public BitMatrix encode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2) throws WriterException {
    return encode(paramString, paramBarcodeFormat, paramInt1, paramInt2, null);
  }
  
  public BitMatrix encode(String paramString, BarcodeFormat paramBarcodeFormat, int paramInt1, int paramInt2, Map<EncodeHintType, ?> paramMap) throws WriterException {
    PDF417 pDF417;
    if (paramBarcodeFormat == BarcodeFormat.PDF_417) {
      pDF417 = new PDF417();
      boolean bool2 = false;
      int i = 30;
      int j = 2;
      int m = i;
      int k = j;
      boolean bool1 = bool2;
      if (paramMap != null) {
        if (paramMap.containsKey(EncodeHintType.PDF417_COMPACT))
          pDF417.setCompact(Boolean.parseBoolean(paramMap.get(EncodeHintType.PDF417_COMPACT).toString())); 
        if (paramMap.containsKey(EncodeHintType.PDF417_COMPACTION))
          pDF417.setCompaction(Compaction.valueOf(paramMap.get(EncodeHintType.PDF417_COMPACTION).toString())); 
        if (paramMap.containsKey(EncodeHintType.PDF417_DIMENSIONS)) {
          Dimensions dimensions = (Dimensions)paramMap.get(EncodeHintType.PDF417_DIMENSIONS);
          pDF417.setDimensions(dimensions.getMaxCols(), dimensions.getMinCols(), dimensions.getMaxRows(), dimensions.getMinRows());
        } 
        if (paramMap.containsKey(EncodeHintType.MARGIN))
          i = Integer.parseInt(paramMap.get(EncodeHintType.MARGIN).toString()); 
        if (paramMap.containsKey(EncodeHintType.ERROR_CORRECTION))
          j = Integer.parseInt(paramMap.get(EncodeHintType.ERROR_CORRECTION).toString()); 
        if (paramMap.containsKey(EncodeHintType.CHARACTER_SET))
          pDF417.setEncoding(Charset.forName(paramMap.get(EncodeHintType.CHARACTER_SET).toString())); 
        m = i;
        k = j;
        bool1 = bool2;
        if (paramMap.containsKey(EncodeHintType.PDF417_AUTO_ECI)) {
          m = i;
          k = j;
          bool1 = bool2;
          if (Boolean.parseBoolean(paramMap.get(EncodeHintType.PDF417_AUTO_ECI).toString())) {
            bool1 = true;
            k = j;
            m = i;
          } 
        } 
      } 
      return bitMatrixFromEncoder(pDF417, paramString, k, paramInt1, paramInt2, m, bool1);
    } 
    throw new IllegalArgumentException("Can only encode PDF_417, but got " + pDF417);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\PDF417Writer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */