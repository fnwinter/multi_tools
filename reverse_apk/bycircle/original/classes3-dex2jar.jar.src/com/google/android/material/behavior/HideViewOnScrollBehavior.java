package com.google.android.material.behavior;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.content.Context;
import android.util.AttributeSet;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import android.view.accessibility.AccessibilityManager;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.content.ContextCompat;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.motion.MotionUtils;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.Iterator;
import java.util.LinkedHashSet;

public class HideViewOnScrollBehavior<V extends View> extends CoordinatorLayout.Behavior<V> {
  private static final int DEFAULT_ENTER_ANIMATION_DURATION_MS = 225;
  
  private static final int DEFAULT_EXIT_ANIMATION_DURATION_MS = 175;
  
  public static final int EDGE_BOTTOM = 1;
  
  public static final int EDGE_LEFT = 2;
  
  public static final int EDGE_RIGHT = 0;
  
  private static final int ENTER_ANIM_DURATION_ATTR = R.attr.motionDurationLong2;
  
  private static final int ENTER_EXIT_ANIM_EASING_ATTR;
  
  private static final int EXIT_ANIM_DURATION_ATTR = R.attr.motionDurationMedium4;
  
  public static final int STATE_SCROLLED_IN = 2;
  
  public static final int STATE_SCROLLED_OUT = 1;
  
  private AccessibilityManager accessibilityManager;
  
  private int additionalHiddenOffset = 0;
  
  private ViewPropertyAnimator currentAnimator;
  
  private int currentState = 2;
  
  private boolean disableOnTouchExploration = true;
  
  private int enterAnimDuration;
  
  private TimeInterpolator enterAnimInterpolator;
  
  private int exitAnimDuration;
  
  private TimeInterpolator exitAnimInterpolator;
  
  private HideViewOnScrollDelegate hideOnScrollViewDelegate;
  
  private final LinkedHashSet<OnScrollStateChangedListener> onScrollStateChangedListeners = new LinkedHashSet<>();
  
  private int size = 0;
  
  private AccessibilityManager.TouchExplorationStateChangeListener touchExplorationListener;
  
  private boolean viewEdgeOverride = false;
  
  static {
    ENTER_EXIT_ANIM_EASING_ATTR = R.attr.motionEasingEmphasizedInterpolator;
  }
  
  public HideViewOnScrollBehavior() {}
  
  public HideViewOnScrollBehavior(int paramInt) {
    this();
    setViewEdge(paramInt);
  }
  
  public HideViewOnScrollBehavior(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  private void animateChildTo(V paramV, int paramInt, long paramLong, TimeInterpolator paramTimeInterpolator) {
    this.currentAnimator = this.hideOnScrollViewDelegate.<V>getViewTranslationAnimator(paramV, paramInt).setInterpolator(paramTimeInterpolator).setDuration(paramLong).setListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final HideViewOnScrollBehavior this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            HideViewOnScrollBehavior.access$202(HideViewOnScrollBehavior.this, null);
          }
        });
  }
  
  private void disableIfTouchExplorationEnabled(V paramV) {
    if (this.accessibilityManager == null)
      this.accessibilityManager = (AccessibilityManager)ContextCompat.getSystemService(paramV.getContext(), AccessibilityManager.class); 
    if (this.accessibilityManager != null && this.touchExplorationListener == null) {
      HideViewOnScrollBehavior$$ExternalSyntheticLambda0 hideViewOnScrollBehavior$$ExternalSyntheticLambda0 = new HideViewOnScrollBehavior$$ExternalSyntheticLambda0(this, (View)paramV);
      this.touchExplorationListener = hideViewOnScrollBehavior$$ExternalSyntheticLambda0;
      this.accessibilityManager.addTouchExplorationStateChangeListener(hideViewOnScrollBehavior$$ExternalSyntheticLambda0);
      paramV.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            final HideViewOnScrollBehavior this$0;
            
            public void onViewAttachedToWindow(View param1View) {}
            
            public void onViewDetachedFromWindow(View param1View) {
              if (HideViewOnScrollBehavior.this.touchExplorationListener != null && HideViewOnScrollBehavior.this.accessibilityManager != null) {
                HideViewOnScrollBehavior.this.accessibilityManager.removeTouchExplorationStateChangeListener(HideViewOnScrollBehavior.this.touchExplorationListener);
                HideViewOnScrollBehavior.access$002(HideViewOnScrollBehavior.this, null);
              } 
            }
          });
    } 
  }
  
  public static <V extends View> HideViewOnScrollBehavior<V> from(V paramV) {
    ViewGroup.LayoutParams layoutParams = paramV.getLayoutParams();
    if (layoutParams instanceof CoordinatorLayout.LayoutParams) {
      CoordinatorLayout.Behavior behavior = ((CoordinatorLayout.LayoutParams)layoutParams).getBehavior();
      if (behavior instanceof HideViewOnScrollBehavior)
        return (HideViewOnScrollBehavior<V>)behavior; 
      throw new IllegalArgumentException("The view is not associated with HideViewOnScrollBehavior");
    } 
    throw new IllegalArgumentException("The view is not a child of CoordinatorLayout");
  }
  
  private boolean isGravityBottom(int paramInt) {
    return (paramInt == 80 || paramInt == 81);
  }
  
  private boolean isGravityLeft(int paramInt) {
    return (paramInt == 3 || paramInt == 19);
  }
  
  private void setViewEdge(V paramV, int paramInt) {
    if (this.viewEdgeOverride)
      return; 
    int i = ((CoordinatorLayout.LayoutParams)paramV.getLayoutParams()).gravity;
    if (isGravityBottom(i)) {
      setViewEdgeInternal(1);
    } else {
      if (isGravityLeft(Gravity.getAbsoluteGravity(i, paramInt))) {
        paramInt = 2;
      } else {
        paramInt = 0;
      } 
      setViewEdgeInternal(paramInt);
    } 
  }
  
  private void setViewEdgeInternal(int paramInt) {
    HideViewOnScrollDelegate hideViewOnScrollDelegate = this.hideOnScrollViewDelegate;
    if (hideViewOnScrollDelegate == null || hideViewOnScrollDelegate.getViewEdge() != paramInt)
      if (paramInt != 0) {
        if (paramInt != 1) {
          if (paramInt == 2) {
            this.hideOnScrollViewDelegate = new HideLeftViewOnScrollDelegate();
          } else {
            throw new IllegalArgumentException("Invalid view edge position value: " + paramInt + ". Must be 0, 1 or 2.");
          } 
        } else {
          this.hideOnScrollViewDelegate = new HideBottomViewOnScrollDelegate();
        } 
      } else {
        this.hideOnScrollViewDelegate = new HideRightViewOnScrollDelegate();
      }  
  }
  
  private void updateCurrentState(V paramV, int paramInt) {
    this.currentState = paramInt;
    Iterator<OnScrollStateChangedListener> iterator = this.onScrollStateChangedListeners.iterator();
    while (iterator.hasNext())
      ((OnScrollStateChangedListener)iterator.next()).onStateChanged((View)paramV, this.currentState); 
  }
  
  public void addOnScrollStateChangedListener(OnScrollStateChangedListener paramOnScrollStateChangedListener) {
    this.onScrollStateChangedListeners.add(paramOnScrollStateChangedListener);
  }
  
  public void clearOnScrollStateChangedListeners() {
    this.onScrollStateChangedListeners.clear();
  }
  
  public void disableOnTouchExploration(boolean paramBoolean) {
    this.disableOnTouchExploration = paramBoolean;
  }
  
  public boolean isDisabledOnTouchExploration() {
    return this.disableOnTouchExploration;
  }
  
  public boolean isScrolledIn() {
    boolean bool;
    if (this.currentState == 2) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isScrolledOut() {
    int i = this.currentState;
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  public boolean onLayoutChild(CoordinatorLayout paramCoordinatorLayout, V paramV, int paramInt) {
    disableIfTouchExplorationEnabled(paramV);
    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)paramV.getLayoutParams();
    setViewEdge(paramV, paramInt);
    this.size = this.hideOnScrollViewDelegate.getSize(paramV, marginLayoutParams);
    this.enterAnimDuration = MotionUtils.resolveThemeDuration(paramV.getContext(), ENTER_ANIM_DURATION_ATTR, 225);
    this.exitAnimDuration = MotionUtils.resolveThemeDuration(paramV.getContext(), EXIT_ANIM_DURATION_ATTR, 175);
    Context context = paramV.getContext();
    int i = ENTER_EXIT_ANIM_EASING_ATTR;
    this.enterAnimInterpolator = MotionUtils.resolveThemeInterpolator(context, i, AnimationUtils.LINEAR_OUT_SLOW_IN_INTERPOLATOR);
    this.exitAnimInterpolator = MotionUtils.resolveThemeInterpolator(paramV.getContext(), i, AnimationUtils.FAST_OUT_LINEAR_IN_INTERPOLATOR);
    return super.onLayoutChild(paramCoordinatorLayout, (View)paramV, paramInt);
  }
  
  public void onNestedScroll(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int[] paramArrayOfint) {
    if (paramInt2 > 0) {
      slideOut(paramV);
    } else if (paramInt2 < 0) {
      slideIn(paramV);
    } 
  }
  
  public boolean onStartNestedScroll(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView1, View paramView2, int paramInt1, int paramInt2) {
    boolean bool;
    if (paramInt1 == 2) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void removeOnScrollStateChangedListener(OnScrollStateChangedListener paramOnScrollStateChangedListener) {
    this.onScrollStateChangedListeners.remove(paramOnScrollStateChangedListener);
  }
  
  public void setAdditionalHiddenOffset(V paramV, int paramInt) {
    this.additionalHiddenOffset = paramInt;
    if (this.currentState == 1)
      this.hideOnScrollViewDelegate.setAdditionalHiddenOffset(paramV, this.size, paramInt); 
  }
  
  public void setViewEdge(int paramInt) {
    this.viewEdgeOverride = true;
    setViewEdgeInternal(paramInt);
  }
  
  public void slideIn(V paramV) {
    slideIn(paramV, true);
  }
  
  public void slideIn(V paramV, boolean paramBoolean) {
    if (isScrolledIn())
      return; 
    ViewPropertyAnimator viewPropertyAnimator = this.currentAnimator;
    if (viewPropertyAnimator != null) {
      viewPropertyAnimator.cancel();
      paramV.clearAnimation();
    } 
    updateCurrentState(paramV, 2);
    int i = this.hideOnScrollViewDelegate.getTargetTranslation();
    if (paramBoolean) {
      animateChildTo(paramV, i, this.enterAnimDuration, this.enterAnimInterpolator);
    } else {
      this.hideOnScrollViewDelegate.setViewTranslation(paramV, i);
    } 
  }
  
  public void slideOut(V paramV) {
    slideOut(paramV, true);
  }
  
  public void slideOut(V paramV, boolean paramBoolean) {
    if (isScrolledOut())
      return; 
    if (this.disableOnTouchExploration) {
      AccessibilityManager accessibilityManager = this.accessibilityManager;
      if (accessibilityManager != null && accessibilityManager.isTouchExplorationEnabled())
        return; 
    } 
    ViewPropertyAnimator viewPropertyAnimator = this.currentAnimator;
    if (viewPropertyAnimator != null) {
      viewPropertyAnimator.cancel();
      paramV.clearAnimation();
    } 
    updateCurrentState(paramV, 1);
    int i = this.size + this.additionalHiddenOffset;
    if (paramBoolean) {
      animateChildTo(paramV, i, this.exitAnimDuration, this.exitAnimInterpolator);
    } else {
      this.hideOnScrollViewDelegate.setViewTranslation(paramV, i);
    } 
  }
  
  public static interface OnScrollStateChangedListener {
    void onStateChanged(View param1View, int param1Int);
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface ScrollState {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\behavior\HideViewOnScrollBehavior.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */