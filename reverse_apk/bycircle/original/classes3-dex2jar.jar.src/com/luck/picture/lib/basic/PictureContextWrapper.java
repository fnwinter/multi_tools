package com.luck.picture.lib.basic;

import android.content.Context;
import android.content.ContextWrapper;
import com.luck.picture.lib.language.PictureLanguageUtils;

public class PictureContextWrapper extends ContextWrapper {
  public PictureContextWrapper(Context paramContext) {
    super(paramContext);
  }
  
  public static ContextWrapper wrap(Context paramContext, int paramInt1, int paramInt2) {
    if (paramInt1 != -2)
      PictureLanguageUtils.setAppLanguage(paramContext, paramInt1, paramInt2); 
    return new PictureContextWrapper(paramContext);
  }
  
  public Object getSystemService(String paramString) {
    return "audio".equals(paramString) ? getApplicationContext().getSystemService(paramString) : super.getSystemService(paramString);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\basic\PictureContextWrapper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */