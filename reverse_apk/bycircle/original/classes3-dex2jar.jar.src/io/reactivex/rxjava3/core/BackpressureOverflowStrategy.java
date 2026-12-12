package io.reactivex.rxjava3.core;

public enum BackpressureOverflowStrategy {
  DROP_LATEST, DROP_OLDEST, ERROR;
  
  private static final BackpressureOverflowStrategy[] $VALUES;
  
  static {
    BackpressureOverflowStrategy backpressureOverflowStrategy1 = new BackpressureOverflowStrategy("ERROR", 0);
    ERROR = backpressureOverflowStrategy1;
    BackpressureOverflowStrategy backpressureOverflowStrategy3 = new BackpressureOverflowStrategy("DROP_OLDEST", 1);
    DROP_OLDEST = backpressureOverflowStrategy3;
    BackpressureOverflowStrategy backpressureOverflowStrategy2 = new BackpressureOverflowStrategy("DROP_LATEST", 2);
    DROP_LATEST = backpressureOverflowStrategy2;
    $VALUES = new BackpressureOverflowStrategy[] { backpressureOverflowStrategy1, backpressureOverflowStrategy3, backpressureOverflowStrategy2 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\BackpressureOverflowStrategy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */