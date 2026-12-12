package com.google.zxing;

public final class ChecksumException extends ReaderException {
  private static final ChecksumException INSTANCE;
  
  static {
    ChecksumException checksumException = new ChecksumException();
    INSTANCE = checksumException;
    checksumException.setStackTrace(NO_TRACE);
  }
  
  private ChecksumException() {}
  
  private ChecksumException(Throwable paramThrowable) {
    super(paramThrowable);
  }
  
  public static ChecksumException getChecksumInstance() {
    ChecksumException checksumException;
    if (isStackTrace) {
      checksumException = new ChecksumException();
    } else {
      checksumException = INSTANCE;
    } 
    return checksumException;
  }
  
  public static ChecksumException getChecksumInstance(Throwable paramThrowable) {
    if (isStackTrace) {
      paramThrowable = new ChecksumException(paramThrowable);
    } else {
      paramThrowable = INSTANCE;
    } 
    return (ChecksumException)paramThrowable;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\ChecksumException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */