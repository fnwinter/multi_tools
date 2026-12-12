package com.kongzue.dialogx.interfaces;

import com.kongzue.dialogx.util.TextInfo;

public abstract class MenuItemTextInfoInterceptor<D extends BaseDialog> {
  private boolean autoTintIconInLightOrDarkMode;
  
  public MenuItemTextInfoInterceptor() {}
  
  public MenuItemTextInfoInterceptor(boolean paramBoolean) {
    this.autoTintIconInLightOrDarkMode = paramBoolean;
  }
  
  public boolean isAutoTintIconInLightOrDarkMode() {
    return this.autoTintIconInLightOrDarkMode;
  }
  
  public abstract TextInfo menuItemTextInfo(D paramD, int paramInt, String paramString);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\interfaces\MenuItemTextInfoInterceptor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */