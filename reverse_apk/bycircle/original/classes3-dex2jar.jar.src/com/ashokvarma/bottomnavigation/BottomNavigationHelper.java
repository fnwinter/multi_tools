package com.ashokvarma.bottomnavigation;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewAnimationUtils;

class BottomNavigationHelper {
  static void bindTabWithData(BottomNavigationItem paramBottomNavigationItem, BottomNavigationTab paramBottomNavigationTab, BottomNavigationBar paramBottomNavigationBar) {
    Context context = paramBottomNavigationBar.getContext();
    paramBottomNavigationTab.setLabel(paramBottomNavigationItem.getTitle(context));
    paramBottomNavigationTab.setIcon(paramBottomNavigationItem.getIcon(context));
    int i = paramBottomNavigationItem.getActiveColor(context);
    int j = paramBottomNavigationItem.getInActiveColor(context);
    if (i != 0) {
      paramBottomNavigationTab.setActiveColor(i);
    } else {
      paramBottomNavigationTab.setActiveColor(paramBottomNavigationBar.getActiveColor());
    } 
    if (j != 0) {
      paramBottomNavigationTab.setInactiveColor(j);
    } else {
      paramBottomNavigationTab.setInactiveColor(paramBottomNavigationBar.getInActiveColor());
    } 
    if (paramBottomNavigationItem.isInActiveIconAvailable()) {
      Drawable drawable = paramBottomNavigationItem.getInactiveIcon(context);
      if (drawable != null)
        paramBottomNavigationTab.setInactiveIcon(drawable); 
    } 
    paramBottomNavigationTab.setItemBackgroundColor(paramBottomNavigationBar.getBackgroundColor());
    BadgeItem badgeItem = paramBottomNavigationItem.getBadgeItem();
    if (badgeItem != null)
      badgeItem.bindToBottomTab(paramBottomNavigationTab); 
  }
  
  static int[] getMeasurementsForFixedMode(Context paramContext, int paramInt1, int paramInt2, boolean paramBoolean) {
    int[] arrayOfInt = new int[2];
    int j = (int)paramContext.getResources().getDimension(R.dimen.fixed_min_width_small_views);
    int i = (int)paramContext.getResources().getDimension(R.dimen.fixed_min_width);
    paramInt1 /= paramInt2;
    if (paramInt1 < j && paramBoolean) {
      paramInt1 = (int)paramContext.getResources().getDimension(R.dimen.fixed_min_width);
    } else if (paramInt1 > i) {
      paramInt1 = i;
    } 
    arrayOfInt[0] = paramInt1;
    return arrayOfInt;
  }
  
  static int[] getMeasurementsForShiftingMode(Context paramContext, int paramInt1, int paramInt2, boolean paramBoolean) {
    int i = (int)paramContext.getResources().getDimension(R.dimen.shifting_min_width_inactive);
    int j = (int)paramContext.getResources().getDimension(R.dimen.shifting_max_width_inactive);
    double d2 = i;
    double d6 = paramInt2;
    double d1 = 0.5D + d6;
    double d5 = j;
    double d3 = 0.75D + d6;
    double d4 = paramInt1;
    if (d4 < d2 * d1) {
      if (paramBoolean) {
        paramInt2 = (int)(d2 * 1.5D);
        paramInt1 = i;
      } else {
        paramInt1 = (int)(d4 / d1);
        d1 = paramInt1 * 1.5D;
        paramInt2 = (int)d1;
      } 
    } else if (d4 > d5 * d3) {
      paramInt2 = (int)(d5 * 1.75D);
      paramInt1 = j;
    } else {
      d5 = d6 + 0.625D;
      paramInt1 = (int)(d4 / d1);
      paramInt2 = (int)(paramInt1 * 1.5D);
      if (d4 > d2 * d5) {
        paramInt1 = (int)(d4 / d5);
        paramInt2 = (int)(paramInt1 * 1.625D);
        if (d4 > d2 * d3) {
          paramInt1 = (int)(d4 / d3);
          d1 = paramInt1 * 1.75D;
        } else {
          return new int[] { paramInt1, paramInt2 };
        } 
      } else {
        return new int[] { paramInt1, paramInt2 };
      } 
      paramInt2 = (int)d1;
    } 
    return new int[] { paramInt1, paramInt2 };
  }
  
  static void setBackgroundWithRipple(View paramView1, final View backgroundView, final View bgOverlay, final int newColor, int paramInt2) {
    int k = (int)(paramView1.getX() + (paramView1.getMeasuredWidth() / 2));
    int i = paramView1.getMeasuredHeight() / 2;
    int j = backgroundView.getWidth();
    backgroundView.clearAnimation();
    bgOverlay.clearAnimation();
    Animator animator = ViewAnimationUtils.createCircularReveal(bgOverlay, k, i, 0.0F, j);
    animator.setDuration(paramInt2);
    animator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final View val$backgroundView;
          
          final View val$bgOverlay;
          
          final int val$newColor;
          
          private void onCancel() {
            backgroundView.setBackgroundColor(newColor);
            bgOverlay.setVisibility(8);
          }
          
          public void onAnimationCancel(Animator param1Animator) {
            onCancel();
          }
          
          public void onAnimationEnd(Animator param1Animator) {
            onCancel();
          }
        });
    bgOverlay.setBackgroundColor(newColor);
    bgOverlay.setVisibility(0);
    animator.start();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ashokvarma\bottomnavigation\BottomNavigationHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */