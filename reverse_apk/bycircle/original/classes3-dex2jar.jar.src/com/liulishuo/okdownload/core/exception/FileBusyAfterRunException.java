package com.liulishuo.okdownload.core.exception;

import java.io.IOException;

public class FileBusyAfterRunException extends IOException {
  public static final FileBusyAfterRunException SIGNAL = new FileBusyAfterRunException() {
    
    };
  
  private FileBusyAfterRunException() {
    super("File busy after run");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\exception\FileBusyAfterRunException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */