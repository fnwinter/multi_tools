package com.ashokvarma.bottomnavigation.behaviour;

import android.view.View;
import android.view.animation.Interpolator;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.view.ViewCompat;
import androidx.interpolator.view.animation.FastOutSlowInInterpolator;
import com.ashokvarma.bottomnavigation.BottomNavigationBar;
import com.google.android.material.snackbar.Snackbar;
import java.lang.ref.WeakReference;
import java.util.List;

public class BottomVerticalScrollBehavior<V extends View> extends VerticalScrollingBehavior<V> {
  private static final Interpolator INTERPOLATOR = (Interpolator)new FastOutSlowInInterpolator();
  
  private int mBottomNavHeight;
  
  private WeakReference<BottomNavigationBar> mViewRef;
  
  private Snackbar.SnackbarLayout getSnackBarInstance(CoordinatorLayout paramCoordinatorLayout, V paramV) {
    List<View> list = paramCoordinatorLayout.getDependencies((View)paramV);
    int i = list.size();
    for (byte b = 0; b < i; b++) {
      View view = list.get(b);
      if (view instanceof Snackbar.SnackbarLayout)
        return (Snackbar.SnackbarLayout)view; 
    } 
    return null;
  }
  
  private void handleDirection(CoordinatorLayout paramCoordinatorLayout, V paramV, int paramInt) {
    BottomNavigationBar bottomNavigationBar = this.mViewRef.get();
    if (bottomNavigationBar != null && bottomNavigationBar.isAutoHideEnabled())
      if (paramInt == -1 && bottomNavigationBar.isHidden()) {
        updateSnackBarPosition(paramCoordinatorLayout, paramV, (View)getSnackBarInstance(paramCoordinatorLayout, paramV), -this.mBottomNavHeight);
        bottomNavigationBar.show();
      } else if (paramInt == 1 && !bottomNavigationBar.isHidden()) {
        updateSnackBarPosition(paramCoordinatorLayout, paramV, (View)getSnackBarInstance(paramCoordinatorLayout, paramV), 0.0F);
        bottomNavigationBar.hide();
      }  
  }
  
  private boolean isDependent(View paramView) {
    return paramView instanceof Snackbar.SnackbarLayout;
  }
  
  private void updateSnackBarPosition(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView) {
    updateSnackBarPosition(paramCoordinatorLayout, paramV, paramView, ViewCompat.getTranslationY((View)paramV) - paramV.getHeight());
  }
  
  private void updateSnackBarPosition(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView, float paramFloat) {
    if (paramView != null && paramView instanceof Snackbar.SnackbarLayout)
      ViewCompat.animate(paramView).setInterpolator(INTERPOLATOR).setDuration(80L).setStartDelay(0L).translationY(paramFloat).start(); 
  }
  
  public boolean layoutDependsOn(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView) {
    return (isDependent(paramView) || super.layoutDependsOn(paramCoordinatorLayout, (View)paramV, paramView));
  }
  
  public boolean onDependentViewChanged(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView) {
    if (isDependent(paramView)) {
      updateSnackBarPosition(paramCoordinatorLayout, paramV, paramView);
      return false;
    } 
    return super.onDependentViewChanged(paramCoordinatorLayout, (View)paramV, paramView);
  }
  
  public boolean onLayoutChild(CoordinatorLayout paramCoordinatorLayout, final V child, int paramInt) {
    paramCoordinatorLayout.onLayoutChild((View)child, paramInt);
    if (child instanceof BottomNavigationBar)
      this.mViewRef = new WeakReference<>((BottomNavigationBar)child); 
    child.post(new Runnable() {
          final BottomVerticalScrollBehavior this$0;
          
          final View val$child;
          
          public void run() {
            BottomVerticalScrollBehavior.access$002(BottomVerticalScrollBehavior.this, child.getHeight());
          }
        });
    updateSnackBarPosition(paramCoordinatorLayout, child, (View)getSnackBarInstance(paramCoordinatorLayout, child));
    return super.onLayoutChild(paramCoordinatorLayout, (View)child, paramInt);
  }
  
  protected boolean onNestedDirectionFling(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView, float paramFloat1, float paramFloat2, boolean paramBoolean, int paramInt) {
    return paramBoolean;
  }
  
  public void onNestedVerticalPreScroll(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView, int paramInt1, int paramInt2, int[] paramArrayOfint, int paramInt3) {}
  
  public void onNestedVerticalScrollConsumed(CoordinatorLayout paramCoordinatorLayout, V paramV, int paramInt1, int paramInt2, int paramInt3) {
    handleDirection(paramCoordinatorLayout, paramV, paramInt1);
  }
  
  public void onNestedVerticalScrollUnconsumed(CoordinatorLayout paramCoordinatorLayout, V paramV, int paramInt1, int paramInt2, int paramInt3) {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ashokvarma\bottomnavigation\behaviour\BottomVerticalScrollBehavior.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */