package com.google.zxing;

public final class FormatException extends ReaderException {
  private static final FormatException INSTANCE;
  
  static {
    FormatException formatException = new FormatException();
    INSTANCE = formatException;
    formatException.setStackTrace(NO_TRACE);
  }
  
  private FormatException() {}
  
  private FormatException(Throwable paramThrowable) {
    super(paramThrowable);
  }
  
  public static FormatException getFormatInstance() {
    FormatException formatException;
    if (isStackTrace) {
      formatException = new FormatException();
    } else {
      formatException = INSTANCE;
    } 
    return formatException;
  }
  
  public static FormatException getFormatInstance(Throwable paramThrowable) {
    if (isStackTrace) {
      paramThrowable = new FormatException(paramThrowable);
    } else {
      paramThrowable = INSTANCE;
    } 
    return (FormatException)paramThrowable;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\FormatException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */