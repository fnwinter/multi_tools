package com.google.android.material.internal;

import android.content.Context;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Build;
import android.view.Display;
import android.view.WindowManager;

public class WindowUtils {
  public static Rect getCurrentWindowBounds(Context paramContext) {
    WindowManager windowManager = (WindowManager)paramContext.getSystemService("window");
    return (Build.VERSION.SDK_INT >= 30) ? Api30Impl.getCurrentWindowBounds(windowManager) : Api17Impl.getCurrentWindowBounds(windowManager);
  }
  
  private static class Api17Impl {
    static Rect getCurrentWindowBounds(WindowManager param1WindowManager) {
      Display display = param1WindowManager.getDefaultDisplay();
      Point point = new Point();
      display.getRealSize(point);
      Rect rect = new Rect();
      rect.right = point.x;
      rect.bottom = point.y;
      return rect;
    }
  }
  
  private static class Api30Impl {
    static Rect getCurrentWindowBounds(WindowManager param1WindowManager) {
      return param1WindowManager.getCurrentWindowMetrics().getBounds();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\WindowUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */