package com.google.android.material.snackbar;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.WindowInsets;
import android.view.accessibility.AccessibilityManager;
import android.widget.FrameLayout;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.core.view.AccessibilityDelegateCompat;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.behavior.SwipeDismissBehavior;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.internal.WindowUtils;
import com.google.android.material.motion.MotionUtils;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.ShapeAppearanceModel;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

public abstract class BaseTransientBottomBar<B extends BaseTransientBottomBar<B>> {
  public static final int ANIMATION_MODE_FADE = 1;
  
  public static final int ANIMATION_MODE_SLIDE = 0;
  
  private static final float ANIMATION_SCALE_FROM_VALUE = 0.8F;
  
  static final int DEFAULT_ANIMATION_FADE_DURATION = 180;
  
  private static final TimeInterpolator DEFAULT_ANIMATION_FADE_INTERPOLATOR;
  
  private static final int DEFAULT_ANIMATION_FADE_IN_DURATION = 150;
  
  private static final int DEFAULT_ANIMATION_FADE_OUT_DURATION = 75;
  
  private static final TimeInterpolator DEFAULT_ANIMATION_SCALE_INTERPOLATOR;
  
  private static final TimeInterpolator DEFAULT_ANIMATION_SLIDE_INTERPOLATOR = AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR;
  
  static final int DEFAULT_SLIDE_ANIMATION_DURATION = 250;
  
  public static final int LENGTH_INDEFINITE = -2;
  
  public static final int LENGTH_LONG = 0;
  
  public static final int LENGTH_SHORT = -1;
  
  static final int MSG_DISMISS = 1;
  
  static final int MSG_SHOW = 0;
  
  private static final int[] SNACKBAR_STYLE_ATTR;
  
  private static final String TAG;
  
  static final Handler handler;
  
  private final AccessibilityManager accessibilityManager;
  
  private Anchor anchor;
  
  private boolean anchorViewLayoutListenerEnabled = false;
  
  private final int animationFadeInDuration;
  
  private final TimeInterpolator animationFadeInterpolator;
  
  private final int animationFadeOutDuration;
  
  private final TimeInterpolator animationScaleInterpolator;
  
  private final int animationSlideDuration;
  
  private final TimeInterpolator animationSlideInterpolator;
  
  private int appliedBottomMarginGestureInset;
  
  private Behavior behavior;
  
  private final Runnable bottomMarginGestureInsetRunnable = new Runnable() {
      final BaseTransientBottomBar this$0;
      
      public void run() {
        if (BaseTransientBottomBar.this.view != null && BaseTransientBottomBar.this.context != null) {
          int i = WindowUtils.getCurrentWindowBounds(BaseTransientBottomBar.this.context).height() - BaseTransientBottomBar.this.getViewAbsoluteBottom() + (int)BaseTransientBottomBar.this.view.getTranslationY();
          if (i >= BaseTransientBottomBar.this.extraBottomMarginGestureInset) {
            BaseTransientBottomBar baseTransientBottomBar1 = BaseTransientBottomBar.this;
            BaseTransientBottomBar.access$302(baseTransientBottomBar1, baseTransientBottomBar1.extraBottomMarginGestureInset);
            return;
          } 
          ViewGroup.LayoutParams layoutParams = BaseTransientBottomBar.this.view.getLayoutParams();
          if (!(layoutParams instanceof ViewGroup.MarginLayoutParams)) {
            Log.w(BaseTransientBottomBar.TAG, "Unable to apply gesture inset because layout params are not MarginLayoutParams");
            return;
          } 
          BaseTransientBottomBar baseTransientBottomBar = BaseTransientBottomBar.this;
          BaseTransientBottomBar.access$302(baseTransientBottomBar, baseTransientBottomBar.extraBottomMarginGestureInset);
          ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)layoutParams;
          marginLayoutParams.bottomMargin += BaseTransientBottomBar.this.extraBottomMarginGestureInset - i;
          BaseTransientBottomBar.this.view.requestLayout();
        } 
      }
    };
  
  private List<BaseCallback<B>> callbacks;
  
  private final ContentViewCallback contentViewCallback;
  
  private final Context context;
  
  private int duration;
  
  private int extraBottomMarginAnchorView;
  
  private int extraBottomMarginGestureInset;
  
  private int extraBottomMarginWindowInset;
  
  private int extraLeftMarginWindowInset;
  
  private int extraRightMarginWindowInset;
  
  private boolean gestureInsetBottomIgnored;
  
  SnackbarManager.Callback managerCallback = new SnackbarManager.Callback() {
      final BaseTransientBottomBar this$0;
      
      public void dismiss(int param1Int) {
        BaseTransientBottomBar.handler.sendMessage(BaseTransientBottomBar.handler.obtainMessage(1, param1Int, 0, BaseTransientBottomBar.this));
      }
      
      public void show() {
        BaseTransientBottomBar.handler.sendMessage(BaseTransientBottomBar.handler.obtainMessage(0, BaseTransientBottomBar.this));
      }
    };
  
  private boolean pendingShowingView;
  
  private final ViewGroup targetParent;
  
  protected final SnackbarBaseLayout view;
  
  static {
    DEFAULT_ANIMATION_FADE_INTERPOLATOR = AnimationUtils.LINEAR_INTERPOLATOR;
    DEFAULT_ANIMATION_SCALE_INTERPOLATOR = AnimationUtils.LINEAR_OUT_SLOW_IN_INTERPOLATOR;
    SNACKBAR_STYLE_ATTR = new int[] { R.attr.snackbarStyle };
    TAG = "BaseTransientBottomBar";
    handler = new Handler(Looper.getMainLooper(), new Handler.Callback() {
          public boolean handleMessage(Message param1Message) {
            int i = param1Message.what;
            if (i != 0) {
              if (i != 1)
                return false; 
              ((BaseTransientBottomBar)param1Message.obj).hideView(param1Message.arg1);
              return true;
            } 
            ((BaseTransientBottomBar)param1Message.obj).showView();
            return true;
          }
        });
  }
  
  protected BaseTransientBottomBar(Context paramContext, ViewGroup paramViewGroup, View paramView, ContentViewCallback paramContentViewCallback) {
    if (paramViewGroup != null) {
      if (paramView != null) {
        if (paramContentViewCallback != null) {
          this.targetParent = paramViewGroup;
          this.contentViewCallback = paramContentViewCallback;
          this.context = paramContext;
          ThemeEnforcement.checkAppCompatTheme(paramContext);
          SnackbarBaseLayout snackbarBaseLayout = (SnackbarBaseLayout)LayoutInflater.from(paramContext).inflate(getSnackbarBaseLayoutResId(), paramViewGroup, false);
          this.view = snackbarBaseLayout;
          snackbarBaseLayout.setBaseTransientBottomBar(this);
          if (paramView instanceof SnackbarContentLayout) {
            paramContentViewCallback = (SnackbarContentLayout)paramView;
            paramContentViewCallback.updateActionTextColorAlphaIfNeeded(snackbarBaseLayout.getActionTextColorAlpha());
            paramContentViewCallback.setMaxInlineActionWidth(snackbarBaseLayout.getMaxInlineActionWidth());
          } 
          snackbarBaseLayout.addView(paramView);
          snackbarBaseLayout.setAccessibilityLiveRegion(1);
          snackbarBaseLayout.setImportantForAccessibility(1);
          snackbarBaseLayout.setFitsSystemWindows(true);
          ViewCompat.setOnApplyWindowInsetsListener((View)snackbarBaseLayout, new OnApplyWindowInsetsListener() {
                final BaseTransientBottomBar this$0;
                
                public WindowInsetsCompat onApplyWindowInsets(View param1View, WindowInsetsCompat param1WindowInsetsCompat) {
                  BaseTransientBottomBar.access$602(BaseTransientBottomBar.this, param1WindowInsetsCompat.getSystemWindowInsetBottom());
                  BaseTransientBottomBar.access$702(BaseTransientBottomBar.this, param1WindowInsetsCompat.getSystemWindowInsetLeft());
                  BaseTransientBottomBar.access$802(BaseTransientBottomBar.this, param1WindowInsetsCompat.getSystemWindowInsetRight());
                  BaseTransientBottomBar.this.updateMargins();
                  return param1WindowInsetsCompat;
                }
              });
          ViewCompat.setAccessibilityDelegate((View)snackbarBaseLayout, new AccessibilityDelegateCompat() {
                final BaseTransientBottomBar this$0;
                
                public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
                  super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
                  param1AccessibilityNodeInfoCompat.addAction(1048576);
                  param1AccessibilityNodeInfoCompat.setDismissable(true);
                }
                
                public boolean performAccessibilityAction(View param1View, int param1Int, Bundle param1Bundle) {
                  if (param1Int == 1048576) {
                    BaseTransientBottomBar.this.dismiss();
                    return true;
                  } 
                  return super.performAccessibilityAction(param1View, param1Int, param1Bundle);
                }
              });
          this.accessibilityManager = (AccessibilityManager)paramContext.getSystemService("accessibility");
          this.animationSlideDuration = MotionUtils.resolveThemeDuration(paramContext, R.attr.motionDurationLong2, 250);
          this.animationFadeInDuration = MotionUtils.resolveThemeDuration(paramContext, R.attr.motionDurationLong2, 150);
          this.animationFadeOutDuration = MotionUtils.resolveThemeDuration(paramContext, R.attr.motionDurationMedium1, 75);
          this.animationFadeInterpolator = MotionUtils.resolveThemeInterpolator(paramContext, R.attr.motionEasingEmphasizedInterpolator, DEFAULT_ANIMATION_FADE_INTERPOLATOR);
          this.animationScaleInterpolator = MotionUtils.resolveThemeInterpolator(paramContext, R.attr.motionEasingEmphasizedInterpolator, DEFAULT_ANIMATION_SCALE_INTERPOLATOR);
          this.animationSlideInterpolator = MotionUtils.resolveThemeInterpolator(paramContext, R.attr.motionEasingEmphasizedInterpolator, DEFAULT_ANIMATION_SLIDE_INTERPOLATOR);
          return;
        } 
        throw new IllegalArgumentException("Transient bottom bar must have non-null callback");
      } 
      throw new IllegalArgumentException("Transient bottom bar must have non-null content");
    } 
    throw new IllegalArgumentException("Transient bottom bar must have non-null parent");
  }
  
  protected BaseTransientBottomBar(ViewGroup paramViewGroup, View paramView, ContentViewCallback paramContentViewCallback) {
    this(paramViewGroup.getContext(), paramViewGroup, paramView, paramContentViewCallback);
  }
  
  private void animateViewOut(int paramInt) {
    if (this.view.getAnimationMode() == 1) {
      startFadeOutAnimation(paramInt);
    } else {
      startSlideOutAnimation(paramInt);
    } 
  }
  
  private int calculateBottomMarginForAnchorView() {
    if (getAnchorView() == null)
      return 0; 
    int[] arrayOfInt = new int[2];
    getAnchorView().getLocationOnScreen(arrayOfInt);
    int i = arrayOfInt[1];
    arrayOfInt = new int[2];
    this.targetParent.getLocationOnScreen(arrayOfInt);
    return arrayOfInt[1] + this.targetParent.getHeight() - i;
  }
  
  private static GradientDrawable createGradientDrawableBackground(int paramInt, Resources paramResources) {
    float f = paramResources.getDimension(R.dimen.mtrl_snackbar_background_corner_radius);
    GradientDrawable gradientDrawable = new GradientDrawable();
    gradientDrawable.setShape(0);
    gradientDrawable.setCornerRadius(f);
    gradientDrawable.setColor(paramInt);
    return gradientDrawable;
  }
  
  private static MaterialShapeDrawable createMaterialShapeDrawableBackground(int paramInt, ShapeAppearanceModel paramShapeAppearanceModel) {
    MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable(paramShapeAppearanceModel);
    materialShapeDrawable.setFillColor(ColorStateList.valueOf(paramInt));
    return materialShapeDrawable;
  }
  
  private ValueAnimator getAlphaAnimator(float... paramVarArgs) {
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(paramVarArgs);
    valueAnimator.setInterpolator(this.animationFadeInterpolator);
    valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final BaseTransientBottomBar this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            BaseTransientBottomBar.this.view.setAlpha(((Float)param1ValueAnimator.getAnimatedValue()).floatValue());
          }
        });
    return valueAnimator;
  }
  
  private ValueAnimator getScaleAnimator(float... paramVarArgs) {
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(paramVarArgs);
    valueAnimator.setInterpolator(this.animationScaleInterpolator);
    valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final BaseTransientBottomBar this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            float f = ((Float)param1ValueAnimator.getAnimatedValue()).floatValue();
            BaseTransientBottomBar.this.view.setScaleX(f);
            BaseTransientBottomBar.this.view.setScaleY(f);
          }
        });
    return valueAnimator;
  }
  
  private int getTranslationYBottom() {
    int j = this.view.getHeight();
    ViewGroup.LayoutParams layoutParams = this.view.getLayoutParams();
    int i = j;
    if (layoutParams instanceof ViewGroup.MarginLayoutParams)
      i = j + ((ViewGroup.MarginLayoutParams)layoutParams).bottomMargin; 
    return i;
  }
  
  private int getViewAbsoluteBottom() {
    int[] arrayOfInt = new int[2];
    this.view.getLocationInWindow(arrayOfInt);
    return arrayOfInt[1] + this.view.getHeight();
  }
  
  private boolean isSwipeDismissable() {
    boolean bool;
    ViewGroup.LayoutParams layoutParams = this.view.getLayoutParams();
    if (layoutParams instanceof CoordinatorLayout.LayoutParams && ((CoordinatorLayout.LayoutParams)layoutParams).getBehavior() instanceof SwipeDismissBehavior) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void recalculateAndUpdateMargins() {
    this.extraBottomMarginAnchorView = calculateBottomMarginForAnchorView();
    updateMargins();
  }
  
  private void setUpBehavior(CoordinatorLayout.LayoutParams paramLayoutParams) {
    Behavior behavior = this.behavior;
    SwipeDismissBehavior<? extends View> swipeDismissBehavior = behavior;
    if (behavior == null)
      swipeDismissBehavior = getNewBehavior(); 
    if (swipeDismissBehavior instanceof Behavior)
      ((Behavior)swipeDismissBehavior).setBaseTransientBottomBar(this); 
    swipeDismissBehavior.setListener(new SwipeDismissBehavior.OnDismissListener() {
          final BaseTransientBottomBar this$0;
          
          public void onDismiss(View param1View) {
            if (param1View.getParent() != null)
              param1View.setVisibility(8); 
            BaseTransientBottomBar.this.dispatchDismiss(0);
          }
          
          public void onDragStateChanged(int param1Int) {
            if (param1Int != 0) {
              if (param1Int == 1 || param1Int == 2)
                SnackbarManager.getInstance().pauseTimeout(BaseTransientBottomBar.this.managerCallback); 
            } else {
              SnackbarManager.getInstance().restoreTimeoutIfPaused(BaseTransientBottomBar.this.managerCallback);
            } 
          }
        });
    paramLayoutParams.setBehavior((CoordinatorLayout.Behavior)swipeDismissBehavior);
    if (getAnchorView() == null)
      paramLayoutParams.insetEdge = 80; 
  }
  
  private boolean shouldUpdateGestureInset() {
    boolean bool;
    if (this.extraBottomMarginGestureInset > 0 && !this.gestureInsetBottomIgnored && isSwipeDismissable()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void showViewImpl() {
    if (shouldAnimate()) {
      animateViewIn();
    } else {
      if (this.view.getParent() != null)
        this.view.setVisibility(0); 
      onViewShown();
    } 
  }
  
  private void startFadeInAnimation() {
    ValueAnimator valueAnimator1 = getAlphaAnimator(new float[] { 0.0F, 1.0F });
    ValueAnimator valueAnimator2 = getScaleAnimator(new float[] { 0.8F, 1.0F });
    AnimatorSet animatorSet = new AnimatorSet();
    animatorSet.playTogether(new Animator[] { (Animator)valueAnimator1, (Animator)valueAnimator2 });
    animatorSet.setDuration(this.animationFadeInDuration);
    animatorSet.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final BaseTransientBottomBar this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            BaseTransientBottomBar.this.onViewShown();
          }
        });
    animatorSet.start();
  }
  
  private void startFadeOutAnimation(final int event) {
    ValueAnimator valueAnimator = getAlphaAnimator(new float[] { 1.0F, 0.0F });
    valueAnimator.setDuration(this.animationFadeOutDuration);
    valueAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final BaseTransientBottomBar this$0;
          
          final int val$event;
          
          public void onAnimationEnd(Animator param1Animator) {
            BaseTransientBottomBar.this.onViewHidden(event);
          }
        });
    valueAnimator.start();
  }
  
  private void startSlideInAnimation() {
    int i = getTranslationYBottom();
    this.view.setTranslationY(i);
    ValueAnimator valueAnimator = new ValueAnimator();
    valueAnimator.setIntValues(new int[] { i, 0 });
    valueAnimator.setInterpolator(this.animationSlideInterpolator);
    valueAnimator.setDuration(this.animationSlideDuration);
    valueAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final BaseTransientBottomBar this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            BaseTransientBottomBar.this.onViewShown();
          }
          
          public void onAnimationStart(Animator param1Animator) {
            BaseTransientBottomBar.this.contentViewCallback.animateContentIn(BaseTransientBottomBar.this.animationSlideDuration - BaseTransientBottomBar.this.animationFadeInDuration, BaseTransientBottomBar.this.animationFadeInDuration);
          }
        });
    valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final BaseTransientBottomBar this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            int i = ((Integer)param1ValueAnimator.getAnimatedValue()).intValue();
            BaseTransientBottomBar.this.view.setTranslationY(i);
          }
        });
    valueAnimator.start();
  }
  
  private void startSlideOutAnimation(final int event) {
    ValueAnimator valueAnimator = new ValueAnimator();
    valueAnimator.setIntValues(new int[] { 0, getTranslationYBottom() });
    valueAnimator.setInterpolator(this.animationSlideInterpolator);
    valueAnimator.setDuration(this.animationSlideDuration);
    valueAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final BaseTransientBottomBar this$0;
          
          final int val$event;
          
          public void onAnimationEnd(Animator param1Animator) {
            BaseTransientBottomBar.this.onViewHidden(event);
          }
          
          public void onAnimationStart(Animator param1Animator) {
            BaseTransientBottomBar.this.contentViewCallback.animateContentOut(0, BaseTransientBottomBar.this.animationFadeOutDuration);
          }
        });
    valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final BaseTransientBottomBar this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            int i = ((Integer)param1ValueAnimator.getAnimatedValue()).intValue();
            BaseTransientBottomBar.this.view.setTranslationY(i);
          }
        });
    valueAnimator.start();
  }
  
  private void updateMargins() {
    int i;
    ViewGroup.LayoutParams layoutParams = this.view.getLayoutParams();
    if (!(layoutParams instanceof ViewGroup.MarginLayoutParams)) {
      Log.w(TAG, "Unable to update margins because layout params are not MarginLayoutParams");
      return;
    } 
    if (this.view.originalMargins == null) {
      Log.w(TAG, "Unable to update margins because original view margins are not set");
      return;
    } 
    if (this.view.getParent() == null)
      return; 
    if (getAnchorView() != null) {
      i = this.extraBottomMarginAnchorView;
    } else {
      i = this.extraBottomMarginWindowInset;
    } 
    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)layoutParams;
    int n = this.view.originalMargins.bottom + i;
    int k = this.view.originalMargins.left + this.extraLeftMarginWindowInset;
    int m = this.view.originalMargins.right + this.extraRightMarginWindowInset;
    int j = this.view.originalMargins.top;
    if (marginLayoutParams.bottomMargin != n || marginLayoutParams.leftMargin != k || marginLayoutParams.rightMargin != m || marginLayoutParams.topMargin != j) {
      i = 1;
    } else {
      i = 0;
    } 
    if (i != 0) {
      marginLayoutParams.bottomMargin = n;
      marginLayoutParams.leftMargin = k;
      marginLayoutParams.rightMargin = m;
      marginLayoutParams.topMargin = j;
      this.view.requestLayout();
    } 
    if ((i != 0 || this.appliedBottomMarginGestureInset != this.extraBottomMarginGestureInset) && Build.VERSION.SDK_INT >= 29 && shouldUpdateGestureInset()) {
      this.view.removeCallbacks(this.bottomMarginGestureInsetRunnable);
      this.view.post(this.bottomMarginGestureInsetRunnable);
    } 
  }
  
  public B addCallback(BaseCallback<B> paramBaseCallback) {
    if (paramBaseCallback == null)
      return (B)this; 
    if (this.callbacks == null)
      this.callbacks = new ArrayList<>(); 
    this.callbacks.add(paramBaseCallback);
    return (B)this;
  }
  
  void animateViewIn() {
    this.view.post(new Runnable() {
          final BaseTransientBottomBar this$0;
          
          public void run() {
            if (BaseTransientBottomBar.this.view == null)
              return; 
            if (BaseTransientBottomBar.this.view.getParent() != null)
              BaseTransientBottomBar.this.view.setVisibility(0); 
            if (BaseTransientBottomBar.this.view.getAnimationMode() == 1) {
              BaseTransientBottomBar.this.startFadeInAnimation();
            } else {
              BaseTransientBottomBar.this.startSlideInAnimation();
            } 
          }
        });
  }
  
  public void dismiss() {
    dispatchDismiss(3);
  }
  
  protected void dispatchDismiss(int paramInt) {
    SnackbarManager.getInstance().dismiss(this.managerCallback, paramInt);
  }
  
  public View getAnchorView() {
    View view;
    Anchor anchor = this.anchor;
    if (anchor == null) {
      anchor = null;
    } else {
      view = anchor.getAnchorView();
    } 
    return view;
  }
  
  public int getAnimationMode() {
    return this.view.getAnimationMode();
  }
  
  public Behavior getBehavior() {
    return this.behavior;
  }
  
  public Context getContext() {
    return this.context;
  }
  
  public int getDuration() {
    return this.duration;
  }
  
  protected SwipeDismissBehavior<? extends View> getNewBehavior() {
    return new Behavior();
  }
  
  protected int getSnackbarBaseLayoutResId() {
    int i;
    if (hasSnackbarStyleAttr()) {
      i = R.layout.mtrl_layout_snackbar;
    } else {
      i = R.layout.design_layout_snackbar;
    } 
    return i;
  }
  
  public View getView() {
    return (View)this.view;
  }
  
  protected boolean hasSnackbarStyleAttr() {
    TypedArray typedArray = this.context.obtainStyledAttributes(SNACKBAR_STYLE_ATTR);
    boolean bool = false;
    int i = typedArray.getResourceId(0, -1);
    typedArray.recycle();
    if (i != -1)
      bool = true; 
    return bool;
  }
  
  final void hideView(int paramInt) {
    if (shouldAnimate() && this.view.getVisibility() == 0) {
      animateViewOut(paramInt);
    } else {
      onViewHidden(paramInt);
    } 
  }
  
  public boolean isAnchorViewLayoutListenerEnabled() {
    return this.anchorViewLayoutListenerEnabled;
  }
  
  public boolean isGestureInsetBottomIgnored() {
    return this.gestureInsetBottomIgnored;
  }
  
  public boolean isShown() {
    return SnackbarManager.getInstance().isCurrent(this.managerCallback);
  }
  
  public boolean isShownOrQueued() {
    return SnackbarManager.getInstance().isCurrentOrNext(this.managerCallback);
  }
  
  void onAttachedToWindow() {
    if (Build.VERSION.SDK_INT >= 29) {
      WindowInsets windowInsets = this.view.getRootWindowInsets();
      if (windowInsets != null) {
        this.extraBottomMarginGestureInset = (windowInsets.getMandatorySystemGestureInsets()).bottom;
        updateMargins();
      } 
    } 
  }
  
  void onDetachedFromWindow() {
    if (isShownOrQueued())
      handler.post(new Runnable() {
            final BaseTransientBottomBar this$0;
            
            public void run() {
              BaseTransientBottomBar.this.onViewHidden(3);
            }
          }); 
  }
  
  void onLayoutChange() {
    if (this.pendingShowingView) {
      showViewImpl();
      this.pendingShowingView = false;
    } 
  }
  
  void onViewHidden(int paramInt) {
    SnackbarManager.getInstance().onDismissed(this.managerCallback);
    List<BaseCallback<B>> list = this.callbacks;
    if (list != null)
      for (int i = list.size() - 1; i >= 0; i--)
        ((BaseCallback<BaseTransientBottomBar>)this.callbacks.get(i)).onDismissed(this, paramInt);  
    ViewParent viewParent = this.view.getParent();
    if (viewParent instanceof ViewGroup)
      ((ViewGroup)viewParent).removeView((View)this.view); 
  }
  
  void onViewShown() {
    SnackbarManager.getInstance().onShown(this.managerCallback);
    List<BaseCallback<B>> list = this.callbacks;
    if (list != null)
      for (int i = list.size() - 1; i >= 0; i--)
        ((BaseCallback<BaseTransientBottomBar>)this.callbacks.get(i)).onShown(this);  
  }
  
  public B removeCallback(BaseCallback<B> paramBaseCallback) {
    if (paramBaseCallback == null)
      return (B)this; 
    List<BaseCallback<B>> list = this.callbacks;
    if (list == null)
      return (B)this; 
    list.remove(paramBaseCallback);
    return (B)this;
  }
  
  public B setAnchorView(int paramInt) {
    View view = this.targetParent.findViewById(paramInt);
    if (view != null)
      return setAnchorView(view); 
    throw new IllegalArgumentException("Unable to find anchor view with id: " + paramInt);
  }
  
  public B setAnchorView(View paramView) {
    Anchor anchor1;
    Anchor anchor2 = this.anchor;
    if (anchor2 != null)
      anchor2.unanchor(); 
    if (paramView == null) {
      paramView = null;
    } else {
      anchor1 = Anchor.anchor(this, paramView);
    } 
    this.anchor = anchor1;
    return (B)this;
  }
  
  public void setAnchorViewLayoutListenerEnabled(boolean paramBoolean) {
    this.anchorViewLayoutListenerEnabled = paramBoolean;
  }
  
  public B setAnimationMode(int paramInt) {
    this.view.setAnimationMode(paramInt);
    return (B)this;
  }
  
  public B setBehavior(Behavior paramBehavior) {
    this.behavior = paramBehavior;
    return (B)this;
  }
  
  public B setDuration(int paramInt) {
    this.duration = paramInt;
    return (B)this;
  }
  
  public B setGestureInsetBottomIgnored(boolean paramBoolean) {
    this.gestureInsetBottomIgnored = paramBoolean;
    return (B)this;
  }
  
  boolean shouldAnimate() {
    AccessibilityManager accessibilityManager = this.accessibilityManager;
    boolean bool = true;
    if (accessibilityManager == null)
      return true; 
    List list = accessibilityManager.getEnabledAccessibilityServiceList(1);
    if (list == null || !list.isEmpty())
      bool = false; 
    return bool;
  }
  
  public void show() {
    SnackbarManager.getInstance().show(getDuration(), this.managerCallback);
  }
  
  final void showView() {
    if (this.view.getParent() == null) {
      ViewGroup.LayoutParams layoutParams = this.view.getLayoutParams();
      if (layoutParams instanceof CoordinatorLayout.LayoutParams)
        setUpBehavior((CoordinatorLayout.LayoutParams)layoutParams); 
      this.view.addToTargetParent(this.targetParent);
      recalculateAndUpdateMargins();
      this.view.setVisibility(4);
    } 
    if (this.view.isLaidOut()) {
      showViewImpl();
      return;
    } 
    this.pendingShowingView = true;
  }
  
  static class Anchor implements View.OnAttachStateChangeListener, ViewTreeObserver.OnGlobalLayoutListener {
    private final WeakReference<View> anchorView;
    
    private final WeakReference<BaseTransientBottomBar> transientBottomBar;
    
    private Anchor(BaseTransientBottomBar param1BaseTransientBottomBar, View param1View) {
      this.transientBottomBar = new WeakReference<>(param1BaseTransientBottomBar);
      this.anchorView = new WeakReference<>(param1View);
    }
    
    static Anchor anchor(BaseTransientBottomBar param1BaseTransientBottomBar, View param1View) {
      Anchor anchor = new Anchor(param1BaseTransientBottomBar, param1View);
      if (param1View.isAttachedToWindow())
        ViewUtils.addOnGlobalLayoutListener(param1View, anchor); 
      param1View.addOnAttachStateChangeListener(anchor);
      return anchor;
    }
    
    private boolean unanchorIfNoTransientBottomBar() {
      if (this.transientBottomBar.get() == null) {
        unanchor();
        return true;
      } 
      return false;
    }
    
    View getAnchorView() {
      return this.anchorView.get();
    }
    
    public void onGlobalLayout() {
      if (!unanchorIfNoTransientBottomBar() && (this.transientBottomBar.get()).anchorViewLayoutListenerEnabled)
        ((BaseTransientBottomBar)this.transientBottomBar.get()).recalculateAndUpdateMargins(); 
    }
    
    public void onViewAttachedToWindow(View param1View) {
      if (unanchorIfNoTransientBottomBar())
        return; 
      ViewUtils.addOnGlobalLayoutListener(param1View, this);
    }
    
    public void onViewDetachedFromWindow(View param1View) {
      if (unanchorIfNoTransientBottomBar())
        return; 
      ViewUtils.removeOnGlobalLayoutListener(param1View, this);
    }
    
    void unanchor() {
      if (this.anchorView.get() != null) {
        ((View)this.anchorView.get()).removeOnAttachStateChangeListener(this);
        ViewUtils.removeOnGlobalLayoutListener(this.anchorView.get(), this);
      } 
      this.anchorView.clear();
      this.transientBottomBar.clear();
    }
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface AnimationMode {}
  
  public static abstract class BaseCallback<B> {
    public static final int DISMISS_EVENT_ACTION = 1;
    
    public static final int DISMISS_EVENT_CONSECUTIVE = 4;
    
    public static final int DISMISS_EVENT_MANUAL = 3;
    
    public static final int DISMISS_EVENT_SWIPE = 0;
    
    public static final int DISMISS_EVENT_TIMEOUT = 2;
    
    public void onDismissed(B param1B, int param1Int) {}
    
    public void onShown(B param1B) {}
    
    @Retention(RetentionPolicy.SOURCE)
    public static @interface DismissEvent {}
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface DismissEvent {}
  
  public static class Behavior extends SwipeDismissBehavior<View> {
    private final BaseTransientBottomBar.BehaviorDelegate delegate = new BaseTransientBottomBar.BehaviorDelegate(this);
    
    private void setBaseTransientBottomBar(BaseTransientBottomBar<?> param1BaseTransientBottomBar) {
      this.delegate.setBaseTransientBottomBar(param1BaseTransientBottomBar);
    }
    
    public boolean canSwipeDismissView(View param1View) {
      return this.delegate.canSwipeDismissView(param1View);
    }
    
    public boolean onInterceptTouchEvent(CoordinatorLayout param1CoordinatorLayout, View param1View, MotionEvent param1MotionEvent) {
      this.delegate.onInterceptTouchEvent(param1CoordinatorLayout, param1View, param1MotionEvent);
      return super.onInterceptTouchEvent(param1CoordinatorLayout, param1View, param1MotionEvent);
    }
  }
  
  public static class BehaviorDelegate {
    private SnackbarManager.Callback managerCallback;
    
    public BehaviorDelegate(SwipeDismissBehavior<?> param1SwipeDismissBehavior) {
      param1SwipeDismissBehavior.setStartAlphaSwipeDistance(0.1F);
      param1SwipeDismissBehavior.setEndAlphaSwipeDistance(0.6F);
      param1SwipeDismissBehavior.setSwipeDirection(0);
    }
    
    public boolean canSwipeDismissView(View param1View) {
      return param1View instanceof BaseTransientBottomBar.SnackbarBaseLayout;
    }
    
    public void onInterceptTouchEvent(CoordinatorLayout param1CoordinatorLayout, View param1View, MotionEvent param1MotionEvent) {
      int i = param1MotionEvent.getActionMasked();
      if (i != 0) {
        if (i == 1 || i == 3)
          SnackbarManager.getInstance().restoreTimeoutIfPaused(this.managerCallback); 
      } else if (param1CoordinatorLayout.isPointInChildBounds(param1View, (int)param1MotionEvent.getX(), (int)param1MotionEvent.getY())) {
        SnackbarManager.getInstance().pauseTimeout(this.managerCallback);
      } 
    }
    
    public void setBaseTransientBottomBar(BaseTransientBottomBar<?> param1BaseTransientBottomBar) {
      this.managerCallback = param1BaseTransientBottomBar.managerCallback;
    }
  }
  
  @Deprecated
  public static interface ContentViewCallback extends ContentViewCallback {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface Duration {}
  
  protected static class SnackbarBaseLayout extends FrameLayout {
    private static final View.OnTouchListener consumeAllTouchListener = new View.OnTouchListener() {
        public boolean onTouch(View param2View, MotionEvent param2MotionEvent) {
          return true;
        }
      };
    
    private final float actionTextColorAlpha;
    
    private boolean addingToTargetParent;
    
    private int animationMode;
    
    private final float backgroundOverlayColorAlpha;
    
    private ColorStateList backgroundTint;
    
    private PorterDuff.Mode backgroundTintMode;
    
    private BaseTransientBottomBar<?> baseTransientBottomBar;
    
    private final int maxInlineActionWidth;
    
    private final int maxWidth;
    
    private Rect originalMargins;
    
    ShapeAppearanceModel shapeAppearanceModel;
    
    protected SnackbarBaseLayout(Context param1Context) {
      this(param1Context, (AttributeSet)null);
    }
    
    protected SnackbarBaseLayout(Context param1Context, AttributeSet param1AttributeSet) {
      super(MaterialThemeOverlay.wrap(param1Context, param1AttributeSet, 0, 0), param1AttributeSet);
      Context context = getContext();
      TypedArray typedArray = context.obtainStyledAttributes(param1AttributeSet, R.styleable.SnackbarLayout);
      if (typedArray.hasValue(R.styleable.SnackbarLayout_elevation))
        setElevation(typedArray.getDimensionPixelSize(R.styleable.SnackbarLayout_elevation, 0)); 
      this.animationMode = typedArray.getInt(R.styleable.SnackbarLayout_animationMode, 0);
      if (typedArray.hasValue(R.styleable.SnackbarLayout_shapeAppearance) || typedArray.hasValue(R.styleable.SnackbarLayout_shapeAppearanceOverlay))
        this.shapeAppearanceModel = ShapeAppearanceModel.builder(context, param1AttributeSet, 0, 0).build(); 
      this.backgroundOverlayColorAlpha = typedArray.getFloat(R.styleable.SnackbarLayout_backgroundOverlayColorAlpha, 1.0F);
      setBackgroundTintList(MaterialResources.getColorStateList(context, typedArray, R.styleable.SnackbarLayout_backgroundTint));
      setBackgroundTintMode(ViewUtils.parseTintMode(typedArray.getInt(R.styleable.SnackbarLayout_backgroundTintMode, -1), PorterDuff.Mode.SRC_IN));
      this.actionTextColorAlpha = typedArray.getFloat(R.styleable.SnackbarLayout_actionTextColorAlpha, 1.0F);
      this.maxWidth = typedArray.getDimensionPixelSize(R.styleable.SnackbarLayout_android_maxWidth, -1);
      this.maxInlineActionWidth = typedArray.getDimensionPixelSize(R.styleable.SnackbarLayout_maxActionInlineWidth, -1);
      typedArray.recycle();
      setOnTouchListener(consumeAllTouchListener);
      setFocusable(true);
      if (getBackground() == null)
        setBackground(createThemedBackground()); 
    }
    
    private Drawable createThemedBackground() {
      GradientDrawable gradientDrawable;
      Drawable drawable;
      int i = MaterialColors.layer((View)this, R.attr.colorSurface, R.attr.colorOnSurface, getBackgroundOverlayColorAlpha());
      ShapeAppearanceModel shapeAppearanceModel = this.shapeAppearanceModel;
      if (shapeAppearanceModel != null) {
        MaterialShapeDrawable materialShapeDrawable = BaseTransientBottomBar.createMaterialShapeDrawableBackground(i, shapeAppearanceModel);
      } else {
        gradientDrawable = BaseTransientBottomBar.createGradientDrawableBackground(i, getResources());
      } 
      if (this.backgroundTint != null) {
        drawable = DrawableCompat.wrap((Drawable)gradientDrawable);
        drawable.setTintList(this.backgroundTint);
        return drawable;
      } 
      return DrawableCompat.wrap(drawable);
    }
    
    private void setBaseTransientBottomBar(BaseTransientBottomBar<?> param1BaseTransientBottomBar) {
      this.baseTransientBottomBar = param1BaseTransientBottomBar;
    }
    
    private void updateOriginalMargins(ViewGroup.MarginLayoutParams param1MarginLayoutParams) {
      this.originalMargins = new Rect(param1MarginLayoutParams.leftMargin, param1MarginLayoutParams.topMargin, param1MarginLayoutParams.rightMargin, param1MarginLayoutParams.bottomMargin);
    }
    
    void addToTargetParent(ViewGroup param1ViewGroup) {
      this.addingToTargetParent = true;
      param1ViewGroup.addView((View)this);
      this.addingToTargetParent = false;
    }
    
    float getActionTextColorAlpha() {
      return this.actionTextColorAlpha;
    }
    
    int getAnimationMode() {
      return this.animationMode;
    }
    
    float getBackgroundOverlayColorAlpha() {
      return this.backgroundOverlayColorAlpha;
    }
    
    int getMaxInlineActionWidth() {
      return this.maxInlineActionWidth;
    }
    
    int getMaxWidth() {
      return this.maxWidth;
    }
    
    protected void onAttachedToWindow() {
      super.onAttachedToWindow();
      BaseTransientBottomBar<?> baseTransientBottomBar = this.baseTransientBottomBar;
      if (baseTransientBottomBar != null)
        baseTransientBottomBar.onAttachedToWindow(); 
      requestApplyInsets();
    }
    
    protected void onDetachedFromWindow() {
      super.onDetachedFromWindow();
      BaseTransientBottomBar<?> baseTransientBottomBar = this.baseTransientBottomBar;
      if (baseTransientBottomBar != null)
        baseTransientBottomBar.onDetachedFromWindow(); 
    }
    
    protected void onLayout(boolean param1Boolean, int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
      super.onLayout(param1Boolean, param1Int1, param1Int2, param1Int3, param1Int4);
      BaseTransientBottomBar<?> baseTransientBottomBar = this.baseTransientBottomBar;
      if (baseTransientBottomBar != null)
        baseTransientBottomBar.onLayoutChange(); 
    }
    
    protected void onMeasure(int param1Int1, int param1Int2) {
      super.onMeasure(param1Int1, param1Int2);
      if (this.maxWidth > 0) {
        int i = getMeasuredWidth();
        param1Int1 = this.maxWidth;
        if (i > param1Int1)
          super.onMeasure(View.MeasureSpec.makeMeasureSpec(param1Int1, 1073741824), param1Int2); 
      } 
    }
    
    void setAnimationMode(int param1Int) {
      this.animationMode = param1Int;
    }
    
    public void setBackground(Drawable param1Drawable) {
      setBackgroundDrawable(param1Drawable);
    }
    
    public void setBackgroundDrawable(Drawable param1Drawable) {
      Drawable drawable = param1Drawable;
      if (param1Drawable != null) {
        drawable = param1Drawable;
        if (this.backgroundTint != null) {
          drawable = DrawableCompat.wrap(param1Drawable.mutate());
          drawable.setTintList(this.backgroundTint);
          drawable.setTintMode(this.backgroundTintMode);
        } 
      } 
      super.setBackgroundDrawable(drawable);
    }
    
    public void setBackgroundTintList(ColorStateList param1ColorStateList) {
      this.backgroundTint = param1ColorStateList;
      if (getBackground() != null) {
        Drawable drawable = DrawableCompat.wrap(getBackground().mutate());
        drawable.setTintList(param1ColorStateList);
        drawable.setTintMode(this.backgroundTintMode);
        if (drawable != getBackground())
          super.setBackgroundDrawable(drawable); 
      } 
    }
    
    public void setBackgroundTintMode(PorterDuff.Mode param1Mode) {
      this.backgroundTintMode = param1Mode;
      if (getBackground() != null) {
        Drawable drawable = DrawableCompat.wrap(getBackground().mutate());
        drawable.setTintMode(param1Mode);
        if (drawable != getBackground())
          super.setBackgroundDrawable(drawable); 
      } 
    }
    
    public void setLayoutParams(ViewGroup.LayoutParams param1LayoutParams) {
      super.setLayoutParams(param1LayoutParams);
      if (!this.addingToTargetParent && param1LayoutParams instanceof ViewGroup.MarginLayoutParams) {
        updateOriginalMargins((ViewGroup.MarginLayoutParams)param1LayoutParams);
        BaseTransientBottomBar<?> baseTransientBottomBar = this.baseTransientBottomBar;
        if (baseTransientBottomBar != null)
          baseTransientBottomBar.updateMargins(); 
      } 
    }
    
    public void setOnClickListener(View.OnClickListener param1OnClickListener) {
      View.OnTouchListener onTouchListener;
      if (param1OnClickListener != null) {
        onTouchListener = null;
      } else {
        onTouchListener = consumeAllTouchListener;
      } 
      setOnTouchListener(onTouchListener);
      super.setOnClickListener(param1OnClickListener);
    }
  }
  
  class null implements View.OnTouchListener {
    public boolean onTouch(View param1View, MotionEvent param1MotionEvent) {
      return true;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\snackbar\BaseTransientBottomBar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */