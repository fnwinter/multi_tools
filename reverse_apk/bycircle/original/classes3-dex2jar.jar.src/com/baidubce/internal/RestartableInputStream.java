package com.baidubce.internal;

import java.io.ByteArrayInputStream;
import java.io.InputStream;

public abstract class RestartableInputStream extends InputStream {
  public static RestartableInputStream wrap(byte[] paramArrayOfbyte) {
    ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(paramArrayOfbyte);
    byteArrayInputStream.mark(paramArrayOfbyte.length);
    return new RestartableResettableInputStream(byteArrayInputStream);
  }
  
  public abstract void restart();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\internal\RestartableInputStream.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */