package com.liulishuo.okdownload.core.exception;

import java.io.IOException;

public class InterruptException extends IOException {
  public static final InterruptException SIGNAL = new InterruptException() {
      public void printStackTrace() {
        throw new IllegalAccessError("Stack is ignored for signal");
      }
    };
  
  private InterruptException() {
    super("Interrupted");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\exception\InterruptException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */