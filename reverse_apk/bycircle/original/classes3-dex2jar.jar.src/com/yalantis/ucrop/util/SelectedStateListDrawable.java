package com.yalantis.ucrop.util;

import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;

public class SelectedStateListDrawable extends StateListDrawable {
  private int mSelectionColor;
  
  public SelectedStateListDrawable(Drawable paramDrawable, int paramInt) {
    this.mSelectionColor = paramInt;
    addState(new int[] { 16842913 }, paramDrawable);
    addState(new int[0], paramDrawable);
  }
  
  public boolean isStateful() {
    return true;
  }
  
  protected boolean onStateChange(int[] paramArrayOfint) {
    int i = paramArrayOfint.length;
    byte b = 0;
    boolean bool = false;
    while (b < i) {
      if (paramArrayOfint[b] == 16842913)
        bool = true; 
      b++;
    } 
    if (bool) {
      setColorFilter(this.mSelectionColor, PorterDuff.Mode.SRC_ATOP);
    } else {
      clearColorFilter();
    } 
    return super.onStateChange(paramArrayOfint);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucro\\util\SelectedStateListDrawable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */