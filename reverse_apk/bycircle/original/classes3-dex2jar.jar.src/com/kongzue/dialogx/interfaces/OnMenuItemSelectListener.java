package com.kongzue.dialogx.interfaces;

public abstract class OnMenuItemSelectListener<D> implements OnMenuItemClickListener<D> {
  @Deprecated
  public boolean onClick(D paramD, CharSequence paramCharSequence, int paramInt) {
    return true;
  }
  
  public void onMultiItemSelect(D paramD, CharSequence[] paramArrayOfCharSequence, int[] paramArrayOfint) {}
  
  public void onOneItemSelect(D paramD, CharSequence paramCharSequence, int paramInt, boolean paramBoolean) {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\interfaces\OnMenuItemSelectListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */