package com.luck.picture.lib.animators;

import android.view.View;
import androidx.core.view.ViewCompat;

public final class ViewHelper {
  public static void clear(View paramView) {
    paramView.setAlpha(1.0F);
    paramView.setScaleY(1.0F);
    paramView.setScaleX(1.0F);
    paramView.setTranslationY(0.0F);
    paramView.setTranslationX(0.0F);
    paramView.setRotation(0.0F);
    paramView.setRotationY(0.0F);
    paramView.setRotationX(0.0F);
    paramView.setPivotY((paramView.getMeasuredHeight() / 2));
    paramView.setPivotX((paramView.getMeasuredWidth() / 2));
    ViewCompat.animate(paramView).setInterpolator(null).setStartDelay(0L);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\animators\ViewHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */