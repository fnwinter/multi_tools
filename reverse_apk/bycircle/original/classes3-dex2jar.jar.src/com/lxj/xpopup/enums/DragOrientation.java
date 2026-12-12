package com.lxj.xpopup.enums;

public enum DragOrientation {
  DragToBottom, DragToLeft, DragToRight, DragToUp;
  
  private static final DragOrientation[] $VALUES;
  
  static {
    DragOrientation dragOrientation4 = new DragOrientation("DragToUp", 0);
    DragToUp = dragOrientation4;
    DragOrientation dragOrientation3 = new DragOrientation("DragToBottom", 1);
    DragToBottom = dragOrientation3;
    DragOrientation dragOrientation1 = new DragOrientation("DragToLeft", 2);
    DragToLeft = dragOrientation1;
    DragOrientation dragOrientation2 = new DragOrientation("DragToRight", 3);
    DragToRight = dragOrientation2;
    $VALUES = new DragOrientation[] { dragOrientation4, dragOrientation3, dragOrientation1, dragOrientation2 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\enums\DragOrientation.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */