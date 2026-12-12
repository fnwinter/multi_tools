package com.baidubce.internal;

import com.baidubce.BceClientException;
import com.baidubce.util.CheckUtils;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;

public class RestartableFileInputStream extends RestartableInputStream {
  private File file;
  
  private FileInputStream input;
  
  public RestartableFileInputStream(File paramFile) throws FileNotFoundException {
    CheckUtils.isNotNull(paramFile, "file should not be null.");
    this.file = paramFile;
    this.input = new FileInputStream(paramFile);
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
      this.input.close();
      FileInputStream fileInputStream = new FileInputStream();
      this(this.file);
      this.input = fileInputStream;
      return;
    } catch (IOException iOException) {
      throw new BceClientException("Fail to restart.", iOException);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\internal\RestartableFileInputStream.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */