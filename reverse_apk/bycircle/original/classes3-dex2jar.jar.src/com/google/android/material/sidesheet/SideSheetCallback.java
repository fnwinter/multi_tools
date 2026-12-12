package com.google.android.material.sidesheet;

import android.view.View;

public abstract class SideSheetCallback implements SheetCallback {
  void onLayout(View paramView) {}
  
  public abstract void onSlide(View paramView, float paramFloat);
  
  public abstract void onStateChanged(View paramView, int paramInt);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\sidesheet\SideSheetCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */