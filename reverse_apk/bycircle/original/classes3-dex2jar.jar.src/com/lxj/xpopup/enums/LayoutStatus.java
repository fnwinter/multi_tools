package com.lxj.xpopup.enums;

public enum LayoutStatus {
  Close, Closing, Open, Opening;
  
  private static final LayoutStatus[] $VALUES;
  
  static {
    LayoutStatus layoutStatus4 = new LayoutStatus("Open", 0);
    Open = layoutStatus4;
    LayoutStatus layoutStatus2 = new LayoutStatus("Close", 1);
    Close = layoutStatus2;
    LayoutStatus layoutStatus3 = new LayoutStatus("Opening", 2);
    Opening = layoutStatus3;
    LayoutStatus layoutStatus1 = new LayoutStatus("Closing", 3);
    Closing = layoutStatus1;
    $VALUES = new LayoutStatus[] { layoutStatus4, layoutStatus2, layoutStatus3, layoutStatus1 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\enums\LayoutStatus.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */