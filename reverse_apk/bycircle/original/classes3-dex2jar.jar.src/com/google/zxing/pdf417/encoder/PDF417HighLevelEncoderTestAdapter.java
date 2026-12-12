package com.google.zxing.pdf417.encoder;

import com.google.zxing.WriterException;
import java.nio.charset.Charset;

public final class PDF417HighLevelEncoderTestAdapter {
  public static String encodeHighLevel(String paramString, Compaction paramCompaction, Charset paramCharset, boolean paramBoolean) throws WriterException {
    return PDF417HighLevelEncoder.encodeHighLevel(paramString, paramCompaction, paramCharset, paramBoolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\encoder\PDF417HighLevelEncoderTestAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */