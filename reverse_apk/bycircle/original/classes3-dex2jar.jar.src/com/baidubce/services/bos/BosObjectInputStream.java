package com.baidubce.services.bos;

import java.io.FilterInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.SocketException;
import okhttp3.Response;

public class BosObjectInputStream extends FilterInputStream {
  private Response httpResponse;
  
  public BosObjectInputStream(InputStream paramInputStream, Response paramResponse) {
    super(paramInputStream);
    this.httpResponse = paramResponse;
  }
  
  public void close() throws IOException {
    try {
      super.close();
    } catch (SocketException socketException) {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\BosObjectInputStream.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */