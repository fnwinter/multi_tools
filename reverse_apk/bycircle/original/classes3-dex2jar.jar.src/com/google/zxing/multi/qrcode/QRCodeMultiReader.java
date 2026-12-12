package com.google.zxing.multi.qrcode;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.BinaryBitmap;
import com.google.zxing.DecodeHintType;
import com.google.zxing.NotFoundException;
import com.google.zxing.ReaderException;
import com.google.zxing.Result;
import com.google.zxing.ResultMetadataType;
import com.google.zxing.ResultPoint;
import com.google.zxing.common.DecoderResult;
import com.google.zxing.common.DetectorResult;
import com.google.zxing.multi.MultipleBarcodeReader;
import com.google.zxing.multi.qrcode.detector.MultiDetector;
import com.google.zxing.qrcode.QRCodeReader;
import com.google.zxing.qrcode.decoder.QRCodeDecoderMetaData;
import java.io.ByteArrayOutputStream;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Map;

public final class QRCodeMultiReader extends QRCodeReader implements MultipleBarcodeReader {
  private static final Result[] EMPTY_RESULT_ARRAY = new Result[0];
  
  private static final ResultPoint[] NO_POINTS = new ResultPoint[0];
  
  static List<Result> processStructuredAppend(List<Result> paramList) {
    ArrayList<Result> arrayList1 = new ArrayList();
    ArrayList<Result> arrayList2 = new ArrayList();
    for (Result result1 : paramList) {
      if (result1.getResultMetadata().containsKey(ResultMetadataType.STRUCTURED_APPEND_SEQUENCE)) {
        arrayList2.add(result1);
        continue;
      } 
      arrayList1.add(result1);
    } 
    if (arrayList2.isEmpty())
      return paramList; 
    Collections.sort(arrayList2, new SAComparator());
    StringBuilder stringBuilder = new StringBuilder();
    ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
    ByteArrayOutputStream byteArrayOutputStream1 = new ByteArrayOutputStream();
    for (Result result1 : arrayList2) {
      stringBuilder.append(result1.getText());
      byte[] arrayOfByte = result1.getRawBytes();
      byteArrayOutputStream2.write(arrayOfByte, 0, arrayOfByte.length);
      Iterable iterable = (Iterable)result1.getResultMetadata().get(ResultMetadataType.BYTE_SEGMENTS);
      if (iterable != null)
        for (byte[] arrayOfByte1 : iterable)
          byteArrayOutputStream1.write(arrayOfByte1, 0, arrayOfByte1.length);  
    } 
    Result result = new Result(stringBuilder.toString(), byteArrayOutputStream2.toByteArray(), NO_POINTS, BarcodeFormat.QR_CODE);
    if (byteArrayOutputStream1.size() > 0)
      result.putMetadata(ResultMetadataType.BYTE_SEGMENTS, Collections.singletonList(byteArrayOutputStream1.toByteArray())); 
    arrayList1.add(result);
    return arrayList1;
  }
  
  public Result[] decodeMultiple(BinaryBitmap paramBinaryBitmap) throws NotFoundException {
    return decodeMultiple(paramBinaryBitmap, null);
  }
  
  public Result[] decodeMultiple(BinaryBitmap paramBinaryBitmap, Map<DecodeHintType, ?> paramMap) throws NotFoundException {
    ArrayList<Result> arrayList = new ArrayList();
    DetectorResult[] arrayOfDetectorResult = (new MultiDetector(paramBinaryBitmap.getBlackMatrix())).detectMulti(paramMap);
    int i = arrayOfDetectorResult.length;
    byte b = 0;
    while (true) {
      if (b < i) {
        DetectorResult detectorResult = arrayOfDetectorResult[b];
        try {
          DecoderResult decoderResult = getDecoder().decode(detectorResult.getBits(), paramMap);
          ResultPoint[] arrayOfResultPoint = detectorResult.getPoints();
          if (decoderResult.getOther() instanceof QRCodeDecoderMetaData)
            ((QRCodeDecoderMetaData)decoderResult.getOther()).applyMirroredCorrection(arrayOfResultPoint); 
          Result result = new Result();
          this(decoderResult.getText(), decoderResult.getRawBytes(), arrayOfResultPoint, BarcodeFormat.QR_CODE);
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
          arrayList.add(result);
        } catch (ReaderException readerException) {}
        b++;
        continue;
      } 
      return arrayList.isEmpty() ? EMPTY_RESULT_ARRAY : processStructuredAppend(arrayList).<Result>toArray(EMPTY_RESULT_ARRAY);
    } 
  }
  
  private static final class SAComparator implements Comparator<Result>, Serializable {
    private SAComparator() {}
    
    public int compare(Result param1Result1, Result param1Result2) {
      return Integer.compare(((Integer)param1Result1.getResultMetadata().get(ResultMetadataType.STRUCTURED_APPEND_SEQUENCE)).intValue(), ((Integer)param1Result2.getResultMetadata().get(ResultMetadataType.STRUCTURED_APPEND_SEQUENCE)).intValue());
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\multi\qrcode\QRCodeMultiReader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */