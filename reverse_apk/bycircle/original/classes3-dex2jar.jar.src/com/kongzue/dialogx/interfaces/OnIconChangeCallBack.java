package com.kongzue.dialogx.interfaces;

public abstract class OnIconChangeCallBack<D extends BaseDialog> {
  private boolean autoTintIconInLightOrDarkMode;
  
  public OnIconChangeCallBack() {}
  
  public OnIconChangeCallBack(boolean paramBoolean) {
    this.autoTintIconInLightOrDarkMode = paramBoolean;
  }
  
  public abstract int getIcon(D paramD, int paramInt, String paramString);
  
  public boolean isAutoTintIconInLightOrDarkMode() {
    return this.autoTintIconInLightOrDarkMode;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\interfaces\OnIconChangeCallBack.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */