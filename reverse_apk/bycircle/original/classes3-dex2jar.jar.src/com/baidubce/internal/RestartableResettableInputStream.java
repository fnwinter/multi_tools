package com.baidubce.internal;

import com.baidubce.BceClientException;
import com.baidubce.util.CheckUtils;
import java.io.IOException;
import java.io.InputStream;

public class RestartableResettableInputStream extends RestartableInputStream {
  private InputStream input;
  
  public RestartableResettableInputStream(InputStream paramInputStream) {
    CheckUtils.isNotNull(paramInputStream, "input should not be null.");
    CheckUtils.checkArgument(paramInputStream.markSupported(), "input does not support mark.");
    this.input = paramInputStream;
  }
  
  public void close() throws IOException {
    this.input.close();
  }
  
  public int read() throws IOException {
    return this.input.read();
  }
  
  public int read(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) throws IOException {
    return this.input.read(paramArrayOfbyte, paramInt1, paramInt2);
  }
  
  public void restart() {
    try {
      this.input.reset();
      return;
    } catch (IOException iOException) {
      throw new BceClientException("Fail to reset the underlying input stream.", iOException);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\internal\RestartableResettableInputStream.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */