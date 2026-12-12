package com.google.android.material.appbar;

import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.animation.AnimationUtils;
import android.view.animation.Interpolator;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.core.math.MathUtils;
import androidx.core.util.ObjectsCompat;
import androidx.core.view.AccessibilityDelegateCompat;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import androidx.customview.view.AbsSavedState;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.drawable.DrawableUtils;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.motion.MotionUtils;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.MaterialShapeUtils;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;

public class AppBarLayout extends LinearLayout implements CoordinatorLayout.AttachedBehavior {
  private static final int DEF_STYLE_RES = R.style.Widget_Design_AppBarLayout;
  
  private static final int INVALID_SCROLL_RANGE = -1;
  
  static final int PENDING_ACTION_ANIMATE_ENABLED = 4;
  
  static final int PENDING_ACTION_COLLAPSED = 2;
  
  static final int PENDING_ACTION_EXPANDED = 1;
  
  static final int PENDING_ACTION_FORCE = 8;
  
  static final int PENDING_ACTION_NONE = 0;
  
  private final float appBarElevation;
  
  private int backgroundOriginalColor;
  
  private Behavior behavior;
  
  private int currentOffset;
  
  private int downPreScrollRange = -1;
  
  private int downScrollRange = -1;
  
  private boolean haveChildWithInterpolator;
  
  private WindowInsetsCompat lastInsets;
  
  private boolean liftOnScroll;
  
  private ColorStateList liftOnScrollColor;
  
  private ValueAnimator liftOnScrollColorAnimator;
  
  private final long liftOnScrollColorDuration;
  
  private final TimeInterpolator liftOnScrollColorInterpolator;
  
  private ValueAnimator.AnimatorUpdateListener liftOnScrollColorUpdateListener;
  
  private final List<LiftOnScrollListener> liftOnScrollListeners = new ArrayList<>();
  
  private WeakReference<View> liftOnScrollTargetView;
  
  private int liftOnScrollTargetViewId;
  
  private final LinkedHashSet<LiftOnScrollProgressListener> liftProgressListeners = new LinkedHashSet<>();
  
  private boolean liftable;
  
  private boolean liftableOverride;
  
  private boolean lifted;
  
  private List<BaseOnOffsetChangedListener> listeners;
  
  private int pendingAction = 0;
  
  private Drawable statusBarForeground;
  
  private Integer statusBarForegroundOriginalColor;
  
  private int[] tmpStatesArray;
  
  private int totalScrollRange = -1;
  
  public AppBarLayout(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public AppBarLayout(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.appBarLayoutStyle);
  }
  
  public AppBarLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, i), paramAttributeSet, paramInt);
    paramContext = getContext();
    setOrientation(1);
    if (getOutlineProvider() == ViewOutlineProvider.BACKGROUND)
      ViewUtilsLollipop.setBoundsViewOutlineProvider((View)this); 
    ViewUtilsLollipop.setStateListAnimatorFromAttrs((View)this, paramAttributeSet, paramInt, i);
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(paramContext, paramAttributeSet, R.styleable.AppBarLayout, paramInt, i, new int[0]);
    this.liftOnScrollColor = MaterialResources.getColorStateList(paramContext, typedArray, R.styleable.AppBarLayout_liftOnScrollColor);
    this.liftOnScrollColorDuration = MotionUtils.resolveThemeDuration(paramContext, R.attr.motionDurationMedium2, getResources().getInteger(R.integer.app_bar_elevation_anim_duration));
    this.liftOnScrollColorInterpolator = MotionUtils.resolveThemeInterpolator(paramContext, R.attr.motionEasingStandardInterpolator, AnimationUtils.LINEAR_INTERPOLATOR);
    if (typedArray.hasValue(R.styleable.AppBarLayout_expanded))
      setExpanded(typedArray.getBoolean(R.styleable.AppBarLayout_expanded, false), false, false); 
    if (typedArray.hasValue(R.styleable.AppBarLayout_elevation))
      ViewUtilsLollipop.setDefaultAppBarLayoutStateListAnimator((View)this, typedArray.getDimensionPixelSize(R.styleable.AppBarLayout_elevation, 0)); 
    setBackground(typedArray.getDrawable(R.styleable.AppBarLayout_android_background));
    if (typedArray.hasValue(R.styleable.AppBarLayout_android_keyboardNavigationCluster))
      setKeyboardNavigationCluster(typedArray.getBoolean(R.styleable.AppBarLayout_android_keyboardNavigationCluster, false)); 
    if (typedArray.hasValue(R.styleable.AppBarLayout_android_touchscreenBlocksFocus))
      setTouchscreenBlocksFocus(typedArray.getBoolean(R.styleable.AppBarLayout_android_touchscreenBlocksFocus, false)); 
    this.appBarElevation = getResources().getDimension(R.dimen.design_appbar_elevation);
    this.liftOnScroll = typedArray.getBoolean(R.styleable.AppBarLayout_liftOnScroll, false);
    this.liftOnScrollTargetViewId = typedArray.getResourceId(R.styleable.AppBarLayout_liftOnScrollTargetViewId, -1);
    setStatusBarForeground(typedArray.getDrawable(R.styleable.AppBarLayout_statusBarForeground));
    typedArray.recycle();
    ViewCompat.setOnApplyWindowInsetsListener((View)this, new OnApplyWindowInsetsListener() {
          final AppBarLayout this$0;
          
          public WindowInsetsCompat onApplyWindowInsets(View param1View, WindowInsetsCompat param1WindowInsetsCompat) {
            return AppBarLayout.this.onWindowInsetChanged(param1WindowInsetsCompat);
          }
        });
  }
  
  private void clearLiftOnScrollTargetView() {
    WeakReference<View> weakReference = this.liftOnScrollTargetView;
    if (weakReference != null)
      weakReference.clear(); 
    this.liftOnScrollTargetView = null;
  }
  
  private Integer extractStatusBarForegroundColor() {
    Drawable drawable = this.statusBarForeground;
    if (drawable instanceof MaterialShapeDrawable)
      return Integer.valueOf(((MaterialShapeDrawable)drawable).getResolvedTintColor()); 
    ColorStateList colorStateList = DrawableUtils.getColorStateListOrNull(drawable);
    return (colorStateList != null) ? Integer.valueOf(colorStateList.getDefaultColor()) : null;
  }
  
  private View findLiftOnScrollTargetView(View paramView) {
    WeakReference<View> weakReference = this.liftOnScrollTargetView;
    View view = null;
    if (weakReference == null) {
      int i = this.liftOnScrollTargetViewId;
      if (i != -1) {
        if (paramView != null) {
          paramView = paramView.findViewById(i);
        } else {
          paramView = null;
        } 
        View view1 = paramView;
        if (paramView == null) {
          view1 = paramView;
          if (getParent() instanceof ViewGroup)
            view1 = ((ViewGroup)getParent()).findViewById(this.liftOnScrollTargetViewId); 
        } 
        if (view1 != null)
          this.liftOnScrollTargetView = new WeakReference<>(view1); 
      } 
    } 
    weakReference = this.liftOnScrollTargetView;
    paramView = view;
    if (weakReference != null)
      paramView = weakReference.get(); 
    return paramView;
  }
  
  private boolean hasCollapsibleChild() {
    int i = getChildCount();
    for (byte b = 0; b < i; b++) {
      if (((LayoutParams)getChildAt(b).getLayoutParams()).isCollapsible())
        return true; 
    } 
    return false;
  }
  
  private void initializeLiftOnScrollWithColor(MaterialShapeDrawable paramMaterialShapeDrawable, ColorStateList paramColorStateList) {
    this.liftOnScrollColorUpdateListener = new AppBarLayout$$ExternalSyntheticLambda0(this, paramColorStateList, paramMaterialShapeDrawable, MaterialColors.getColorOrNull(getContext(), R.attr.colorSurface));
  }
  
  private void initializeLiftOnScrollWithElevation(Context paramContext, MaterialShapeDrawable paramMaterialShapeDrawable) {
    paramMaterialShapeDrawable.initializeElevationOverlay(paramContext);
    this.liftOnScrollColorUpdateListener = new AppBarLayout$$ExternalSyntheticLambda1(this, paramMaterialShapeDrawable);
  }
  
  private void invalidateScrollRanges() {
    BaseBehavior.SavedState savedState;
    Behavior behavior = this.behavior;
    if (behavior == null || this.totalScrollRange == -1 || this.pendingAction != 0) {
      behavior = null;
    } else {
      savedState = behavior.saveScrollState((Parcelable)AbsSavedState.EMPTY_STATE, this);
    } 
    this.totalScrollRange = -1;
    this.downPreScrollRange = -1;
    this.downScrollRange = -1;
    if (savedState != null)
      this.behavior.restoreScrollState(savedState, false); 
  }
  
  private boolean isLiftOnScrollCompatibleBackground() {
    return getBackground() instanceof MaterialShapeDrawable;
  }
  
  private MaterialShapeDrawable maybeConvertToMaterialShapeDrawable(Drawable paramDrawable) {
    if (paramDrawable instanceof MaterialShapeDrawable)
      return (MaterialShapeDrawable)paramDrawable; 
    ColorStateList colorStateList = DrawableUtils.getColorStateListOrNull(paramDrawable);
    if (colorStateList == null)
      return null; 
    MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable();
    materialShapeDrawable.setFillColor(colorStateList);
    return materialShapeDrawable;
  }
  
  private Drawable maybeCreateLiftOnScrollBackground(Context paramContext, Drawable paramDrawable) {
    MaterialShapeDrawable materialShapeDrawable = maybeConvertToMaterialShapeDrawable(paramDrawable);
    if (materialShapeDrawable == null || materialShapeDrawable.getFillColor() == null)
      return paramDrawable; 
    this.backgroundOriginalColor = materialShapeDrawable.getFillColor().getDefaultColor();
    ColorStateList colorStateList = this.liftOnScrollColor;
    if (colorStateList != null) {
      initializeLiftOnScrollWithColor(materialShapeDrawable, colorStateList);
    } else {
      initializeLiftOnScrollWithElevation(paramContext, materialShapeDrawable);
    } 
    return (Drawable)materialShapeDrawable;
  }
  
  private void setExpanded(boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3) {
    byte b1;
    byte b2;
    if (paramBoolean1) {
      b1 = 1;
    } else {
      b1 = 2;
    } 
    byte b3 = 0;
    if (paramBoolean2) {
      b2 = 4;
    } else {
      b2 = 0;
    } 
    if (paramBoolean3)
      b3 = 8; 
    this.pendingAction = b1 | b2 | b3;
    requestLayout();
  }
  
  private boolean setLiftableState(boolean paramBoolean) {
    if (this.liftable != paramBoolean) {
      this.liftable = paramBoolean;
      refreshDrawableState();
      return true;
    } 
    return false;
  }
  
  private boolean shouldDrawStatusBarForeground() {
    boolean bool;
    if (this.statusBarForeground != null && getTopInset() > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean shouldOffsetFirstChild() {
    int i = getChildCount();
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (i > 0) {
      View view = getChildAt(0);
      bool1 = bool2;
      if (view.getVisibility() != 8) {
        bool1 = bool2;
        if (!view.getFitsSystemWindows())
          bool1 = true; 
      } 
    } 
    return bool1;
  }
  
  private void startLiftOnScrollColorAnimation(float paramFloat1, float paramFloat2) {
    ValueAnimator valueAnimator = this.liftOnScrollColorAnimator;
    if (valueAnimator != null)
      valueAnimator.cancel(); 
    valueAnimator = ValueAnimator.ofFloat(new float[] { paramFloat1, paramFloat2 });
    this.liftOnScrollColorAnimator = valueAnimator;
    valueAnimator.setDuration(this.liftOnScrollColorDuration);
    this.liftOnScrollColorAnimator.setInterpolator(this.liftOnScrollColorInterpolator);
    ValueAnimator.AnimatorUpdateListener animatorUpdateListener = this.liftOnScrollColorUpdateListener;
    if (animatorUpdateListener != null)
      this.liftOnScrollColorAnimator.addUpdateListener(animatorUpdateListener); 
    this.liftOnScrollColorAnimator.start();
  }
  
  private void updateWillNotDraw() {
    setWillNotDraw(shouldDrawStatusBarForeground() ^ true);
  }
  
  @Deprecated
  public void addLiftOnScrollListener(LiftOnScrollListener paramLiftOnScrollListener) {
    this.liftOnScrollListeners.add(paramLiftOnScrollListener);
  }
  
  public void addLiftOnScrollProgressListener(LiftOnScrollProgressListener paramLiftOnScrollProgressListener) {
    this.liftProgressListeners.add(paramLiftOnScrollProgressListener);
  }
  
  public void addOnOffsetChangedListener(BaseOnOffsetChangedListener paramBaseOnOffsetChangedListener) {
    if (this.listeners == null)
      this.listeners = new ArrayList<>(); 
    if (paramBaseOnOffsetChangedListener != null && !this.listeners.contains(paramBaseOnOffsetChangedListener))
      this.listeners.add(paramBaseOnOffsetChangedListener); 
  }
  
  public void addOnOffsetChangedListener(OnOffsetChangedListener paramOnOffsetChangedListener) {
    addOnOffsetChangedListener(paramOnOffsetChangedListener);
  }
  
  protected boolean checkLayoutParams(ViewGroup.LayoutParams paramLayoutParams) {
    return paramLayoutParams instanceof LayoutParams;
  }
  
  @Deprecated
  public void clearLiftOnScrollListener() {
    this.liftOnScrollListeners.clear();
  }
  
  public void clearLiftOnScrollProgressListener() {
    this.liftProgressListeners.clear();
  }
  
  public void draw(Canvas paramCanvas) {
    super.draw(paramCanvas);
    if (shouldDrawStatusBarForeground()) {
      int i = paramCanvas.save();
      paramCanvas.translate(0.0F, -this.currentOffset);
      this.statusBarForeground.draw(paramCanvas);
      paramCanvas.restoreToCount(i);
    } 
  }
  
  protected void drawableStateChanged() {
    super.drawableStateChanged();
    int[] arrayOfInt = getDrawableState();
    Drawable drawable = this.statusBarForeground;
    if (drawable != null && drawable.isStateful() && drawable.setState(arrayOfInt))
      invalidateDrawable(drawable); 
  }
  
  protected LayoutParams generateDefaultLayoutParams() {
    return new LayoutParams(-1, -2);
  }
  
  public LayoutParams generateLayoutParams(AttributeSet paramAttributeSet) {
    return new LayoutParams(getContext(), paramAttributeSet);
  }
  
  protected LayoutParams generateLayoutParams(ViewGroup.LayoutParams paramLayoutParams) {
    return (paramLayoutParams instanceof LinearLayout.LayoutParams) ? new LayoutParams((LinearLayout.LayoutParams)paramLayoutParams) : ((paramLayoutParams instanceof ViewGroup.MarginLayoutParams) ? new LayoutParams((ViewGroup.MarginLayoutParams)paramLayoutParams) : new LayoutParams(paramLayoutParams));
  }
  
  public CoordinatorLayout.Behavior<AppBarLayout> getBehavior() {
    Behavior behavior = new Behavior();
    this.behavior = behavior;
    return behavior;
  }
  
  int getDownNestedPreScrollRange() {
    int i = this.downPreScrollRange;
    if (i != -1)
      return i; 
    int k = getChildCount() - 1;
    int j;
    for (j = 0;; j = i) {
      if (k >= 0) {
        View view = getChildAt(k);
        if (view.getVisibility() == 8) {
          i = j;
        } else {
          LayoutParams layoutParams = (LayoutParams)view.getLayoutParams();
          int n = view.getMeasuredHeight();
          i = layoutParams.scrollFlags;
          if ((i & 0x5) == 5) {
            int i1 = layoutParams.topMargin + layoutParams.bottomMargin;
            if ((i & 0x8) != 0) {
              i = view.getMinimumHeight();
            } else if ((i & 0x2) != 0) {
              i = n - view.getMinimumHeight();
            } else {
              i = i1 + n;
              i1 = i;
            } 
            i = i1 + i;
          } else {
            i = j;
            if (j)
              break; 
            k--;
            j = i;
          } 
          int m = i;
        } 
      } else {
        break;
      } 
      k--;
    } 
    i = Math.max(0, j);
    this.downPreScrollRange = i;
    return i;
  }
  
  int getDownNestedScrollRange() {
    int j;
    int i = this.downScrollRange;
    if (i != -1)
      return i; 
    int k = getChildCount();
    byte b = 0;
    i = 0;
    while (true) {
      j = i;
      if (b < k) {
        View view = getChildAt(b);
        if (view.getVisibility() != 8) {
          LayoutParams layoutParams = (LayoutParams)view.getLayoutParams();
          int i2 = view.getMeasuredHeight();
          int n = layoutParams.topMargin;
          int i1 = layoutParams.bottomMargin;
          int m = layoutParams.scrollFlags;
          j = i;
          if ((m & 0x1) != 0) {
            j = i + i2 + n + i1;
            i = j;
            if ((m & 0x2) != 0) {
              j -= view.getMinimumHeight();
              break;
            } 
          } else {
            break;
          } 
        } 
        b++;
        continue;
      } 
      break;
    } 
    i = Math.max(0, j);
    this.downScrollRange = i;
    return i;
  }
  
  public int getLiftOnScrollTargetViewId() {
    return this.liftOnScrollTargetViewId;
  }
  
  public MaterialShapeDrawable getMaterialShapeBackground() {
    Drawable drawable = getBackground();
    if (drawable instanceof MaterialShapeDrawable) {
      MaterialShapeDrawable materialShapeDrawable = (MaterialShapeDrawable)drawable;
    } else {
      drawable = null;
    } 
    return (MaterialShapeDrawable)drawable;
  }
  
  public final int getMinimumHeightForVisibleOverlappingContent() {
    int k = getTopInset();
    int j = getMinimumHeight();
    if (j != 0) {
      int m = j * 2 + k;
      if (m >= getHeight())
        m = j + k; 
      return m;
    } 
    int i = getChildCount();
    if (i >= 1) {
      i = getChildAt(i - 1).getMinimumHeight();
    } else {
      i = 0;
    } 
    if (i != 0) {
      j = i * 2 + k;
      if (j < getHeight()) {
        i = j;
      } else {
        i += k;
      } 
      return i;
    } 
    return getHeight() / 3;
  }
  
  int getPendingAction() {
    return this.pendingAction;
  }
  
  public Drawable getStatusBarForeground() {
    return this.statusBarForeground;
  }
  
  @Deprecated
  public float getTargetElevation() {
    return 0.0F;
  }
  
  final int getTopInset() {
    boolean bool;
    WindowInsetsCompat windowInsetsCompat = this.lastInsets;
    if (windowInsetsCompat != null) {
      bool = windowInsetsCompat.getSystemWindowInsetTop();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public final int getTotalScrollRange() {
    int j;
    int i = this.totalScrollRange;
    if (i != -1)
      return i; 
    int k = getChildCount();
    byte b = 0;
    i = 0;
    while (true) {
      j = i;
      if (b < k) {
        View view = getChildAt(b);
        if (view.getVisibility() == 8) {
          j = i;
        } else {
          LayoutParams layoutParams = (LayoutParams)view.getLayoutParams();
          int n = view.getMeasuredHeight();
          int m = layoutParams.scrollFlags;
          j = i;
          if ((m & 0x1) != 0) {
            j = i + n + layoutParams.topMargin + layoutParams.bottomMargin;
            i = j;
            if (b == 0) {
              i = j;
              if (view.getFitsSystemWindows())
                i = j - getTopInset(); 
            } 
            j = i;
            if ((m & 0x2) != 0) {
              j = i - view.getMinimumHeight();
              break;
            } 
          } else {
            break;
          } 
        } 
        b++;
        i = j;
        continue;
      } 
      break;
    } 
    i = Math.max(0, j);
    this.totalScrollRange = i;
    return i;
  }
  
  int getUpNestedPreScrollRange() {
    return getTotalScrollRange();
  }
  
  boolean hasChildWithInterpolator() {
    return this.haveChildWithInterpolator;
  }
  
  boolean hasScrollableChildren() {
    boolean bool;
    if (getTotalScrollRange() != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isLiftOnScroll() {
    return this.liftOnScroll;
  }
  
  public boolean isLifted() {
    return this.lifted;
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    MaterialShapeUtils.setParentAbsoluteElevation((View)this);
  }
  
  protected int[] onCreateDrawableState(int paramInt) {
    if (this.tmpStatesArray == null)
      this.tmpStatesArray = new int[4]; 
    int[] arrayOfInt2 = this.tmpStatesArray;
    int[] arrayOfInt1 = super.onCreateDrawableState(paramInt + arrayOfInt2.length);
    if (this.liftable) {
      paramInt = R.attr.state_liftable;
    } else {
      paramInt = -R.attr.state_liftable;
    } 
    arrayOfInt2[0] = paramInt;
    if (this.liftable && this.lifted) {
      paramInt = R.attr.state_lifted;
    } else {
      paramInt = -R.attr.state_lifted;
    } 
    arrayOfInt2[1] = paramInt;
    if (this.liftable) {
      paramInt = R.attr.state_collapsible;
    } else {
      paramInt = -R.attr.state_collapsible;
    } 
    arrayOfInt2[2] = paramInt;
    if (this.liftable && this.lifted) {
      paramInt = R.attr.state_collapsed;
    } else {
      paramInt = -R.attr.state_collapsed;
    } 
    arrayOfInt2[3] = paramInt;
    return mergeDrawableStates(arrayOfInt1, arrayOfInt2);
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
    clearLiftOnScrollTargetView();
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    paramBoolean = getFitsSystemWindows();
    boolean bool = true;
    if (paramBoolean && shouldOffsetFirstChild()) {
      paramInt2 = getTopInset();
      for (paramInt1 = getChildCount() - 1; paramInt1 >= 0; paramInt1--)
        ViewCompat.offsetTopAndBottom(getChildAt(paramInt1), paramInt2); 
    } 
    invalidateScrollRanges();
    this.haveChildWithInterpolator = false;
    paramInt2 = getChildCount();
    for (paramInt1 = 0; paramInt1 < paramInt2; paramInt1++) {
      if (((LayoutParams)getChildAt(paramInt1).getLayoutParams()).getScrollInterpolator() != null) {
        this.haveChildWithInterpolator = true;
        break;
      } 
    } 
    Drawable drawable = this.statusBarForeground;
    if (drawable != null)
      drawable.setBounds(0, 0, getWidth(), getTopInset()); 
    if (!this.liftableOverride) {
      paramBoolean = bool;
      if (!this.liftOnScroll)
        if (hasCollapsibleChild()) {
          paramBoolean = bool;
        } else {
          paramBoolean = false;
        }  
      setLiftableState(paramBoolean);
    } 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, paramInt2);
    int i = View.MeasureSpec.getMode(paramInt2);
    if (i != 1073741824 && getFitsSystemWindows() && shouldOffsetFirstChild()) {
      paramInt1 = getMeasuredHeight();
      if (i != Integer.MIN_VALUE) {
        if (i == 0)
          paramInt1 += getTopInset(); 
      } else {
        paramInt1 = MathUtils.clamp(getMeasuredHeight() + getTopInset(), 0, View.MeasureSpec.getSize(paramInt2));
      } 
      setMeasuredDimension(getMeasuredWidth(), paramInt1);
    } 
    invalidateScrollRanges();
  }
  
  void onOffsetChanged(int paramInt) {
    this.currentOffset = paramInt;
    if (!willNotDraw())
      postInvalidateOnAnimation(); 
    List<BaseOnOffsetChangedListener> list = this.listeners;
    if (list != null) {
      int i = list.size();
      for (byte b = 0; b < i; b++) {
        BaseOnOffsetChangedListener<AppBarLayout> baseOnOffsetChangedListener = this.listeners.get(b);
        if (baseOnOffsetChangedListener != null)
          baseOnOffsetChangedListener.onOffsetChanged(this, paramInt); 
      } 
    } 
  }
  
  WindowInsetsCompat onWindowInsetChanged(WindowInsetsCompat paramWindowInsetsCompat) {
    WindowInsetsCompat windowInsetsCompat;
    if (getFitsSystemWindows()) {
      windowInsetsCompat = paramWindowInsetsCompat;
    } else {
      windowInsetsCompat = null;
    } 
    if (!ObjectsCompat.equals(this.lastInsets, windowInsetsCompat)) {
      this.lastInsets = windowInsetsCompat;
      updateWillNotDraw();
      requestLayout();
    } 
    return paramWindowInsetsCompat;
  }
  
  @Deprecated
  public boolean removeLiftOnScrollListener(LiftOnScrollListener paramLiftOnScrollListener) {
    return this.liftOnScrollListeners.remove(paramLiftOnScrollListener);
  }
  
  public boolean removeLiftOnScrollProgressListener(LiftOnScrollProgressListener paramLiftOnScrollProgressListener) {
    return this.liftProgressListeners.remove(paramLiftOnScrollProgressListener);
  }
  
  public void removeOnOffsetChangedListener(BaseOnOffsetChangedListener paramBaseOnOffsetChangedListener) {
    List<BaseOnOffsetChangedListener> list = this.listeners;
    if (list != null && paramBaseOnOffsetChangedListener != null)
      list.remove(paramBaseOnOffsetChangedListener); 
  }
  
  public void removeOnOffsetChangedListener(OnOffsetChangedListener paramOnOffsetChangedListener) {
    removeOnOffsetChangedListener(paramOnOffsetChangedListener);
  }
  
  void resetPendingAction() {
    this.pendingAction = 0;
  }
  
  public void setBackground(Drawable paramDrawable) {
    super.setBackground(maybeCreateLiftOnScrollBackground(getContext(), paramDrawable));
  }
  
  public void setElevation(float paramFloat) {
    super.setElevation(paramFloat);
    MaterialShapeUtils.setElevation((View)this, paramFloat);
  }
  
  public void setExpanded(boolean paramBoolean) {
    setExpanded(paramBoolean, isLaidOut());
  }
  
  public void setExpanded(boolean paramBoolean1, boolean paramBoolean2) {
    setExpanded(paramBoolean1, paramBoolean2, true);
  }
  
  public void setLiftOnScroll(boolean paramBoolean) {
    this.liftOnScroll = paramBoolean;
  }
  
  public void setLiftOnScrollColor(ColorStateList paramColorStateList) {
    if (this.liftOnScrollColor != paramColorStateList) {
      this.liftOnScrollColor = paramColorStateList;
      setBackground(getBackground());
    } 
  }
  
  public void setLiftOnScrollTargetView(View paramView) {
    this.liftOnScrollTargetViewId = -1;
    if (paramView == null) {
      clearLiftOnScrollTargetView();
    } else {
      this.liftOnScrollTargetView = new WeakReference<>(paramView);
    } 
  }
  
  public void setLiftOnScrollTargetViewId(int paramInt) {
    this.liftOnScrollTargetViewId = paramInt;
    clearLiftOnScrollTargetView();
  }
  
  public boolean setLiftable(boolean paramBoolean) {
    this.liftableOverride = true;
    return setLiftableState(paramBoolean);
  }
  
  public void setLiftableOverrideEnabled(boolean paramBoolean) {
    this.liftableOverride = paramBoolean;
  }
  
  public boolean setLifted(boolean paramBoolean) {
    return setLiftedState(paramBoolean, true);
  }
  
  boolean setLiftedState(boolean paramBoolean) {
    return setLiftedState(paramBoolean, this.liftableOverride ^ true);
  }
  
  boolean setLiftedState(boolean paramBoolean1, boolean paramBoolean2) {
    if (paramBoolean2 && this.lifted != paramBoolean1) {
      this.lifted = paramBoolean1;
      refreshDrawableState();
      if (isLiftOnScrollCompatibleBackground()) {
        ColorStateList colorStateList = this.liftOnScrollColor;
        float f2 = 0.0F;
        float f1 = 0.0F;
        if (colorStateList != null) {
          float f;
          if (paramBoolean1) {
            f = 0.0F;
          } else {
            f = 1.0F;
          } 
          if (paramBoolean1)
            f1 = 1.0F; 
          startLiftOnScrollColorAnimation(f, f1);
        } else if (this.liftOnScroll) {
          float f;
          if (paramBoolean1) {
            f = 0.0F;
          } else {
            f = this.appBarElevation;
          } 
          f1 = f2;
          if (paramBoolean1)
            f1 = this.appBarElevation; 
          startLiftOnScrollColorAnimation(f, f1);
        } 
      } 
      return true;
    } 
    return false;
  }
  
  public void setOrientation(int paramInt) {
    if (paramInt == 1) {
      super.setOrientation(paramInt);
      return;
    } 
    throw new IllegalArgumentException("AppBarLayout is always vertical and does not support horizontal orientation");
  }
  
  void setPendingAction(int paramInt) {
    this.pendingAction = paramInt;
  }
  
  public void setStatusBarForeground(Drawable paramDrawable) {
    Drawable drawable = this.statusBarForeground;
    if (drawable != paramDrawable) {
      Drawable drawable1 = null;
      if (drawable != null)
        drawable.setCallback(null); 
      if (paramDrawable != null)
        drawable1 = paramDrawable.mutate(); 
      this.statusBarForeground = drawable1;
      this.statusBarForegroundOriginalColor = extractStatusBarForegroundColor();
      paramDrawable = this.statusBarForeground;
      if (paramDrawable != null) {
        boolean bool;
        if (paramDrawable.isStateful())
          this.statusBarForeground.setState(getDrawableState()); 
        DrawableCompat.setLayoutDirection(this.statusBarForeground, getLayoutDirection());
        paramDrawable = this.statusBarForeground;
        if (getVisibility() == 0) {
          bool = true;
        } else {
          bool = false;
        } 
        paramDrawable.setVisible(bool, false);
        this.statusBarForeground.setCallback((Drawable.Callback)this);
      } 
      updateWillNotDraw();
      postInvalidateOnAnimation();
    } 
  }
  
  public void setStatusBarForegroundColor(int paramInt) {
    setStatusBarForeground((Drawable)new ColorDrawable(paramInt));
  }
  
  public void setStatusBarForegroundResource(int paramInt) {
    setStatusBarForeground(AppCompatResources.getDrawable(getContext(), paramInt));
  }
  
  @Deprecated
  public void setTargetElevation(float paramFloat) {
    ViewUtilsLollipop.setDefaultAppBarLayoutStateListAnimator((View)this, paramFloat);
  }
  
  public void setVisibility(int paramInt) {
    boolean bool;
    super.setVisibility(paramInt);
    if (paramInt == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    Drawable drawable = this.statusBarForeground;
    if (drawable != null)
      drawable.setVisible(bool, false); 
  }
  
  boolean shouldLift(View paramView) {
    boolean bool;
    View view = findLiftOnScrollTargetView(paramView);
    if (view != null)
      paramView = view; 
    if (paramView != null && (paramView.canScrollVertically(-1) || paramView.getScrollY() > 0)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  protected boolean verifyDrawable(Drawable paramDrawable) {
    return (super.verifyDrawable(paramDrawable) || paramDrawable == this.statusBarForeground);
  }
  
  protected static class BaseBehavior<T extends AppBarLayout> extends HeaderBehavior<T> {
    private static final int MAX_OFFSET_ANIMATION_DURATION = 600;
    
    private WeakReference<View> lastNestedScrollingChildRef;
    
    private int lastStartedType;
    
    private ValueAnimator offsetAnimator;
    
    private int offsetDelta;
    
    private BaseDragCallback onDragCallback;
    
    private SavedState savedState;
    
    public BaseBehavior() {}
    
    public BaseBehavior(Context param1Context, AttributeSet param1AttributeSet) {
      super(param1Context, param1AttributeSet);
    }
    
    private void addAccessibilityDelegateIfNeeded(final CoordinatorLayout coordinatorLayout, final T appBarLayout) {
      if (!ViewCompat.hasAccessibilityDelegate((View)coordinatorLayout))
        ViewCompat.setAccessibilityDelegate((View)coordinatorLayout, new AccessibilityDelegateCompat() {
              final AppBarLayout.BaseBehavior this$0;
              
              final AppBarLayout val$appBarLayout;
              
              final CoordinatorLayout val$coordinatorLayout;
              
              public void onInitializeAccessibilityNodeInfo(View param2View, AccessibilityNodeInfoCompat param2AccessibilityNodeInfoCompat) {
                super.onInitializeAccessibilityNodeInfo(param2View, param2AccessibilityNodeInfoCompat);
                param2AccessibilityNodeInfoCompat.setClassName(ScrollView.class.getName());
                if (appBarLayout.getTotalScrollRange() == 0)
                  return; 
                param2View = AppBarLayout.BaseBehavior.this.getChildWithScrollingBehavior(coordinatorLayout);
                if (param2View == null)
                  return; 
                if (!AppBarLayout.BaseBehavior.this.childrenHaveScrollFlags(appBarLayout))
                  return; 
                if (AppBarLayout.BaseBehavior.this.getTopBottomOffsetForScrollingSibling() != -appBarLayout.getTotalScrollRange()) {
                  param2AccessibilityNodeInfoCompat.addAction(AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_SCROLL_FORWARD);
                  param2AccessibilityNodeInfoCompat.setScrollable(true);
                } 
                if (AppBarLayout.BaseBehavior.this.getTopBottomOffsetForScrollingSibling() != 0)
                  if (param2View.canScrollVertically(-1)) {
                    if (-appBarLayout.getDownNestedPreScrollRange() != 0) {
                      param2AccessibilityNodeInfoCompat.addAction(AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_SCROLL_BACKWARD);
                      param2AccessibilityNodeInfoCompat.setScrollable(true);
                    } 
                  } else {
                    param2AccessibilityNodeInfoCompat.addAction(AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_SCROLL_BACKWARD);
                    param2AccessibilityNodeInfoCompat.setScrollable(true);
                  }  
              }
              
              public boolean performAccessibilityAction(View param2View, int param2Int, Bundle param2Bundle) {
                if (param2Int == 4096) {
                  appBarLayout.setExpanded(false);
                  return true;
                } 
                if (param2Int == 8192) {
                  if (AppBarLayout.BaseBehavior.this.getTopBottomOffsetForScrollingSibling() != 0) {
                    param2View = AppBarLayout.BaseBehavior.this.getChildWithScrollingBehavior(coordinatorLayout);
                    if (param2View.canScrollVertically(-1)) {
                      param2Int = -appBarLayout.getDownNestedPreScrollRange();
                      if (param2Int != 0) {
                        AppBarLayout.BaseBehavior.this.onNestedPreScroll(coordinatorLayout, appBarLayout, param2View, 0, param2Int, new int[] { 0, 0 }, 1);
                        return true;
                      } 
                    } else {
                      appBarLayout.setExpanded(true);
                      return true;
                    } 
                  } 
                  return false;
                } 
                return super.performAccessibilityAction(param2View, param2Int, param2Bundle);
              }
            }); 
    }
    
    private void animateOffsetTo(CoordinatorLayout param1CoordinatorLayout, T param1T, int param1Int, float param1Float) {
      int i = Math.abs(getTopBottomOffsetForScrollingSibling() - param1Int);
      param1Float = Math.abs(param1Float);
      if (param1Float > 0.0F) {
        i = Math.round(i / param1Float * 1000.0F) * 3;
      } else {
        i = (int)((i / param1T.getHeight() + 1.0F) * 150.0F);
      } 
      animateOffsetWithDuration(param1CoordinatorLayout, param1T, param1Int, i);
    }
    
    private void animateOffsetWithDuration(CoordinatorLayout param1CoordinatorLayout, final T child, int param1Int1, int param1Int2) {
      final ValueAnimator coordinatorLayout;
      int i = getTopBottomOffsetForScrollingSibling();
      if (i == param1Int1) {
        valueAnimator1 = this.offsetAnimator;
        if (valueAnimator1 != null && valueAnimator1.isRunning())
          this.offsetAnimator.cancel(); 
        return;
      } 
      ValueAnimator valueAnimator2 = this.offsetAnimator;
      if (valueAnimator2 == null) {
        valueAnimator2 = new ValueAnimator();
        this.offsetAnimator = valueAnimator2;
        valueAnimator2.setInterpolator(AnimationUtils.DECELERATE_INTERPOLATOR);
        this.offsetAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
              final AppBarLayout.BaseBehavior this$0;
              
              final AppBarLayout val$child;
              
              final CoordinatorLayout val$coordinatorLayout;
              
              public void onAnimationUpdate(ValueAnimator param2ValueAnimator) {
                AppBarLayout.BaseBehavior.this.setHeaderTopBottomOffset(coordinatorLayout, child, ((Integer)param2ValueAnimator.getAnimatedValue()).intValue());
              }
            });
      } else {
        valueAnimator2.cancel();
      } 
      this.offsetAnimator.setDuration(Math.min(param1Int2, 600));
      this.offsetAnimator.setIntValues(new int[] { i, param1Int1 });
      this.offsetAnimator.start();
    }
    
    private int calculateSnapOffset(int param1Int1, int param1Int2, int param1Int3) {
      if (param1Int1 >= (param1Int2 + param1Int3) / 2)
        param1Int2 = param1Int3; 
      return param1Int2;
    }
    
    private boolean canScrollChildren(CoordinatorLayout param1CoordinatorLayout, T param1T, View param1View) {
      boolean bool;
      if (param1T.hasScrollableChildren() && param1CoordinatorLayout.getHeight() - param1View.getHeight() <= param1T.getHeight()) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    private static boolean checkFlag(int param1Int1, int param1Int2) {
      boolean bool;
      if ((param1Int1 & param1Int2) == param1Int2) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    private boolean childrenHaveScrollFlags(AppBarLayout param1AppBarLayout) {
      int i = param1AppBarLayout.getChildCount();
      for (byte b = 0; b < i; b++) {
        if (((AppBarLayout.LayoutParams)param1AppBarLayout.getChildAt(b).getLayoutParams()).scrollFlags != 0)
          return true; 
      } 
      return false;
    }
    
    private View findFirstScrollingChild(CoordinatorLayout param1CoordinatorLayout) {
      int i = param1CoordinatorLayout.getChildCount();
      for (byte b = 0; b < i; b++) {
        View view = param1CoordinatorLayout.getChildAt(b);
        if (view instanceof androidx.core.view.NestedScrollingChild || view instanceof android.widget.AbsListView || view instanceof ScrollView)
          return view; 
      } 
      return null;
    }
    
    private static View getAppBarChildOnOffset(AppBarLayout param1AppBarLayout, int param1Int) {
      int i = Math.abs(param1Int);
      int j = param1AppBarLayout.getChildCount();
      for (param1Int = 0; param1Int < j; param1Int++) {
        View view = param1AppBarLayout.getChildAt(param1Int);
        if (i >= view.getTop() && i <= view.getBottom())
          return view; 
      } 
      return null;
    }
    
    private int getChildIndexOnOffset(T param1T, int param1Int) {
      int i = param1T.getChildCount();
      for (byte b = 0; b < i; b++) {
        View view = param1T.getChildAt(b);
        int n = view.getTop();
        int m = view.getBottom();
        AppBarLayout.LayoutParams layoutParams = (AppBarLayout.LayoutParams)view.getLayoutParams();
        int k = n;
        int j = m;
        if (checkFlag(layoutParams.getScrollFlags(), 32)) {
          k = n - layoutParams.topMargin;
          j = m + layoutParams.bottomMargin;
        } 
        m = -param1Int;
        if (k <= m && j >= m)
          return b; 
      } 
      return -1;
    }
    
    private View getChildWithScrollingBehavior(CoordinatorLayout param1CoordinatorLayout) {
      int i = param1CoordinatorLayout.getChildCount();
      for (byte b = 0; b < i; b++) {
        View view = param1CoordinatorLayout.getChildAt(b);
        if (((CoordinatorLayout.LayoutParams)view.getLayoutParams()).getBehavior() instanceof AppBarLayout.ScrollingViewBehavior)
          return view; 
      } 
      return null;
    }
    
    private int interpolateOffset(T param1T, int param1Int) {
      int k = Math.abs(param1Int);
      int m = param1T.getChildCount();
      int j = 0;
      for (int i = 0; i < m; i++) {
        View view = param1T.getChildAt(i);
        AppBarLayout.LayoutParams layoutParams = (AppBarLayout.LayoutParams)view.getLayoutParams();
        Interpolator interpolator = layoutParams.getScrollInterpolator();
        if (k >= view.getTop() && k <= view.getBottom()) {
          if (interpolator != null) {
            m = layoutParams.getScrollFlags();
            i = j;
            if ((m & 0x1) != 0) {
              j = view.getHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
              i = j;
              if ((m & 0x2) != 0)
                i = j - view.getMinimumHeight(); 
            } 
            j = i;
            if (view.getFitsSystemWindows())
              j = i - param1T.getTopInset(); 
            if (j > 0) {
              i = view.getTop();
              float f = j;
              i = Math.round(f * interpolator.getInterpolation((k - i) / f));
              return Integer.signum(param1Int) * (view.getTop() + i);
            } 
          } 
          break;
        } 
      } 
      return param1Int;
    }
    
    private boolean shouldJumpElevationState(CoordinatorLayout param1CoordinatorLayout, T param1T) {
      List<View> list = param1CoordinatorLayout.getDependents((View)param1T);
      int i = list.size();
      boolean bool = false;
      for (byte b = 0; b < i; b++) {
        CoordinatorLayout.Behavior behavior = ((CoordinatorLayout.LayoutParams)((View)list.get(b)).getLayoutParams()).getBehavior();
        if (behavior instanceof AppBarLayout.ScrollingViewBehavior) {
          if (((AppBarLayout.ScrollingViewBehavior)behavior).getOverlayTop() != 0)
            bool = true; 
          return bool;
        } 
      } 
      return false;
    }
    
    private void snapToChildIfNeeded(CoordinatorLayout param1CoordinatorLayout, T param1T) {
      int j = param1T.getTopInset() + param1T.getPaddingTop();
      int k = getTopBottomOffsetForScrollingSibling() - j;
      int i = getChildIndexOnOffset(param1T, k);
      if (i >= 0) {
        View view = param1T.getChildAt(i);
        AppBarLayout.LayoutParams layoutParams = (AppBarLayout.LayoutParams)view.getLayoutParams();
        int m = layoutParams.getScrollFlags();
        if ((m & 0x11) == 17) {
          int n = -view.getTop();
          int i2 = -view.getBottom();
          int i1 = n;
          if (i == 0) {
            i1 = n;
            if (param1T.getFitsSystemWindows()) {
              i1 = n;
              if (view.getFitsSystemWindows())
                i1 = n - param1T.getTopInset(); 
            } 
          } 
          if (checkFlag(m, 2)) {
            n = i2 + view.getMinimumHeight();
            i = i1;
          } else {
            i = i1;
            n = i2;
            if (checkFlag(m, 5)) {
              n = view.getMinimumHeight() + i2;
              if (k < n) {
                i = n;
                n = i2;
              } else {
                i = i1;
              } 
            } 
          } 
          i2 = i;
          i1 = n;
          if (checkFlag(m, 32)) {
            i2 = i + layoutParams.topMargin;
            i1 = n - layoutParams.bottomMargin;
          } 
          animateOffsetTo(param1CoordinatorLayout, param1T, MathUtils.clamp(calculateSnapOffset(k, i1, i2) + j, -param1T.getTotalScrollRange(), 0), 0.0F);
        } 
      } 
    }
    
    private void updateAppBarLayoutDrawableState(CoordinatorLayout param1CoordinatorLayout, T param1T, int param1Int1, int param1Int2, boolean param1Boolean) {
      // Byte code:
      //   0: aload_2
      //   1: iload_3
      //   2: invokestatic getAppBarChildOnOffset : (Lcom/google/android/material/appbar/AppBarLayout;I)Landroid/view/View;
      //   5: astore #10
      //   7: iconst_0
      //   8: istore #9
      //   10: iload #9
      //   12: istore #8
      //   14: aload #10
      //   16: ifnull -> 127
      //   19: aload #10
      //   21: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
      //   24: checkcast com/google/android/material/appbar/AppBarLayout$LayoutParams
      //   27: invokevirtual getScrollFlags : ()I
      //   30: istore #6
      //   32: iload #9
      //   34: istore #8
      //   36: iload #6
      //   38: iconst_1
      //   39: iand
      //   40: ifeq -> 127
      //   43: aload #10
      //   45: invokevirtual getMinimumHeight : ()I
      //   48: istore #7
      //   50: iload #4
      //   52: ifle -> 91
      //   55: iload #6
      //   57: bipush #12
      //   59: iand
      //   60: ifeq -> 91
      //   63: iload #9
      //   65: istore #8
      //   67: iload_3
      //   68: ineg
      //   69: aload #10
      //   71: invokevirtual getBottom : ()I
      //   74: iload #7
      //   76: isub
      //   77: aload_2
      //   78: invokevirtual getTopInset : ()I
      //   81: isub
      //   82: if_icmplt -> 127
      //   85: iconst_1
      //   86: istore #8
      //   88: goto -> 127
      //   91: iload #9
      //   93: istore #8
      //   95: iload #6
      //   97: iconst_2
      //   98: iand
      //   99: ifeq -> 127
      //   102: iload #9
      //   104: istore #8
      //   106: iload_3
      //   107: ineg
      //   108: aload #10
      //   110: invokevirtual getBottom : ()I
      //   113: iload #7
      //   115: isub
      //   116: aload_2
      //   117: invokevirtual getTopInset : ()I
      //   120: isub
      //   121: if_icmplt -> 127
      //   124: goto -> 85
      //   127: aload_2
      //   128: invokevirtual isLiftOnScroll : ()Z
      //   131: ifeq -> 145
      //   134: aload_2
      //   135: aload_0
      //   136: aload_1
      //   137: invokespecial findFirstScrollingChild : (Landroidx/coordinatorlayout/widget/CoordinatorLayout;)Landroid/view/View;
      //   140: invokevirtual shouldLift : (Landroid/view/View;)Z
      //   143: istore #8
      //   145: aload_2
      //   146: iload #8
      //   148: invokevirtual setLiftedState : (Z)Z
      //   151: istore #8
      //   153: iload #5
      //   155: ifne -> 172
      //   158: iload #8
      //   160: ifeq -> 214
      //   163: aload_0
      //   164: aload_1
      //   165: aload_2
      //   166: invokespecial shouldJumpElevationState : (Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)Z
      //   169: ifeq -> 214
      //   172: aload_2
      //   173: invokevirtual getBackground : ()Landroid/graphics/drawable/Drawable;
      //   176: ifnull -> 186
      //   179: aload_2
      //   180: invokevirtual getBackground : ()Landroid/graphics/drawable/Drawable;
      //   183: invokevirtual jumpToCurrentState : ()V
      //   186: aload_2
      //   187: invokevirtual getForeground : ()Landroid/graphics/drawable/Drawable;
      //   190: ifnull -> 200
      //   193: aload_2
      //   194: invokevirtual getForeground : ()Landroid/graphics/drawable/Drawable;
      //   197: invokevirtual jumpToCurrentState : ()V
      //   200: aload_2
      //   201: invokevirtual getStateListAnimator : ()Landroid/animation/StateListAnimator;
      //   204: ifnull -> 214
      //   207: aload_2
      //   208: invokevirtual getStateListAnimator : ()Landroid/animation/StateListAnimator;
      //   211: invokevirtual jumpToCurrentState : ()V
      //   214: return
    }
    
    boolean canDragView(T param1T) {
      BaseDragCallback<T> baseDragCallback = this.onDragCallback;
      if (baseDragCallback != null)
        return baseDragCallback.canDrag(param1T); 
      WeakReference<View> weakReference = this.lastNestedScrollingChildRef;
      boolean bool2 = true;
      boolean bool1 = bool2;
      if (weakReference != null) {
        View view = weakReference.get();
        if (view != null && view.isShown() && !view.canScrollVertically(-1)) {
          bool1 = bool2;
        } else {
          bool1 = false;
        } 
      } 
      return bool1;
    }
    
    int getMaxDragOffset(T param1T) {
      return -param1T.getDownNestedScrollRange() + param1T.getTopInset();
    }
    
    int getScrollRangeForDragFling(T param1T) {
      return param1T.getTotalScrollRange();
    }
    
    int getTopBottomOffsetForScrollingSibling() {
      return getTopAndBottomOffset() + this.offsetDelta;
    }
    
    boolean isOffsetAnimatorRunning() {
      boolean bool;
      ValueAnimator valueAnimator = this.offsetAnimator;
      if (valueAnimator != null && valueAnimator.isRunning()) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    void onFlingFinished(CoordinatorLayout param1CoordinatorLayout, T param1T) {
      snapToChildIfNeeded(param1CoordinatorLayout, param1T);
      if (param1T.isLiftOnScroll())
        param1T.setLiftedState(param1T.shouldLift(findFirstScrollingChild(param1CoordinatorLayout))); 
    }
    
    public boolean onLayoutChild(CoordinatorLayout param1CoordinatorLayout, T param1T, int param1Int) {
      boolean bool = super.onLayoutChild(param1CoordinatorLayout, param1T, param1Int);
      int i = param1T.getPendingAction();
      SavedState savedState = this.savedState;
      if (savedState != null && (i & 0x8) == 0) {
        if (savedState.fullyScrolled) {
          setHeaderTopBottomOffset(param1CoordinatorLayout, param1T, -param1T.getTotalScrollRange());
        } else if (this.savedState.fullyExpanded) {
          setHeaderTopBottomOffset(param1CoordinatorLayout, param1T, 0);
        } else {
          View view = param1T.getChildAt(this.savedState.firstVisibleChildIndex);
          i = -view.getBottom();
          if (this.savedState.firstVisibleChildAtMinimumHeight) {
            param1Int = view.getMinimumHeight() + param1T.getTopInset();
          } else {
            param1Int = Math.round(view.getHeight() * this.savedState.firstVisibleChildPercentageShown);
          } 
          setHeaderTopBottomOffset(param1CoordinatorLayout, param1T, i + param1Int);
        } 
      } else if (i != 0) {
        if ((i & 0x4) != 0) {
          param1Int = 1;
        } else {
          param1Int = 0;
        } 
        if ((i & 0x2) != 0) {
          i = -param1T.getUpNestedPreScrollRange();
          if (param1Int != 0) {
            animateOffsetTo(param1CoordinatorLayout, param1T, i, 0.0F);
          } else {
            setHeaderTopBottomOffset(param1CoordinatorLayout, param1T, i);
          } 
        } else if ((i & 0x1) != 0) {
          if (param1Int != 0) {
            animateOffsetTo(param1CoordinatorLayout, param1T, 0, 0.0F);
          } else {
            setHeaderTopBottomOffset(param1CoordinatorLayout, param1T, 0);
          } 
        } 
      } 
      param1T.resetPendingAction();
      this.savedState = null;
      setTopAndBottomOffset(MathUtils.clamp(getTopAndBottomOffset(), -param1T.getTotalScrollRange(), 0));
      updateAppBarLayoutDrawableState(param1CoordinatorLayout, param1T, getTopAndBottomOffset(), 0, true);
      param1T.onOffsetChanged(getTopAndBottomOffset());
      addAccessibilityDelegateIfNeeded(param1CoordinatorLayout, param1T);
      return bool;
    }
    
    public boolean onMeasureChild(CoordinatorLayout param1CoordinatorLayout, T param1T, int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
      if (((CoordinatorLayout.LayoutParams)param1T.getLayoutParams()).height == -2) {
        param1CoordinatorLayout.onMeasureChild((View)param1T, param1Int1, param1Int2, View.MeasureSpec.makeMeasureSpec(0, 0), param1Int4);
        return true;
      } 
      return super.onMeasureChild(param1CoordinatorLayout, (View)param1T, param1Int1, param1Int2, param1Int3, param1Int4);
    }
    
    public void onNestedPreScroll(CoordinatorLayout param1CoordinatorLayout, T param1T, View param1View, int param1Int1, int param1Int2, int[] param1ArrayOfint, int param1Int3) {
      if (param1Int2 != 0) {
        if (param1Int2 < 0) {
          param1Int1 = -param1T.getTotalScrollRange();
          param1Int3 = param1T.getDownNestedPreScrollRange() + param1Int1;
        } else {
          param1Int1 = -param1T.getUpNestedPreScrollRange();
          param1Int3 = 0;
        } 
        if (param1Int1 != param1Int3)
          param1ArrayOfint[1] = scroll(param1CoordinatorLayout, param1T, param1Int2, param1Int1, param1Int3); 
      } 
      if (param1T.isLiftOnScroll())
        param1T.setLiftedState(param1T.shouldLift(param1View)); 
    }
    
    public void onNestedScroll(CoordinatorLayout param1CoordinatorLayout, T param1T, View param1View, int param1Int1, int param1Int2, int param1Int3, int param1Int4, int param1Int5, int[] param1ArrayOfint) {
      if (param1Int4 < 0)
        param1ArrayOfint[1] = scroll(param1CoordinatorLayout, param1T, param1Int4, -param1T.getDownNestedScrollRange(), 0); 
      if (param1Int4 == 0)
        addAccessibilityDelegateIfNeeded(param1CoordinatorLayout, param1T); 
    }
    
    public void onRestoreInstanceState(CoordinatorLayout param1CoordinatorLayout, T param1T, Parcelable param1Parcelable) {
      if (param1Parcelable instanceof SavedState) {
        restoreScrollState((SavedState)param1Parcelable, true);
        super.onRestoreInstanceState(param1CoordinatorLayout, (View)param1T, this.savedState.getSuperState());
      } else {
        super.onRestoreInstanceState(param1CoordinatorLayout, (View)param1T, param1Parcelable);
        this.savedState = null;
      } 
    }
    
    public Parcelable onSaveInstanceState(CoordinatorLayout param1CoordinatorLayout, T param1T) {
      SavedState savedState1;
      Parcelable parcelable = super.onSaveInstanceState(param1CoordinatorLayout, (View)param1T);
      SavedState savedState2 = saveScrollState(parcelable, param1T);
      if (savedState2 != null)
        savedState1 = savedState2; 
      return (Parcelable)savedState1;
    }
    
    public boolean onStartNestedScroll(CoordinatorLayout param1CoordinatorLayout, T param1T, View param1View1, View param1View2, int param1Int1, int param1Int2) {
      boolean bool;
      if ((param1Int1 & 0x2) != 0 && (param1T.isLiftOnScroll() || param1T.isLifted() || canScrollChildren(param1CoordinatorLayout, param1T, param1View1))) {
        bool = true;
      } else {
        bool = false;
      } 
      if (bool) {
        ValueAnimator valueAnimator = this.offsetAnimator;
        if (valueAnimator != null)
          valueAnimator.cancel(); 
      } 
      this.lastNestedScrollingChildRef = null;
      this.lastStartedType = param1Int2;
      return bool;
    }
    
    public void onStopNestedScroll(CoordinatorLayout param1CoordinatorLayout, T param1T, View param1View, int param1Int) {
      if (this.lastStartedType == 0 || param1Int == 1) {
        snapToChildIfNeeded(param1CoordinatorLayout, param1T);
        if (param1T.isLiftOnScroll())
          param1T.setLiftedState(param1T.shouldLift(param1View)); 
      } 
      this.lastNestedScrollingChildRef = new WeakReference<>(param1View);
    }
    
    void restoreScrollState(SavedState param1SavedState, boolean param1Boolean) {
      if (this.savedState == null || param1Boolean)
        this.savedState = param1SavedState; 
    }
    
    SavedState saveScrollState(Parcelable param1Parcelable, T param1T) {
      int i = getTopAndBottomOffset();
      int j = param1T.getChildCount();
      boolean bool = false;
      for (byte b = 0; b < j; b++) {
        View view = param1T.getChildAt(b);
        int k = view.getBottom() + i;
        if (view.getTop() + i <= 0 && k >= 0) {
          AbsSavedState absSavedState;
          Parcelable parcelable = param1Parcelable;
          if (param1Parcelable == null)
            absSavedState = AbsSavedState.EMPTY_STATE; 
          SavedState savedState = new SavedState((Parcelable)absSavedState);
          if (i == 0) {
            bool1 = true;
          } else {
            bool1 = false;
          } 
          savedState.fullyExpanded = bool1;
          if (!savedState.fullyExpanded && -i >= param1T.getTotalScrollRange()) {
            bool1 = true;
          } else {
            bool1 = false;
          } 
          savedState.fullyScrolled = bool1;
          savedState.firstVisibleChildIndex = b;
          boolean bool1 = bool;
          if (k == view.getMinimumHeight() + param1T.getTopInset())
            bool1 = true; 
          savedState.firstVisibleChildAtMinimumHeight = bool1;
          savedState.firstVisibleChildPercentageShown = k / view.getHeight();
          return savedState;
        } 
      } 
      return null;
    }
    
    public void setDragCallback(BaseDragCallback param1BaseDragCallback) {
      this.onDragCallback = param1BaseDragCallback;
    }
    
    int setHeaderTopBottomOffset(CoordinatorLayout param1CoordinatorLayout, T param1T, int param1Int1, int param1Int2, int param1Int3) {
      int i = getTopBottomOffsetForScrollingSibling();
      boolean bool2 = false;
      boolean bool1 = false;
      if (param1Int2 != 0 && i >= param1Int2 && i <= param1Int3) {
        param1Int2 = MathUtils.clamp(param1Int1, param1Int2, param1Int3);
        param1Int1 = bool2;
        if (i != param1Int2) {
          if (param1T.hasChildWithInterpolator()) {
            param1Int1 = interpolateOffset(param1T, param1Int2);
          } else {
            param1Int1 = param1Int2;
          } 
          boolean bool = setTopAndBottomOffset(param1Int1);
          this.offsetDelta = param1Int2 - param1Int1;
          param1Int3 = 1;
          if (bool)
            for (param1Int1 = bool1; param1Int1 < param1T.getChildCount(); param1Int1++) {
              AppBarLayout.LayoutParams layoutParams = (AppBarLayout.LayoutParams)param1T.getChildAt(param1Int1).getLayoutParams();
              AppBarLayout.ChildScrollEffect childScrollEffect = layoutParams.getScrollEffect();
              if (childScrollEffect != null && (layoutParams.getScrollFlags() & 0x1) != 0)
                childScrollEffect.onOffsetChanged((AppBarLayout)param1T, param1T.getChildAt(param1Int1), getTopAndBottomOffset()); 
            }  
          if (!bool && param1T.hasChildWithInterpolator())
            param1CoordinatorLayout.dispatchDependentViewsChanged((View)param1T); 
          param1T.onOffsetChanged(getTopAndBottomOffset());
          param1Int1 = param1Int3;
          if (param1Int2 < i)
            param1Int1 = -1; 
          updateAppBarLayoutDrawableState(param1CoordinatorLayout, param1T, param1Int2, param1Int1, false);
          param1Int1 = i - param1Int2;
        } 
      } else {
        this.offsetDelta = 0;
        param1Int1 = bool2;
      } 
      addAccessibilityDelegateIfNeeded(param1CoordinatorLayout, param1T);
      return param1Int1;
    }
    
    public static abstract class BaseDragCallback<T extends AppBarLayout> {
      public abstract boolean canDrag(T param2T);
    }
    
    protected static class SavedState extends AbsSavedState {
      public static final Parcelable.Creator<SavedState> CREATOR = (Parcelable.Creator<SavedState>)new Parcelable.ClassLoaderCreator<SavedState>() {
          public AppBarLayout.BaseBehavior.SavedState createFromParcel(Parcel param3Parcel) {
            return new AppBarLayout.BaseBehavior.SavedState(param3Parcel, null);
          }
          
          public AppBarLayout.BaseBehavior.SavedState createFromParcel(Parcel param3Parcel, ClassLoader param3ClassLoader) {
            return new AppBarLayout.BaseBehavior.SavedState(param3Parcel, param3ClassLoader);
          }
          
          public AppBarLayout.BaseBehavior.SavedState[] newArray(int param3Int) {
            return new AppBarLayout.BaseBehavior.SavedState[param3Int];
          }
        };
      
      boolean firstVisibleChildAtMinimumHeight;
      
      int firstVisibleChildIndex;
      
      float firstVisibleChildPercentageShown;
      
      boolean fullyExpanded;
      
      boolean fullyScrolled;
      
      public SavedState(Parcel param2Parcel, ClassLoader param2ClassLoader) {
        super(param2Parcel, param2ClassLoader);
        boolean bool1;
        byte b = param2Parcel.readByte();
        boolean bool2 = true;
        if (b != 0) {
          bool1 = true;
        } else {
          bool1 = false;
        } 
        this.fullyScrolled = bool1;
        if (param2Parcel.readByte() != 0) {
          bool1 = true;
        } else {
          bool1 = false;
        } 
        this.fullyExpanded = bool1;
        this.firstVisibleChildIndex = param2Parcel.readInt();
        this.firstVisibleChildPercentageShown = param2Parcel.readFloat();
        if (param2Parcel.readByte() != 0) {
          bool1 = bool2;
        } else {
          bool1 = false;
        } 
        this.firstVisibleChildAtMinimumHeight = bool1;
      }
      
      public SavedState(Parcelable param2Parcelable) {
        super(param2Parcelable);
      }
      
      public void writeToParcel(Parcel param2Parcel, int param2Int) {
        super.writeToParcel(param2Parcel, param2Int);
        param2Parcel.writeByte((byte)this.fullyScrolled);
        param2Parcel.writeByte((byte)this.fullyExpanded);
        param2Parcel.writeInt(this.firstVisibleChildIndex);
        param2Parcel.writeFloat(this.firstVisibleChildPercentageShown);
        param2Parcel.writeByte((byte)this.firstVisibleChildAtMinimumHeight);
      }
    }
    
    class null implements Parcelable.ClassLoaderCreator<SavedState> {
      public AppBarLayout.BaseBehavior.SavedState createFromParcel(Parcel param2Parcel) {
        return new AppBarLayout.BaseBehavior.SavedState(param2Parcel, null);
      }
      
      public AppBarLayout.BaseBehavior.SavedState createFromParcel(Parcel param2Parcel, ClassLoader param2ClassLoader) {
        return new AppBarLayout.BaseBehavior.SavedState(param2Parcel, param2ClassLoader);
      }
      
      public AppBarLayout.BaseBehavior.SavedState[] newArray(int param2Int) {
        return new AppBarLayout.BaseBehavior.SavedState[param2Int];
      }
    }
  }
  
  class null implements ValueAnimator.AnimatorUpdateListener {
    final AppBarLayout.BaseBehavior this$0;
    
    final AppBarLayout val$child;
    
    final CoordinatorLayout val$coordinatorLayout;
    
    public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
      this.this$0.setHeaderTopBottomOffset(coordinatorLayout, child, ((Integer)param1ValueAnimator.getAnimatedValue()).intValue());
    }
  }
  
  class null extends AccessibilityDelegateCompat {
    final AppBarLayout.BaseBehavior this$0;
    
    final AppBarLayout val$appBarLayout;
    
    final CoordinatorLayout val$coordinatorLayout;
    
    public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
      super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
      param1AccessibilityNodeInfoCompat.setClassName(ScrollView.class.getName());
      if (appBarLayout.getTotalScrollRange() == 0)
        return; 
      param1View = this.this$0.getChildWithScrollingBehavior(coordinatorLayout);
      if (param1View == null)
        return; 
      if (!this.this$0.childrenHaveScrollFlags(appBarLayout))
        return; 
      if (this.this$0.getTopBottomOffsetForScrollingSibling() != -appBarLayout.getTotalScrollRange()) {
        param1AccessibilityNodeInfoCompat.addAction(AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_SCROLL_FORWARD);
        param1AccessibilityNodeInfoCompat.setScrollable(true);
      } 
      if (this.this$0.getTopBottomOffsetForScrollingSibling() != 0)
        if (param1View.canScrollVertically(-1)) {
          if (-appBarLayout.getDownNestedPreScrollRange() != 0) {
            param1AccessibilityNodeInfoCompat.addAction(AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_SCROLL_BACKWARD);
            param1AccessibilityNodeInfoCompat.setScrollable(true);
          } 
        } else {
          param1AccessibilityNodeInfoCompat.addAction(AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_SCROLL_BACKWARD);
          param1AccessibilityNodeInfoCompat.setScrollable(true);
        }  
    }
    
    public boolean performAccessibilityAction(View param1View, int param1Int, Bundle param1Bundle) {
      if (param1Int == 4096) {
        appBarLayout.setExpanded(false);
        return true;
      } 
      if (param1Int == 8192) {
        if (this.this$0.getTopBottomOffsetForScrollingSibling() != 0) {
          param1View = this.this$0.getChildWithScrollingBehavior(coordinatorLayout);
          if (param1View.canScrollVertically(-1)) {
            param1Int = -appBarLayout.getDownNestedPreScrollRange();
            if (param1Int != 0) {
              this.this$0.onNestedPreScroll(coordinatorLayout, appBarLayout, param1View, 0, param1Int, new int[] { 0, 0 }, 1);
              return true;
            } 
          } else {
            appBarLayout.setExpanded(true);
            return true;
          } 
        } 
        return false;
      } 
      return super.performAccessibilityAction(param1View, param1Int, param1Bundle);
    }
  }
  
  public static abstract class BaseDragCallback<T extends AppBarLayout> {
    public abstract boolean canDrag(T param1T);
  }
  
  protected static class SavedState extends AbsSavedState {
    public static final Parcelable.Creator<SavedState> CREATOR = (Parcelable.Creator<SavedState>)new Parcelable.ClassLoaderCreator<SavedState>() {
        public AppBarLayout.BaseBehavior.SavedState createFromParcel(Parcel param3Parcel) {
          return new AppBarLayout.BaseBehavior.SavedState(param3Parcel, null);
        }
        
        public AppBarLayout.BaseBehavior.SavedState createFromParcel(Parcel param3Parcel, ClassLoader param3ClassLoader) {
          return new AppBarLayout.BaseBehavior.SavedState(param3Parcel, param3ClassLoader);
        }
        
        public AppBarLayout.BaseBehavior.SavedState[] newArray(int param3Int) {
          return new AppBarLayout.BaseBehavior.SavedState[param3Int];
        }
      };
    
    boolean firstVisibleChildAtMinimumHeight;
    
    int firstVisibleChildIndex;
    
    float firstVisibleChildPercentageShown;
    
    boolean fullyExpanded;
    
    boolean fullyScrolled;
    
    public SavedState(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      super(param1Parcel, param1ClassLoader);
      boolean bool1;
      byte b = param1Parcel.readByte();
      boolean bool2 = true;
      if (b != 0) {
        bool1 = true;
      } else {
        bool1 = false;
      } 
      this.fullyScrolled = bool1;
      if (param1Parcel.readByte() != 0) {
        bool1 = true;
      } else {
        bool1 = false;
      } 
      this.fullyExpanded = bool1;
      this.firstVisibleChildIndex = param1Parcel.readInt();
      this.firstVisibleChildPercentageShown = param1Parcel.readFloat();
      if (param1Parcel.readByte() != 0) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
      this.firstVisibleChildAtMinimumHeight = bool1;
    }
    
    public SavedState(Parcelable param1Parcelable) {
      super(param1Parcelable);
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      super.writeToParcel(param1Parcel, param1Int);
      param1Parcel.writeByte((byte)this.fullyScrolled);
      param1Parcel.writeByte((byte)this.fullyExpanded);
      param1Parcel.writeInt(this.firstVisibleChildIndex);
      param1Parcel.writeFloat(this.firstVisibleChildPercentageShown);
      param1Parcel.writeByte((byte)this.firstVisibleChildAtMinimumHeight);
    }
  }
  
  class null implements Parcelable.ClassLoaderCreator<BaseBehavior.SavedState> {
    public AppBarLayout.BaseBehavior.SavedState createFromParcel(Parcel param1Parcel) {
      return new AppBarLayout.BaseBehavior.SavedState(param1Parcel, null);
    }
    
    public AppBarLayout.BaseBehavior.SavedState createFromParcel(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      return new AppBarLayout.BaseBehavior.SavedState(param1Parcel, param1ClassLoader);
    }
    
    public AppBarLayout.BaseBehavior.SavedState[] newArray(int param1Int) {
      return new AppBarLayout.BaseBehavior.SavedState[param1Int];
    }
  }
  
  public static interface BaseOnOffsetChangedListener<T extends AppBarLayout> {
    void onOffsetChanged(T param1T, int param1Int);
  }
  
  public static class Behavior extends BaseBehavior<AppBarLayout> {
    public Behavior() {}
    
    public Behavior(Context param1Context, AttributeSet param1AttributeSet) {
      super(param1Context, param1AttributeSet);
    }
    
    public static abstract class DragCallback extends AppBarLayout.BaseBehavior.BaseDragCallback<AppBarLayout> {}
  }
  
  public static abstract class DragCallback extends BaseBehavior.BaseDragCallback<AppBarLayout> {}
  
  public static abstract class ChildScrollEffect {
    public abstract void onOffsetChanged(AppBarLayout param1AppBarLayout, View param1View, float param1Float);
  }
  
  public static class CompressChildScrollEffect extends ChildScrollEffect {
    private static final float COMPRESS_DISTANCE_FACTOR = 0.3F;
    
    private final Rect ghostRect = new Rect();
    
    private final Rect relativeRect = new Rect();
    
    private static void updateRelativeRect(Rect param1Rect, AppBarLayout param1AppBarLayout, View param1View) {
      param1View.getDrawingRect(param1Rect);
      param1AppBarLayout.offsetDescendantRectToMyCoords(param1View, param1Rect);
      param1Rect.offset(0, -param1AppBarLayout.getTopInset());
    }
    
    public void onOffsetChanged(AppBarLayout param1AppBarLayout, View param1View, float param1Float) {
      updateRelativeRect(this.relativeRect, param1AppBarLayout, param1View);
      param1Float = this.relativeRect.top - Math.abs(param1Float);
      if (param1Float <= 0.0F) {
        float f = MathUtils.clamp(Math.abs(param1Float / this.relativeRect.height()), 0.0F, 1.0F);
        param1Float = -param1Float;
        f = 1.0F - f;
        param1Float -= this.relativeRect.height() * 0.3F * (1.0F - f * f);
        param1View.setTranslationY(param1Float);
        param1View.getDrawingRect(this.ghostRect);
        this.ghostRect.offset(0, (int)-param1Float);
        if (param1Float >= this.ghostRect.height()) {
          param1View.setAlpha(0.0F);
        } else {
          param1View.setAlpha(1.0F);
        } 
        param1View.setClipBounds(this.ghostRect);
      } else {
        param1View.setClipBounds(null);
        param1View.setTranslationY(0.0F);
        param1View.setAlpha(1.0F);
      } 
    }
  }
  
  public static class LayoutParams extends LinearLayout.LayoutParams {
    static final int COLLAPSIBLE_FLAGS = 10;
    
    static final int FLAG_QUICK_RETURN = 5;
    
    static final int FLAG_SNAP = 17;
    
    public static final int SCROLL_EFFECT_COMPRESS = 1;
    
    public static final int SCROLL_EFFECT_NONE = 0;
    
    public static final int SCROLL_FLAG_ENTER_ALWAYS = 4;
    
    public static final int SCROLL_FLAG_ENTER_ALWAYS_COLLAPSED = 8;
    
    public static final int SCROLL_FLAG_EXIT_UNTIL_COLLAPSED = 2;
    
    public static final int SCROLL_FLAG_NO_SCROLL = 0;
    
    public static final int SCROLL_FLAG_SCROLL = 1;
    
    public static final int SCROLL_FLAG_SNAP = 16;
    
    public static final int SCROLL_FLAG_SNAP_MARGINS = 32;
    
    private AppBarLayout.ChildScrollEffect scrollEffect;
    
    int scrollFlags = 1;
    
    Interpolator scrollInterpolator;
    
    public LayoutParams(int param1Int1, int param1Int2) {
      super(param1Int1, param1Int2);
    }
    
    public LayoutParams(int param1Int1, int param1Int2, float param1Float) {
      super(param1Int1, param1Int2, param1Float);
    }
    
    public LayoutParams(Context param1Context, AttributeSet param1AttributeSet) {
      super(param1Context, param1AttributeSet);
      TypedArray typedArray = param1Context.obtainStyledAttributes(param1AttributeSet, R.styleable.AppBarLayout_Layout);
      this.scrollFlags = typedArray.getInt(R.styleable.AppBarLayout_Layout_layout_scrollFlags, 0);
      setScrollEffect(typedArray.getInt(R.styleable.AppBarLayout_Layout_layout_scrollEffect, 0));
      if (typedArray.hasValue(R.styleable.AppBarLayout_Layout_layout_scrollInterpolator))
        this.scrollInterpolator = AnimationUtils.loadInterpolator(param1Context, typedArray.getResourceId(R.styleable.AppBarLayout_Layout_layout_scrollInterpolator, 0)); 
      typedArray.recycle();
    }
    
    public LayoutParams(ViewGroup.LayoutParams param1LayoutParams) {
      super(param1LayoutParams);
    }
    
    public LayoutParams(ViewGroup.MarginLayoutParams param1MarginLayoutParams) {
      super(param1MarginLayoutParams);
    }
    
    public LayoutParams(LinearLayout.LayoutParams param1LayoutParams) {
      super(param1LayoutParams);
    }
    
    public LayoutParams(LayoutParams param1LayoutParams) {
      super(param1LayoutParams);
      this.scrollFlags = param1LayoutParams.scrollFlags;
      this.scrollEffect = param1LayoutParams.scrollEffect;
      this.scrollInterpolator = param1LayoutParams.scrollInterpolator;
    }
    
    private AppBarLayout.ChildScrollEffect createScrollEffectFromInt(int param1Int) {
      return (param1Int != 1) ? null : new AppBarLayout.CompressChildScrollEffect();
    }
    
    public AppBarLayout.ChildScrollEffect getScrollEffect() {
      return this.scrollEffect;
    }
    
    public int getScrollFlags() {
      return this.scrollFlags;
    }
    
    public Interpolator getScrollInterpolator() {
      return this.scrollInterpolator;
    }
    
    boolean isCollapsible() {
      int i = this.scrollFlags;
      boolean bool = true;
      if ((i & 0x1) != 1 || (i & 0xA) == 0)
        bool = false; 
      return bool;
    }
    
    public void setScrollEffect(int param1Int) {
      this.scrollEffect = createScrollEffectFromInt(param1Int);
    }
    
    public void setScrollEffect(AppBarLayout.ChildScrollEffect param1ChildScrollEffect) {
      this.scrollEffect = param1ChildScrollEffect;
    }
    
    public void setScrollFlags(int param1Int) {
      this.scrollFlags = param1Int;
    }
    
    public void setScrollInterpolator(Interpolator param1Interpolator) {
      this.scrollInterpolator = param1Interpolator;
    }
    
    @Retention(RetentionPolicy.SOURCE)
    public static @interface ScrollEffect {}
    
    @Retention(RetentionPolicy.SOURCE)
    public static @interface ScrollFlags {}
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface ScrollEffect {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface ScrollFlags {}
  
  @Deprecated
  public static interface LiftOnScrollListener {
    void onUpdate(float param1Float, int param1Int);
  }
  
  public static abstract class LiftOnScrollProgressListener {
    public abstract void onUpdate(float param1Float1, int param1Int, float param1Float2);
  }
  
  public static interface OnOffsetChangedListener extends BaseOnOffsetChangedListener<AppBarLayout> {
    void onOffsetChanged(AppBarLayout param1AppBarLayout, int param1Int);
  }
  
  public static class ScrollingViewBehavior extends HeaderScrollingViewBehavior {
    public ScrollingViewBehavior() {}
    
    public ScrollingViewBehavior(Context param1Context, AttributeSet param1AttributeSet) {
      super(param1Context, param1AttributeSet);
      TypedArray typedArray = param1Context.obtainStyledAttributes(param1AttributeSet, R.styleable.ScrollingViewBehavior_Layout);
      setOverlayTop(typedArray.getDimensionPixelSize(R.styleable.ScrollingViewBehavior_Layout_behavior_overlapTop, 0));
      typedArray.recycle();
    }
    
    private static int getAppBarLayoutOffset(AppBarLayout param1AppBarLayout) {
      CoordinatorLayout.Behavior behavior = ((CoordinatorLayout.LayoutParams)param1AppBarLayout.getLayoutParams()).getBehavior();
      return (behavior instanceof AppBarLayout.BaseBehavior) ? ((AppBarLayout.BaseBehavior)behavior).getTopBottomOffsetForScrollingSibling() : 0;
    }
    
    private void offsetChildAsNeeded(View param1View1, View param1View2) {
      CoordinatorLayout.Behavior behavior = ((CoordinatorLayout.LayoutParams)param1View2.getLayoutParams()).getBehavior();
      if (behavior instanceof AppBarLayout.BaseBehavior) {
        behavior = behavior;
        ViewCompat.offsetTopAndBottom(param1View1, param1View2.getBottom() - param1View1.getTop() + ((AppBarLayout.BaseBehavior)behavior).offsetDelta + getVerticalLayoutGap() - getOverlapPixelsForOffset(param1View2));
      } 
    }
    
    private void updateLiftedStateIfNeeded(View param1View1, View param1View2) {
      if (param1View2 instanceof AppBarLayout) {
        AppBarLayout appBarLayout = (AppBarLayout)param1View2;
        if (appBarLayout.isLiftOnScroll())
          appBarLayout.setLiftedState(appBarLayout.shouldLift(param1View1)); 
      } 
    }
    
    AppBarLayout findFirstDependency(List<View> param1List) {
      int i = param1List.size();
      for (byte b = 0; b < i; b++) {
        View view = param1List.get(b);
        if (view instanceof AppBarLayout)
          return (AppBarLayout)view; 
      } 
      return null;
    }
    
    float getOverlapRatioForOffset(View param1View) {
      if (param1View instanceof AppBarLayout) {
        AppBarLayout appBarLayout = (AppBarLayout)param1View;
        int j = appBarLayout.getTotalScrollRange();
        int k = appBarLayout.getDownNestedPreScrollRange();
        int i = getAppBarLayoutOffset(appBarLayout);
        if (k != 0 && j + i <= k)
          return 0.0F; 
        j -= k;
        if (j != 0)
          return i / j + 1.0F; 
      } 
      return 0.0F;
    }
    
    int getScrollRange(View param1View) {
      return (param1View instanceof AppBarLayout) ? ((AppBarLayout)param1View).getTotalScrollRange() : super.getScrollRange(param1View);
    }
    
    public boolean layoutDependsOn(CoordinatorLayout param1CoordinatorLayout, View param1View1, View param1View2) {
      return param1View2 instanceof AppBarLayout;
    }
    
    public boolean onDependentViewChanged(CoordinatorLayout param1CoordinatorLayout, View param1View1, View param1View2) {
      offsetChildAsNeeded(param1View1, param1View2);
      updateLiftedStateIfNeeded(param1View1, param1View2);
      return false;
    }
    
    public void onDependentViewRemoved(CoordinatorLayout param1CoordinatorLayout, View param1View1, View param1View2) {
      if (param1View2 instanceof AppBarLayout)
        ViewCompat.setAccessibilityDelegate((View)param1CoordinatorLayout, null); 
    }
    
    public boolean onRequestChildRectangleOnScreen(CoordinatorLayout param1CoordinatorLayout, View param1View, Rect param1Rect, boolean param1Boolean) {
      AppBarLayout appBarLayout = findFirstDependency(param1CoordinatorLayout.getDependencies(param1View));
      if (appBarLayout != null) {
        param1Rect = new Rect(param1Rect);
        param1Rect.offset(param1View.getLeft(), param1View.getTop());
        Rect rect = this.tempRect1;
        rect.set(0, 0, param1CoordinatorLayout.getWidth(), param1CoordinatorLayout.getHeight());
        if (!rect.contains(param1Rect)) {
          appBarLayout.setExpanded(false, param1Boolean ^ true);
          return true;
        } 
      } 
      return false;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\appbar\AppBarLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */