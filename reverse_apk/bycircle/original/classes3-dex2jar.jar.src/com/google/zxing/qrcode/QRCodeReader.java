package com.google.zxing.qrcode;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.BinaryBitmap;
import com.google.zxing.ChecksumException;
import com.google.zxing.DecodeHintType;
import com.google.zxing.FormatException;
import com.google.zxing.NotFoundException;
import com.google.zxing.Reader;
import com.google.zxing.Result;
import com.google.zxing.ResultMetadataType;
import com.google.zxing.ResultPoint;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.common.DecoderResult;
import com.google.zxing.common.DetectorResult;
import com.google.zxing.qrcode.decoder.Decoder;
import com.google.zxing.qrcode.decoder.QRCodeDecoderMetaData;
import com.google.zxing.qrcode.detector.Detector;
import java.util.List;
import java.util.Map;

public class QRCodeReader implements Reader {
  private static final ResultPoint[] NO_POINTS = new ResultPoint[0];
  
  private final Decoder decoder = new Decoder();
  
  private static BitMatrix extractPureBits(BitMatrix paramBitMatrix) throws NotFoundException {
    int[] arrayOfInt2 = paramBitMatrix.getTopLeftOnBit();
    int[] arrayOfInt1 = paramBitMatrix.getBottomRightOnBit();
    if (arrayOfInt2 != null && arrayOfInt1 != null) {
      float f = moduleSize(arrayOfInt2, paramBitMatrix);
      int j = arrayOfInt2[1];
      int k = arrayOfInt1[1];
      int m = arrayOfInt2[0];
      int i = arrayOfInt1[0];
      if (m < i && j < k) {
        int i2 = k - j;
        int n = i;
        if (i2 != i - m) {
          n = m + i2;
          if (n >= paramBitMatrix.getWidth())
            throw NotFoundException.getNotFoundInstance(); 
        } 
        int i1 = Math.round((n - m + 1) / f);
        i2 = Math.round((i2 + 1) / f);
        if (i1 > 0 && i2 > 0) {
          if (i2 == i1) {
            int i3 = (int)(f / 2.0F);
            j += i3;
            i = m + i3;
            m = (int)((i1 - 1) * f) + i - n;
            n = i;
            if (m > 0)
              if (m <= i3) {
                n = i - m;
              } else {
                throw NotFoundException.getNotFoundInstance();
              }  
            k = (int)((i2 - 1) * f) + j - k;
            i = j;
            if (k > 0)
              if (k <= i3) {
                i = j - k;
              } else {
                throw NotFoundException.getNotFoundInstance();
              }  
            BitMatrix bitMatrix = new BitMatrix(i1, i2);
            for (j = 0; j < i2; j++) {
              i3 = (int)(j * f);
              for (k = 0; k < i1; k++) {
                if (paramBitMatrix.get((int)(k * f) + n, i3 + i))
                  bitMatrix.set(k, j); 
              } 
            } 
            return bitMatrix;
          } 
          throw NotFoundException.getNotFoundInstance();
        } 
        throw NotFoundException.getNotFoundInstance();
      } 
      throw NotFoundException.getNotFoundInstance();
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private static float moduleSize(int[] paramArrayOfint, BitMatrix paramBitMatrix) throws NotFoundException {
    int n = paramBitMatrix.getHeight();
    int m = paramBitMatrix.getWidth();
    int j = paramArrayOfint[0];
    boolean bool = true;
    int i = paramArrayOfint[1];
    int k;
    for (k = 0; j < m && i < n; k = i1) {
      int i3;
      boolean bool1 = bool;
      int i1 = k;
      if (bool != paramBitMatrix.get(j, i)) {
        i1 = k + 1;
        if (i1 == 5)
          break; 
        i3 = bool ^ true;
      } 
      j++;
      i++;
      int i2 = i3;
    } 
    if (j != m && i != n)
      return (j - paramArrayOfint[0]) / 7.0F; 
    throw NotFoundException.getNotFoundInstance();
  }
  
  public Result decode(BinaryBitmap paramBinaryBitmap) throws NotFoundException, ChecksumException, FormatException {
    return decode(paramBinaryBitmap, null);
  }
  
  public final Result decode(BinaryBitmap paramBinaryBitmap, Map<DecodeHintType, ?> paramMap) throws NotFoundException, ChecksumException, FormatException {
    DecoderResult decoderResult;
    ResultPoint[] arrayOfResultPoint;
    if (paramMap != null && paramMap.containsKey(DecodeHintType.PURE_BARCODE)) {
      BitMatrix bitMatrix = extractPureBits(paramBinaryBitmap.getBlackMatrix());
      decoderResult = this.decoder.decode(bitMatrix, paramMap);
      arrayOfResultPoint = NO_POINTS;
    } else {
      DetectorResult detectorResult = (new Detector(decoderResult.getBlackMatrix())).detect((Map)arrayOfResultPoint);
      decoderResult = this.decoder.decode(detectorResult.getBits(), (Map)arrayOfResultPoint);
      arrayOfResultPoint = detectorResult.getPoints();
    } 
    if (decoderResult.getOther() instanceof QRCodeDecoderMetaData)
      ((QRCodeDecoderMetaData)decoderResult.getOther()).applyMirroredCorrection(arrayOfResultPoint); 
    Result result = new Result(decoderResult.getText(), decoderResult.getRawBytes(), arrayOfResultPoint, BarcodeFormat.QR_CODE);
    List list = decoderResult.getByteSegments();
    if (list != null)
      result.putMetadata(ResultMetadataType.BYTE_SEGMENTS, list); 
    String str = decoderResult.getECLevel();
    if (str != null)
      result.putMetadata(ResultMetadataType.ERROR_CORRECTION_LEVEL, str); 
    if (decoderResult.hasStructuredAppend()) {
      result.putMetadata(ResultMetadataType.STRUCTURED_APPEND_SEQUENCE, Integer.valueOf(decoderResult.getStructuredAppendSequenceNumber()));
      result.putMetadata(ResultMetadataType.STRUCTURED_APPEND_PARITY, Integer.valueOf(decoderResult.getStructuredAppendParity()));
    } 
    result.putMetadata(ResultMetadataType.ERRORS_CORRECTED, decoderResult.getErrorsCorrected());
    result.putMetadata(ResultMetadataType.SYMBOLOGY_IDENTIFIER, "]Q" + decoderResult.getSymbologyModifier());
    return result;
  }
  
  protected final Decoder getDecoder() {
    return this.decoder;
  }
  
  public void reset() {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\QRCodeReader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */