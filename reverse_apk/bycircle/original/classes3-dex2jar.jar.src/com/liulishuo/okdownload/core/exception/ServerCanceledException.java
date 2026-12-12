package com.liulishuo.okdownload.core.exception;

import java.io.IOException;

public class ServerCanceledException extends IOException {
  private final int responseCode;
  
  public ServerCanceledException(int paramInt, long paramLong) {
    super("Response code can't handled on internal " + paramInt + " with current offset " + paramLong);
    this.responseCode = paramInt;
  }
  
  public int getResponseCode() {
    return this.responseCode;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\exception\ServerCanceledException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */