package com.futuremind.recyclerviewfastscroll;

import android.graphics.drawable.Drawable;
import android.view.View;

public class Utils {
  public static float getValueInRange(float paramFloat1, float paramFloat2, float paramFloat3) {
    return Math.min(Math.max(paramFloat1, paramFloat3), paramFloat2);
  }
  
  public static float getViewRawX(View paramView) {
    int i = (int)paramView.getX();
    int[] arrayOfInt = new int[2];
    arrayOfInt[0] = i;
    arrayOfInt[1] = 0;
    ((View)paramView.getParent()).getLocationInWindow(arrayOfInt);
    return arrayOfInt[0];
  }
  
  public static float getViewRawY(View paramView) {
    int i = (int)paramView.getY();
    int[] arrayOfInt = new int[2];
    arrayOfInt[0] = 0;
    arrayOfInt[1] = i;
    ((View)paramView.getParent()).getLocationInWindow(arrayOfInt);
    return arrayOfInt[1];
  }
  
  public static void setBackground(View paramView, Drawable paramDrawable) {
    paramView.setBackground(paramDrawable);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\futuremind\recyclerviewfastscroll\Utils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */