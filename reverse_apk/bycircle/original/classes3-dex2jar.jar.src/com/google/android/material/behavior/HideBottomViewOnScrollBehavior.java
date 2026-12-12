package com.google.android.material.behavior;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.content.Context;
import android.util.AttributeSet;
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

@Deprecated
public class HideBottomViewOnScrollBehavior<V extends View> extends CoordinatorLayout.Behavior<V> {
  private static final int DEFAULT_ENTER_ANIMATION_DURATION_MS = 225;
  
  private static final int DEFAULT_EXIT_ANIMATION_DURATION_MS = 175;
  
  private static final int ENTER_ANIM_DURATION_ATTR = R.attr.motionDurationLong2;
  
  private static final int ENTER_EXIT_ANIM_EASING_ATTR;
  
  private static final int EXIT_ANIM_DURATION_ATTR = R.attr.motionDurationMedium4;
  
  public static final int STATE_SCROLLED_DOWN = 1;
  
  public static final int STATE_SCROLLED_UP = 2;
  
  private AccessibilityManager accessibilityManager;
  
  private int additionalHiddenOffsetY = 0;
  
  private ViewPropertyAnimator currentAnimator;
  
  private int currentState = 2;
  
  private boolean disableOnTouchExploration = true;
  
  private int enterAnimDuration;
  
  private TimeInterpolator enterAnimInterpolator;
  
  private int exitAnimDuration;
  
  private TimeInterpolator exitAnimInterpolator;
  
  private int height = 0;
  
  private final LinkedHashSet<OnScrollStateChangedListener> onScrollStateChangedListeners = new LinkedHashSet<>();
  
  private AccessibilityManager.TouchExplorationStateChangeListener touchExplorationListener;
  
  static {
    ENTER_EXIT_ANIM_EASING_ATTR = R.attr.motionEasingEmphasizedInterpolator;
  }
  
  public HideBottomViewOnScrollBehavior() {}
  
  public HideBottomViewOnScrollBehavior(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  private void animateChildTo(V paramV, int paramInt, long paramLong, TimeInterpolator paramTimeInterpolator) {
    this.currentAnimator = paramV.animate().translationY(paramInt).setInterpolator(paramTimeInterpolator).setDuration(paramLong).setListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final HideBottomViewOnScrollBehavior this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            HideBottomViewOnScrollBehavior.access$202(HideBottomViewOnScrollBehavior.this, null);
          }
        });
  }
  
  private void disableIfTouchExplorationEnabled(V paramV) {
    if (this.accessibilityManager == null)
      this.accessibilityManager = (AccessibilityManager)ContextCompat.getSystemService(paramV.getContext(), AccessibilityManager.class); 
    if (this.accessibilityManager != null && this.touchExplorationListener == null) {
      HideBottomViewOnScrollBehavior$$ExternalSyntheticLambda0 hideBottomViewOnScrollBehavior$$ExternalSyntheticLambda0 = new HideBottomViewOnScrollBehavior$$ExternalSyntheticLambda0(this, (View)paramV);
      this.touchExplorationListener = hideBottomViewOnScrollBehavior$$ExternalSyntheticLambda0;
      this.accessibilityManager.addTouchExplorationStateChangeListener(hideBottomViewOnScrollBehavior$$ExternalSyntheticLambda0);
      paramV.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            final HideBottomViewOnScrollBehavior this$0;
            
            public void onViewAttachedToWindow(View param1View) {}
            
            public void onViewDetachedFromWindow(View param1View) {
              if (HideBottomViewOnScrollBehavior.this.touchExplorationListener != null && HideBottomViewOnScrollBehavior.this.accessibilityManager != null) {
                HideBottomViewOnScrollBehavior.this.accessibilityManager.removeTouchExplorationStateChangeListener(HideBottomViewOnScrollBehavior.this.touchExplorationListener);
                HideBottomViewOnScrollBehavior.access$002(HideBottomViewOnScrollBehavior.this, null);
              } 
            }
          });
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
  
  public boolean isScrolledDown() {
    int i = this.currentState;
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  public boolean isScrolledUp() {
    boolean bool;
    if (this.currentState == 2) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean onLayoutChild(CoordinatorLayout paramCoordinatorLayout, V paramV, int paramInt) {
    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)paramV.getLayoutParams();
    this.height = paramV.getMeasuredHeight() + marginLayoutParams.bottomMargin;
    this.enterAnimDuration = MotionUtils.resolveThemeDuration(paramV.getContext(), ENTER_ANIM_DURATION_ATTR, 225);
    this.exitAnimDuration = MotionUtils.resolveThemeDuration(paramV.getContext(), EXIT_ANIM_DURATION_ATTR, 175);
    Context context = paramV.getContext();
    int i = ENTER_EXIT_ANIM_EASING_ATTR;
    this.enterAnimInterpolator = MotionUtils.resolveThemeInterpolator(context, i, AnimationUtils.LINEAR_OUT_SLOW_IN_INTERPOLATOR);
    this.exitAnimInterpolator = MotionUtils.resolveThemeInterpolator(paramV.getContext(), i, AnimationUtils.FAST_OUT_LINEAR_IN_INTERPOLATOR);
    disableIfTouchExplorationEnabled(paramV);
    return super.onLayoutChild(paramCoordinatorLayout, (View)paramV, paramInt);
  }
  
  public void onNestedScroll(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int[] paramArrayOfint) {
    if (paramInt2 > 0) {
      slideDown(paramV);
    } else if (paramInt2 < 0) {
      slideUp(paramV);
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
  
  public void setAdditionalHiddenOffsetY(V paramV, int paramInt) {
    this.additionalHiddenOffsetY = paramInt;
    if (this.currentState == 1)
      paramV.setTranslationY((this.height + paramInt)); 
  }
  
  public void slideDown(V paramV) {
    slideDown(paramV, true);
  }
  
  public void slideDown(V paramV, boolean paramBoolean) {
    if (isScrolledDown())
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
    int i = this.height + this.additionalHiddenOffsetY;
    if (paramBoolean) {
      animateChildTo(paramV, i, this.exitAnimDuration, this.exitAnimInterpolator);
    } else {
      paramV.setTranslationY(i);
    } 
  }
  
  public void slideUp(V paramV) {
    slideUp(paramV, true);
  }
  
  public void slideUp(V paramV, boolean paramBoolean) {
    if (isScrolledUp())
      return; 
    ViewPropertyAnimator viewPropertyAnimator = this.currentAnimator;
    if (viewPropertyAnimator != null) {
      viewPropertyAnimator.cancel();
      paramV.clearAnimation();
    } 
    updateCurrentState(paramV, 2);
    if (paramBoolean) {
      animateChildTo(paramV, 0, this.enterAnimDuration, this.enterAnimInterpolator);
    } else {
      paramV.setTranslationY(false);
    } 
  }
  
  public static interface OnScrollStateChangedListener {
    void onStateChanged(View param1View, int param1Int);
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface ScrollState {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\behavior\HideBottomViewOnScrollBehavior.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */