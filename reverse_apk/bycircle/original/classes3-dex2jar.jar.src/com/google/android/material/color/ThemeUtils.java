package com.google.android.material.color;

import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.view.View;
import android.view.Window;

public final class ThemeUtils {
  public static void applyThemeOverlay(Context paramContext, int paramInt) {
    paramContext.getTheme().applyStyle(paramInt, true);
    if (paramContext instanceof Activity) {
      Resources.Theme theme = getWindowDecorViewTheme((Activity)paramContext);
      if (theme != null)
        theme.applyStyle(paramInt, true); 
    } 
  }
  
  private static Resources.Theme getWindowDecorViewTheme(Activity paramActivity) {
    Window window = paramActivity.getWindow();
    if (window != null) {
      View view = window.peekDecorView();
      if (view != null) {
        Context context = view.getContext();
        if (context != null)
          return context.getTheme(); 
      } 
    } 
    return null;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\color\ThemeUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */