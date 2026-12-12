package com.google.zxing.aztec;

import com.google.zxing.BinaryBitmap;
import com.google.zxing.DecodeHintType;
import com.google.zxing.FormatException;
import com.google.zxing.NotFoundException;
import com.google.zxing.Reader;
import com.google.zxing.Result;
import com.google.zxing.ResultPoint;
import com.google.zxing.aztec.decoder.Decoder;
import com.google.zxing.aztec.detector.Detector;
import com.google.zxing.common.DecoderResult;
import java.util.Map;

public final class AztecReader implements Reader {
  public Result decode(BinaryBitmap paramBinaryBitmap) throws NotFoundException, FormatException {
    return decode(paramBinaryBitmap, null);
  }
  
  public Result decode(BinaryBitmap paramBinaryBitmap, Map<DecodeHintType, ?> paramMap) throws NotFoundException, FormatException {
    Detector detector = new Detector(paramBinaryBitmap.getBlackMatrix());
    DecoderResult decoderResult = null;
    boolean bool2 = false;
    try {
      AztecDetectorResult aztecDetectorResult = detector.detect(false);
      ResultPoint[] arrayOfResultPoint = aztecDetectorResult.getPoints();
      try {
        int i = aztecDetectorResult.getErrorsCorrected();
        try {
          Decoder decoder = new Decoder();
          this();
          DecoderResult decoderResult1 = decoder.decode(aztecDetectorResult);
          decoder = null;
          decoderResult = decoderResult1;
          decoderResult1 = null;
        } catch (NotFoundException notFoundException) {
          Object object1 = null;
        } catch (FormatException formatException) {}
      } catch (NotFoundException notFoundException) {
      
      } catch (FormatException formatException) {}
    } catch (NotFoundException notFoundException) {
      paramBinaryBitmap = null;
    } catch (FormatException formatException1) {
      paramBinaryBitmap = null;
      boolean bool = false;
      FormatException formatException2 = formatException1;
      formatException1 = null;
    } 
    boolean bool1 = false;
    Object object = null;
  }
  
  public void reset() {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\aztec\AztecReader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */