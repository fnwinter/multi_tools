package com.ashokvarma.bottomnavigation.behaviour;

import android.view.View;
import android.view.animation.Interpolator;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.view.ViewCompat;
import androidx.core.view.ViewPropertyAnimatorCompat;
import androidx.interpolator.view.animation.FastOutSlowInInterpolator;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import java.util.List;

public class BottomNavBarFabBehaviour extends CoordinatorLayout.Behavior<FloatingActionButton> {
  static final Interpolator FAST_OUT_SLOW_IN_INTERPOLATOR = (Interpolator)new FastOutSlowInInterpolator();
  
  ViewPropertyAnimatorCompat mFabTranslationYAnimator;
  
  private void ensureOrCancelAnimator(FloatingActionButton paramFloatingActionButton) {
    ViewPropertyAnimatorCompat viewPropertyAnimatorCompat = this.mFabTranslationYAnimator;
    if (viewPropertyAnimatorCompat == null) {
      ViewPropertyAnimatorCompat viewPropertyAnimatorCompat1 = ViewCompat.animate((View)paramFloatingActionButton);
      this.mFabTranslationYAnimator = viewPropertyAnimatorCompat1;
      viewPropertyAnimatorCompat1.setDuration(400L);
      this.mFabTranslationYAnimator.setInterpolator(FAST_OUT_SLOW_IN_INTERPOLATOR);
    } else {
      viewPropertyAnimatorCompat.cancel();
    } 
  }
  
  private float[] getFabTranslationYForBottomNavigationBar(CoordinatorLayout paramCoordinatorLayout, FloatingActionButton paramFloatingActionButton) {
    List<View> list = paramCoordinatorLayout.getDependencies((View)paramFloatingActionButton);
    int i = list.size();
    float f1 = 0.0F;
    float f2 = 0.0F;
    byte b = 0;
    while (b < i) {
      View view = list.get(b);
      float f = f1;
      if (view instanceof com.ashokvarma.bottomnavigation.BottomNavigationBar) {
        f2 = view.getHeight();
        f = Math.min(f1, ViewCompat.getTranslationY(view) - f2);
      } 
      b++;
      f1 = f;
    } 
    return new float[] { f1, f2 };
  }
  
  private float getFabTranslationYForSnackBar(CoordinatorLayout paramCoordinatorLayout, FloatingActionButton paramFloatingActionButton) {
    List<View> list = paramCoordinatorLayout.getDependencies((View)paramFloatingActionButton);
    int i = list.size();
    float f = 0.0F;
    byte b = 0;
    while (b < i) {
      View view = list.get(b);
      float f1 = f;
      if (view instanceof com.google.android.material.snackbar.Snackbar.SnackbarLayout) {
        f1 = f;
        if (paramCoordinatorLayout.doViewsOverlap((View)paramFloatingActionButton, view))
          f1 = Math.min(f, ViewCompat.getTranslationY(view) - view.getHeight()); 
      } 
      b++;
      f = f1;
    } 
    return f;
  }
  
  private boolean isDependent(View paramView) {
    return (paramView instanceof com.ashokvarma.bottomnavigation.BottomNavigationBar || paramView instanceof com.google.android.material.snackbar.Snackbar.SnackbarLayout);
  }
  
  private void updateFabTranslationForBottomNavigationBar(CoordinatorLayout paramCoordinatorLayout, FloatingActionButton paramFloatingActionButton, View paramView) {
    float f3 = getFabTranslationYForSnackBar(paramCoordinatorLayout, paramFloatingActionButton);
    float[] arrayOfFloat = getFabTranslationYForBottomNavigationBar(paramCoordinatorLayout, paramFloatingActionButton);
    float f2 = arrayOfFloat[0];
    float f1 = arrayOfFloat[1];
    f1 = f3;
    if (f3 >= f2)
      f1 = f2; 
    f2 = ViewCompat.getTranslationY((View)paramFloatingActionButton);
    ensureOrCancelAnimator(paramFloatingActionButton);
    if (paramFloatingActionButton.isShown() && Math.abs(f2 - f1) > paramFloatingActionButton.getHeight() * 0.667F) {
      this.mFabTranslationYAnimator.translationY(f1).start();
    } else {
      ViewCompat.setTranslationY((View)paramFloatingActionButton, f1);
    } 
  }
  
  public boolean layoutDependsOn(CoordinatorLayout paramCoordinatorLayout, FloatingActionButton paramFloatingActionButton, View paramView) {
    return (isDependent(paramView) || super.layoutDependsOn(paramCoordinatorLayout, (View)paramFloatingActionButton, paramView));
  }
  
  public boolean onDependentViewChanged(CoordinatorLayout paramCoordinatorLayout, FloatingActionButton paramFloatingActionButton, View paramView) {
    if (isDependent(paramView)) {
      updateFabTranslationForBottomNavigationBar(paramCoordinatorLayout, paramFloatingActionButton, paramView);
      return false;
    } 
    return super.onDependentViewChanged(paramCoordinatorLayout, (View)paramFloatingActionButton, paramView);
  }
  
  public void onDependentViewRemoved(CoordinatorLayout paramCoordinatorLayout, FloatingActionButton paramFloatingActionButton, View paramView) {
    if (isDependent(paramView))
      updateFabTranslationForBottomNavigationBar(paramCoordinatorLayout, paramFloatingActionButton, paramView); 
  }
  
  public boolean onLayoutChild(CoordinatorLayout paramCoordinatorLayout, FloatingActionButton paramFloatingActionButton, int paramInt) {
    paramCoordinatorLayout.onLayoutChild((View)paramFloatingActionButton, paramInt);
    updateFabTranslationForBottomNavigationBar(paramCoordinatorLayout, paramFloatingActionButton, null);
    return super.onLayoutChild(paramCoordinatorLayout, (View)paramFloatingActionButton, paramInt);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ashokvarma\bottomnavigation\behaviour\BottomNavBarFabBehaviour.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */