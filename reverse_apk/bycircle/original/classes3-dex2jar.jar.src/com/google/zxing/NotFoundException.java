package com.google.zxing;

public final class NotFoundException extends ReaderException {
  private static final NotFoundException INSTANCE;
  
  static {
    NotFoundException notFoundException = new NotFoundException();
    INSTANCE = notFoundException;
    notFoundException.setStackTrace(NO_TRACE);
  }
  
  public static NotFoundException getNotFoundInstance() {
    NotFoundException notFoundException;
    if (isStackTrace) {
      notFoundException = new NotFoundException();
    } else {
      notFoundException = INSTANCE;
    } 
    return notFoundException;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\NotFoundException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */