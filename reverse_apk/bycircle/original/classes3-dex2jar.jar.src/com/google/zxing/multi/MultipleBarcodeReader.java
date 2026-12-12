package com.google.zxing.multi;

import com.google.zxing.BinaryBitmap;
import com.google.zxing.DecodeHintType;
import com.google.zxing.NotFoundException;
import com.google.zxing.Result;
import java.util.Map;

public interface MultipleBarcodeReader {
  Result[] decodeMultiple(BinaryBitmap paramBinaryBitmap) throws NotFoundException;
  
  Result[] decodeMultiple(BinaryBitmap paramBinaryBitmap, Map<DecodeHintType, ?> paramMap) throws NotFoundException;
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\multi\MultipleBarcodeReader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */