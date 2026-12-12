package com.lxj.xpopup.enums;

public enum PopupStatus {
  Dismiss, Dismissing, Show, Showing;
  
  private static final PopupStatus[] $VALUES;
  
  static {
    PopupStatus popupStatus4 = new PopupStatus("Show", 0);
    Show = popupStatus4;
    PopupStatus popupStatus3 = new PopupStatus("Showing", 1);
    Showing = popupStatus3;
    PopupStatus popupStatus2 = new PopupStatus("Dismiss", 2);
    Dismiss = popupStatus2;
    PopupStatus popupStatus1 = new PopupStatus("Dismissing", 3);
    Dismissing = popupStatus1;
    $VALUES = new PopupStatus[] { popupStatus4, popupStatus3, popupStatus2, popupStatus1 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\enums\PopupStatus.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */