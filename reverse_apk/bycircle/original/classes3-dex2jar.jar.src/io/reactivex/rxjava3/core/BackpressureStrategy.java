package io.reactivex.rxjava3.core;

public enum BackpressureStrategy {
  BUFFER, DROP, ERROR, LATEST, MISSING;
  
  private static final BackpressureStrategy[] $VALUES;
  
  static {
    BackpressureStrategy backpressureStrategy1 = new BackpressureStrategy("MISSING", 0);
    MISSING = backpressureStrategy1;
    BackpressureStrategy backpressureStrategy4 = new BackpressureStrategy("ERROR", 1);
    ERROR = backpressureStrategy4;
    BackpressureStrategy backpressureStrategy5 = new BackpressureStrategy("BUFFER", 2);
    BUFFER = backpressureStrategy5;
    BackpressureStrategy backpressureStrategy2 = new BackpressureStrategy("DROP", 3);
    DROP = backpressureStrategy2;
    BackpressureStrategy backpressureStrategy3 = new BackpressureStrategy("LATEST", 4);
    LATEST = backpressureStrategy3;
    $VALUES = new BackpressureStrategy[] { backpressureStrategy1, backpressureStrategy4, backpressureStrategy5, backpressureStrategy2, backpressureStrategy3 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\BackpressureStrategy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */