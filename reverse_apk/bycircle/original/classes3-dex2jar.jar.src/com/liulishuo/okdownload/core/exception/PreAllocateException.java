package com.liulishuo.okdownload.core.exception;

import java.io.IOException;

public class PreAllocateException extends IOException {
  private final long freeSpace;
  
  private final long requireSpace;
  
  public PreAllocateException(long paramLong1, long paramLong2) {
    super("There is Free space less than Require space: " + paramLong2 + " < " + paramLong1);
    this.requireSpace = paramLong1;
    this.freeSpace = paramLong2;
  }
  
  public long getFreeSpace() {
    return this.freeSpace;
  }
  
  public long getRequireSpace() {
    return this.requireSpace;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\exception\PreAllocateException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */