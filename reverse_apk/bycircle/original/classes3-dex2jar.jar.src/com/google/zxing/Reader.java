package com.google.zxing;

import java.util.Map;

public interface Reader {
  Result decode(BinaryBitmap paramBinaryBitmap) throws NotFoundException, ChecksumException, FormatException;
  
  Result decode(BinaryBitmap paramBinaryBitmap, Map<DecodeHintType, ?> paramMap) throws NotFoundException, ChecksumException, FormatException;
  
  void reset();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\Reader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */