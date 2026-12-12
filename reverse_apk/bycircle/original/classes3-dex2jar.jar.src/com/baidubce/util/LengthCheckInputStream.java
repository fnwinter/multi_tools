package com.baidubce.util;

import com.baidubce.BceClientException;
import java.io.FilterInputStream;
import java.io.IOException;
import java.io.InputStream;

public class LengthCheckInputStream extends FilterInputStream {
  public static final boolean EXCLUDE_SKIPPED_BYTES = false;
  
  public static final boolean INCLUDE_SKIPPED_BYTES = true;
  
  private long dataLength;
  
  private final long expectedLength;
  
  private final boolean includeSkipped;
  
  private long marked;
  
  public LengthCheckInputStream(InputStream paramInputStream, long paramLong, boolean paramBoolean) {
    super(paramInputStream);
    if (paramLong >= 0L) {
      this.expectedLength = paramLong;
      this.includeSkipped = paramBoolean;
      return;
    } 
    throw new IllegalArgumentException();
  }
  
  private void checkLength(boolean paramBoolean) {
    if (paramBoolean) {
      if (this.dataLength != this.expectedLength)
        throw new BceClientException("Data read (" + this.dataLength + ") has a different length than the expected (" + this.expectedLength + ")"); 
    } else if (this.dataLength > this.expectedLength) {
      throw new BceClientException("More data read (" + this.dataLength + ") than expected (" + this.expectedLength + ")");
    } 
  }
  
  public void mark(int paramInt) {
    super.mark(paramInt);
    this.marked = this.dataLength;
  }
  
  public int read() throws IOException {
    boolean bool;
    int i = super.read();
    if (i >= 0)
      this.dataLength++; 
    if (i == -1) {
      bool = true;
    } else {
      bool = false;
    } 
    checkLength(bool);
    return i;
  }
  
  public int read(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) throws IOException {
    long l1;
    boolean bool;
    paramInt1 = super.read(paramArrayOfbyte, paramInt1, paramInt2);
    long l2 = this.dataLength;
    if (paramInt1 >= 0) {
      l1 = paramInt1;
    } else {
      l1 = 0L;
    } 
    this.dataLength = l2 + l1;
    if (paramInt1 == -1) {
      bool = true;
    } else {
      bool = false;
    } 
    checkLength(bool);
    return paramInt1;
  }
  
  public void reset() throws IOException {
    super.reset();
    if (markSupported())
      this.dataLength = this.marked; 
  }
  
  public long skip(long paramLong) throws IOException {
    paramLong = super.skip(paramLong);
    if (this.includeSkipped && paramLong > 0L) {
      this.dataLength += paramLong;
      checkLength(false);
    } 
    return paramLong;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubc\\util\LengthCheckInputStream.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */