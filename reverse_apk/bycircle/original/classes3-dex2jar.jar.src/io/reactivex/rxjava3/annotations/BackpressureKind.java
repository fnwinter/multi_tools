package io.reactivex.rxjava3.annotations;

public enum BackpressureKind {
  ERROR, FULL, NONE, PASS_THROUGH, SPECIAL, UNBOUNDED_IN;
  
  private static final BackpressureKind[] $VALUES;
  
  static {
    BackpressureKind backpressureKind1 = new BackpressureKind("PASS_THROUGH", 0);
    PASS_THROUGH = backpressureKind1;
    BackpressureKind backpressureKind6 = new BackpressureKind("FULL", 1);
    FULL = backpressureKind6;
    BackpressureKind backpressureKind4 = new BackpressureKind("SPECIAL", 2);
    SPECIAL = backpressureKind4;
    BackpressureKind backpressureKind2 = new BackpressureKind("UNBOUNDED_IN", 3);
    UNBOUNDED_IN = backpressureKind2;
    BackpressureKind backpressureKind5 = new BackpressureKind("ERROR", 4);
    ERROR = backpressureKind5;
    BackpressureKind backpressureKind3 = new BackpressureKind("NONE", 5);
    NONE = backpressureKind3;
    $VALUES = new BackpressureKind[] { backpressureKind1, backpressureKind6, backpressureKind4, backpressureKind2, backpressureKind5, backpressureKind3 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\annotations\BackpressureKind.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */