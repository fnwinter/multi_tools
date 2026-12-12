package com.clj.fastble.data;

public enum BleScanState {
  STATE_IDLE, STATE_SCANNING;
  
  private static final BleScanState[] $VALUES;
  
  private int code;
  
  static {
    BleScanState bleScanState1 = new BleScanState("STATE_IDLE", 0, -1);
    STATE_IDLE = bleScanState1;
    BleScanState bleScanState2 = new BleScanState("STATE_SCANNING", 1, 1);
    STATE_SCANNING = bleScanState2;
    $VALUES = new BleScanState[] { bleScanState1, bleScanState2 };
  }
  
  BleScanState(int paramInt1) {
    this.code = paramInt1;
  }
  
  public int getCode() {
    return this.code;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\data\BleScanState.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */