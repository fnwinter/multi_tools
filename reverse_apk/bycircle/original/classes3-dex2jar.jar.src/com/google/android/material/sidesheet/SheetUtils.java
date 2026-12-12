package com.google.android.material.sidesheet;

final class SheetUtils {
  static boolean isSwipeMostlyHorizontal(float paramFloat1, float paramFloat2) {
    boolean bool;
    if (Math.abs(paramFloat1) > Math.abs(paramFloat2)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\sidesheet\SheetUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */