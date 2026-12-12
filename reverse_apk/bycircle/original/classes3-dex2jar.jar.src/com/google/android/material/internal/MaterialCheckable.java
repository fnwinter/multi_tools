package com.google.android.material.internal;

import android.widget.Checkable;

public interface MaterialCheckable<T extends MaterialCheckable<T>> extends Checkable {
  int getId();
  
  void setInternalOnCheckedChangeListener(OnCheckedChangeListener<T> paramOnCheckedChangeListener);
  
  public static interface OnCheckedChangeListener<C> {
    void onCheckedChanged(C param1C, boolean param1Boolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\MaterialCheckable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */