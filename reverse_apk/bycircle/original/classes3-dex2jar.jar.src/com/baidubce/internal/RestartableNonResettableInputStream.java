package com.baidubce.internal;

import com.baidubce.BceClientException;
import com.baidubce.util.CheckUtils;
import java.io.IOException;
import java.io.InputStream;

public class RestartableNonResettableInputStream extends RestartableInputStream {
  private byte[] buffer;
  
  private boolean eof;
  
  private InputStream input;
  
  private int length;
  
  private int offset;
  
  public RestartableNonResettableInputStream(InputStream paramInputStream, int paramInt) {
    boolean bool = false;
    this.offset = 0;
    this.length = 0;
    this.eof = false;
    CheckUtils.isNotNull(paramInputStream, "input should not be null.");
    if (paramInt >= 0)
      bool = true; 
    CheckUtils.checkArgument(bool, "bufferSize should not be negative: " + paramInt);
    this.buffer = new byte[paramInt];
    this.input = paramInputStream;
    while (true) {
      int i = this.length;
      if (i < paramInt) {
        try {
          i = this.input.read(this.buffer, i, paramInt - i);
          if (i < 0) {
            this.eof = true;
            break;
          } 
          this.length += i;
        } catch (IOException iOException) {
          throw new BceClientException("Fail to read data from input.", iOException);
        } 
        continue;
      } 
      break;
    } 
  }
  
  public void close() throws IOException {
    this.input.close();
  }
  
  public int read() throws IOException {
    int i = this.offset;
    if (i < this.length) {
      byte[] arrayOfByte = this.buffer;
      this.offset = i + 1;
      return arrayOfByte[i] & 0xFF;
    } 
    if (this.eof)
      return -1; 
    i = this.input.read();
    if (i < 0) {
      this.eof = true;
      return -1;
    } 
    this.buffer = null;
    return i;
  }
  
  public int read(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) throws IOException {
    CheckUtils.isNotNull(paramArrayOfbyte, "b should not be null.");
    if (paramInt1 >= 0 && paramInt2 >= 0 && paramInt2 <= paramArrayOfbyte.length - paramInt1) {
      if (paramInt2 == 0)
        return 0; 
      int j = this.offset;
      int i = this.length;
      if (j < i) {
        i -= j;
        if (i <= paramInt2)
          paramInt2 = i; 
        System.arraycopy(this.buffer, j, paramArrayOfbyte, paramInt1, paramInt2);
        this.offset += paramInt2;
        return paramInt2;
      } 
      if (this.eof)
        return -1; 
      paramInt1 = this.input.read(paramArrayOfbyte, paramInt1, paramInt2);
      if (paramInt1 < 0) {
        this.eof = true;
        return -1;
      } 
      this.buffer = null;
      return paramInt1;
    } 
    throw new IndexOutOfBoundsException();
  }
  
  public void restart() {
    if (this.buffer != null) {
      this.offset = 0;
      return;
    } 
    throw new IllegalStateException("Fail to restart. Input buffer exhausted.");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\internal\RestartableNonResettableInputStream.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */