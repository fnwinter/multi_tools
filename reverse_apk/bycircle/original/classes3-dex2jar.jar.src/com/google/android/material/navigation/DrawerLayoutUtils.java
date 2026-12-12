package com.google.android.material.navigation;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.graphics.Color;
import android.view.View;
import androidx.core.graphics.ColorUtils;
import androidx.drawerlayout.widget.DrawerLayout;
import com.google.android.material.animation.AnimationUtils;

public class DrawerLayoutUtils {
  private static final int DEFAULT_SCRIM_ALPHA = Color.alpha(-1728053248);
  
  private static final int DEFAULT_SCRIM_COLOR = -1728053248;
  
  public static Animator.AnimatorListener getScrimCloseAnimatorListener(final DrawerLayout drawerLayout, final View drawerView) {
    return (Animator.AnimatorListener)new AnimatorListenerAdapter() {
        final DrawerLayout val$drawerLayout;
        
        final View val$drawerView;
        
        public void onAnimationEnd(Animator param1Animator) {
          drawerLayout.closeDrawer(drawerView, false);
          drawerLayout.setScrimColor(-1728053248);
        }
      };
  }
  
  public static ValueAnimator.AnimatorUpdateListener getScrimCloseAnimatorUpdateListener(DrawerLayout paramDrawerLayout) {
    return new DrawerLayoutUtils$$ExternalSyntheticLambda0(paramDrawerLayout);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\navigation\DrawerLayoutUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */