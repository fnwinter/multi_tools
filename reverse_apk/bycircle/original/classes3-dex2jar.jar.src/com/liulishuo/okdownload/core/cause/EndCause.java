package com.liulishuo.okdownload.core.cause;

public enum EndCause {
  CANCELED, COMPLETED, ERROR, FILE_BUSY, PRE_ALLOCATE_FAILED, SAME_TASK_BUSY;
  
  private static final EndCause[] $VALUES;
  
  static {
    EndCause endCause2 = new EndCause("COMPLETED", 0);
    COMPLETED = endCause2;
    EndCause endCause3 = new EndCause("ERROR", 1);
    ERROR = endCause3;
    EndCause endCause1 = new EndCause("CANCELED", 2);
    CANCELED = endCause1;
    EndCause endCause4 = new EndCause("FILE_BUSY", 3);
    FILE_BUSY = endCause4;
    EndCause endCause6 = new EndCause("SAME_TASK_BUSY", 4);
    SAME_TASK_BUSY = endCause6;
    EndCause endCause5 = new EndCause("PRE_ALLOCATE_FAILED", 5);
    PRE_ALLOCATE_FAILED = endCause5;
    $VALUES = new EndCause[] { endCause2, endCause3, endCause1, endCause4, endCause6, endCause5 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\cause\EndCause.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */