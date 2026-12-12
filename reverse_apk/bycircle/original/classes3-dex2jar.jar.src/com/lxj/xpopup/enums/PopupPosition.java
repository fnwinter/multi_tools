package com.lxj.xpopup.enums;

public enum PopupPosition {
  Bottom, Left, Right, Top;
  
  private static final PopupPosition[] $VALUES;
  
  static {
    PopupPosition popupPosition4 = new PopupPosition("Left", 0);
    Left = popupPosition4;
    PopupPosition popupPosition1 = new PopupPosition("Right", 1);
    Right = popupPosition1;
    PopupPosition popupPosition2 = new PopupPosition("Top", 2);
    Top = popupPosition2;
    PopupPosition popupPosition3 = new PopupPosition("Bottom", 3);
    Bottom = popupPosition3;
    $VALUES = new PopupPosition[] { popupPosition4, popupPosition1, popupPosition2, popupPosition3 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\enums\PopupPosition.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */