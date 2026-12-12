package com.google.android.material.navigation;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.text.TextUtils;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.view.menu.MenuItemImpl;
import androidx.appcompat.widget.TooltipCompat;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import androidx.core.widget.TextViewCompat;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.badge.BadgeDrawable;
import com.google.android.material.badge.BadgeUtils;
import com.google.android.material.internal.BaselineLayout;
import com.google.android.material.motion.MotionUtils;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.ripple.RippleUtils;

public abstract class NavigationBarItemView extends FrameLayout implements NavigationBarMenuItemView {
  private static final ActiveIndicatorTransform ACTIVE_INDICATOR_LABELED_TRANSFORM;
  
  private static final ActiveIndicatorTransform ACTIVE_INDICATOR_UNLABELED_TRANSFORM;
  
  private static final int[] CHECKED_STATE_SET = new int[] { 16842912 };
  
  private static final int INVALID_ITEM_POSITION = -1;
  
  private ValueAnimator activeIndicatorAnimator;
  
  private int activeIndicatorDesiredHeight = 0;
  
  private int activeIndicatorDesiredWidth = 0;
  
  private boolean activeIndicatorEnabled = false;
  
  private int activeIndicatorExpandedDesiredHeight = 0;
  
  private int activeIndicatorExpandedDesiredWidth = -2;
  
  private int activeIndicatorExpandedMarginHorizontal = 0;
  
  private int activeIndicatorLabelPadding;
  
  private int activeIndicatorMarginHorizontal = 0;
  
  private float activeIndicatorProgress = 0.0F;
  
  private boolean activeIndicatorResizeable = false;
  
  private ActiveIndicatorTransform activeIndicatorTransform = ACTIVE_INDICATOR_LABELED_TRANSFORM;
  
  private final View activeIndicatorView;
  
  private BadgeDrawable badgeDrawable;
  
  private int badgeFixedEdge = 0;
  
  private boolean boldText = false;
  
  private final LinearLayout contentContainer;
  
  private BaselineLayout currentLabelGroup;
  
  private boolean expanded = false;
  
  private BaselineLayout expandedLabelGroup;
  
  private float expandedLabelScaleDownFactor;
  
  private float expandedLabelScaleUpFactor;
  
  private float expandedLabelShiftAmountY;
  
  private TextView expandedLargeLabel;
  
  private TextView expandedSmallLabel;
  
  private int horizontalTextAppearanceActive = 0;
  
  private int horizontalTextAppearanceInactive = 0;
  
  private final ImageView icon;
  
  private final FrameLayout iconContainer;
  
  private int iconLabelHorizontalSpacing;
  
  private ColorStateList iconTint;
  
  private boolean initialized = false;
  
  private final LinearLayout innerContentContainer;
  
  private boolean isShifting;
  
  private Rect itemActiveIndicatorExpandedPadding = new Rect();
  
  Drawable itemBackground;
  
  private MenuItemImpl itemData;
  
  private int itemGravity = 49;
  
  private int itemIconGravity;
  
  private int itemPaddingBottom;
  
  private int itemPaddingTop;
  
  private int itemPosition = -1;
  
  private ColorStateList itemRippleColor;
  
  private final BaselineLayout labelGroup;
  
  private int labelVisibilityMode;
  
  private final TextView largeLabel;
  
  private boolean measurePaddingFromBaseline = false;
  
  private boolean onlyShowWhenExpanded = false;
  
  private Drawable originalIconDrawable;
  
  private float scaleDownFactor;
  
  private boolean scaleLabelSizeWithFont = false;
  
  private float scaleUpFactor;
  
  private float shiftAmountY;
  
  private final TextView smallLabel;
  
  private int textAppearanceActive = 0;
  
  private int textAppearanceInactive = 0;
  
  private ColorStateList textColor;
  
  private Drawable wrappedIconDrawable;
  
  static {
    ACTIVE_INDICATOR_LABELED_TRANSFORM = new ActiveIndicatorTransform();
    ACTIVE_INDICATOR_UNLABELED_TRANSFORM = new ActiveIndicatorUnlabeledTransform();
  }
  
  public NavigationBarItemView(Context paramContext) {
    super(paramContext);
    LayoutInflater.from(paramContext).inflate(getItemLayoutResId(), (ViewGroup)this, true);
    this.contentContainer = (LinearLayout)findViewById(R.id.navigation_bar_item_content_container);
    LinearLayout linearLayout = (LinearLayout)findViewById(R.id.navigation_bar_item_inner_content_container);
    this.innerContentContainer = linearLayout;
    this.activeIndicatorView = findViewById(R.id.navigation_bar_item_active_indicator_view);
    this.iconContainer = (FrameLayout)findViewById(R.id.navigation_bar_item_icon_container);
    this.icon = (ImageView)findViewById(R.id.navigation_bar_item_icon_view);
    BaselineLayout baselineLayout = (BaselineLayout)findViewById(R.id.navigation_bar_item_labels_group);
    this.labelGroup = baselineLayout;
    TextView textView2 = (TextView)findViewById(R.id.navigation_bar_item_small_label_view);
    this.smallLabel = textView2;
    TextView textView1 = (TextView)findViewById(R.id.navigation_bar_item_large_label_view);
    this.largeLabel = textView1;
    initializeDefaultExpandedLabelGroupViews();
    this.currentLabelGroup = baselineLayout;
    setBackgroundResource(getItemBackgroundResId());
    this.itemPaddingTop = getResources().getDimensionPixelSize(getItemDefaultMarginResId());
    this.itemPaddingBottom = baselineLayout.getPaddingBottom();
    this.activeIndicatorLabelPadding = 0;
    this.iconLabelHorizontalSpacing = 0;
    textView2.setImportantForAccessibility(2);
    textView1.setImportantForAccessibility(2);
    this.expandedSmallLabel.setImportantForAccessibility(2);
    this.expandedLargeLabel.setImportantForAccessibility(2);
    setFocusable(true);
    calculateTextScaleFactors();
    this.activeIndicatorExpandedDesiredHeight = getResources().getDimensionPixelSize(R.dimen.m3_navigation_item_expanded_active_indicator_height_default);
    linearLayout.addOnLayoutChangeListener(new NavigationBarItemView$$ExternalSyntheticLambda0(this));
  }
  
  private void addDefaultExpandedLabelGroupViews() {
    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
    layoutParams.gravity = 17;
    this.innerContentContainer.addView((View)this.expandedLabelGroup, (ViewGroup.LayoutParams)layoutParams);
    setExpandedLabelGroupMargins();
  }
  
  private void calculateTextScaleFactors() {
    float f1 = this.smallLabel.getTextSize();
    float f2 = this.largeLabel.getTextSize();
    this.shiftAmountY = f1 - f2;
    this.scaleUpFactor = f2 * 1.0F / f1;
    this.scaleDownFactor = f1 * 1.0F / f2;
    f1 = this.expandedSmallLabel.getTextSize();
    f2 = this.expandedLargeLabel.getTextSize();
    this.expandedLabelShiftAmountY = f1 - f2;
    this.expandedLabelScaleUpFactor = f2 * 1.0F / f1;
    this.expandedLabelScaleDownFactor = f1 * 1.0F / f2;
  }
  
  private static Drawable createItemBackgroundCompat(ColorStateList paramColorStateList) {
    return (Drawable)new RippleDrawable(RippleUtils.convertToRippleDrawableColor(paramColorStateList), null, null);
  }
  
  private int getItemVisiblePosition() {
    ViewGroup viewGroup = (ViewGroup)getParent();
    int j = viewGroup.indexOfChild((View)this);
    byte b = 0;
    int i;
    for (i = 0; b < j; i = k) {
      View view = viewGroup.getChildAt(b);
      int k = i;
      if (view instanceof NavigationBarItemView) {
        k = i;
        if (view.getVisibility() == 0)
          k = i + 1; 
      } 
      b++;
    } 
    return i;
  }
  
  private int getSuggestedIconWidth() {
    int i;
    BadgeDrawable badgeDrawable = this.badgeDrawable;
    if (badgeDrawable == null) {
      i = 0;
    } else {
      i = badgeDrawable.getMinimumWidth() - this.badgeDrawable.getHorizontalOffset();
    } 
    LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams)this.iconContainer.getLayoutParams();
    return Math.max(i, layoutParams.leftMargin) + this.icon.getMeasuredWidth() + Math.max(i, layoutParams.rightMargin);
  }
  
  private boolean hasBadge() {
    boolean bool;
    if (this.badgeDrawable != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void initializeDefaultExpandedLabelGroupViews() {
    float f1 = getResources().getDimension(R.dimen.default_navigation_text_size);
    float f2 = getResources().getDimension(R.dimen.default_navigation_active_text_size);
    BaselineLayout baselineLayout = new BaselineLayout(getContext());
    this.expandedLabelGroup = baselineLayout;
    baselineLayout.setVisibility(8);
    this.expandedLabelGroup.setDuplicateParentStateEnabled(true);
    this.expandedLabelGroup.setMeasurePaddingFromBaseline(this.measurePaddingFromBaseline);
    TextView textView = new TextView(getContext());
    this.expandedSmallLabel = textView;
    textView.setMaxLines(1);
    this.expandedSmallLabel.setEllipsize(TextUtils.TruncateAt.END);
    this.expandedSmallLabel.setDuplicateParentStateEnabled(true);
    this.expandedSmallLabel.setIncludeFontPadding(false);
    this.expandedSmallLabel.setGravity(16);
    this.expandedSmallLabel.setTextSize(f1);
    textView = new TextView(getContext());
    this.expandedLargeLabel = textView;
    textView.setMaxLines(1);
    this.expandedLargeLabel.setEllipsize(TextUtils.TruncateAt.END);
    this.expandedLargeLabel.setDuplicateParentStateEnabled(true);
    this.expandedLargeLabel.setVisibility(4);
    this.expandedLargeLabel.setIncludeFontPadding(false);
    this.expandedLargeLabel.setGravity(16);
    this.expandedLargeLabel.setTextSize(f2);
    this.expandedLabelGroup.addView((View)this.expandedSmallLabel);
    this.expandedLabelGroup.addView((View)this.expandedLargeLabel);
  }
  
  private boolean isActiveIndicatorResizeableAndUnlabeled() {
    boolean bool;
    if (this.activeIndicatorResizeable && this.labelVisibilityMode == 2) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void maybeAnimateActiveIndicatorToProgress(final float newProgress) {
    if (!this.activeIndicatorEnabled || !this.initialized || !isAttachedToWindow()) {
      setActiveIndicatorProgress(newProgress, newProgress);
      return;
    } 
    ValueAnimator valueAnimator = this.activeIndicatorAnimator;
    if (valueAnimator != null) {
      valueAnimator.cancel();
      this.activeIndicatorAnimator = null;
    } 
    valueAnimator = ValueAnimator.ofFloat(new float[] { this.activeIndicatorProgress, newProgress });
    this.activeIndicatorAnimator = valueAnimator;
    valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final NavigationBarItemView this$0;
          
          final float val$newProgress;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            float f = ((Float)param1ValueAnimator.getAnimatedValue()).floatValue();
            NavigationBarItemView.this.setActiveIndicatorProgress(f, newProgress);
          }
        });
    this.activeIndicatorAnimator.setInterpolator(MotionUtils.resolveThemeInterpolator(getContext(), R.attr.motionEasingEmphasizedInterpolator, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
    this.activeIndicatorAnimator.setDuration(MotionUtils.resolveThemeDuration(getContext(), R.attr.motionDurationLong2, getResources().getInteger(R.integer.material_motion_duration_long_1)));
    this.activeIndicatorAnimator.start();
  }
  
  private void refreshChecked() {
    MenuItemImpl menuItemImpl = this.itemData;
    if (menuItemImpl != null)
      setChecked(menuItemImpl.isChecked()); 
  }
  
  private void refreshItemBackground() {
    Drawable drawable2 = this.itemBackground;
    ColorStateList colorStateList = this.itemRippleColor;
    RippleDrawable rippleDrawable2 = null;
    boolean bool2 = true;
    Drawable drawable1 = drawable2;
    RippleDrawable rippleDrawable1 = rippleDrawable2;
    boolean bool1 = bool2;
    if (colorStateList != null) {
      drawable1 = getActiveIndicatorDrawable();
      if (this.activeIndicatorEnabled && getActiveIndicatorDrawable() != null && drawable1 != null) {
        rippleDrawable1 = new RippleDrawable(RippleUtils.sanitizeRippleDrawableColor(this.itemRippleColor), null, drawable1);
        bool1 = false;
        drawable1 = drawable2;
      } else {
        drawable1 = drawable2;
        rippleDrawable1 = rippleDrawable2;
        bool1 = bool2;
        if (drawable2 == null) {
          drawable1 = createItemBackgroundCompat(this.itemRippleColor);
          bool1 = bool2;
          rippleDrawable1 = rippleDrawable2;
        } 
      } 
    } 
    this.iconContainer.setPadding(0, 0, 0, 0);
    this.iconContainer.setForeground((Drawable)rippleDrawable1);
    setBackground(drawable1);
    setDefaultFocusHighlightEnabled(bool1);
  }
  
  private void setActiveIndicatorProgress(float paramFloat1, float paramFloat2) {
    this.activeIndicatorTransform.updateForProgress(paramFloat1, paramFloat2, this.activeIndicatorView);
    this.activeIndicatorProgress = paramFloat1;
  }
  
  private void setExpandedLabelGroupMargins() {
    int i = (this.icon.getLayoutParams()).width;
    boolean bool = false;
    if (i > 0) {
      i = this.iconLabelHorizontalSpacing;
    } else {
      i = 0;
    } 
    LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams)this.expandedLabelGroup.getLayoutParams();
    if (layoutParams != null) {
      boolean bool1;
      if (getLayoutDirection() == 1) {
        bool1 = i;
      } else {
        bool1 = false;
      } 
      layoutParams.rightMargin = bool1;
      if (getLayoutDirection() == 1)
        i = bool; 
      layoutParams.leftMargin = i;
    } 
  }
  
  private void setLabelPivots(TextView paramTextView) {
    paramTextView.setPivotX((paramTextView.getWidth() / 2));
    paramTextView.setPivotY(paramTextView.getBaseline());
  }
  
  private void setLayoutConfigurationIconAndLabel(View paramView1, View paramView2, float paramFloat1, float paramFloat2) {
    int i;
    int j;
    int k;
    LinearLayout linearLayout = this.contentContainer;
    if (this.itemIconGravity == 0) {
      i = (int)(this.itemPaddingTop + paramFloat2);
    } else {
      i = 0;
    } 
    setViewMarginAndGravity((View)linearLayout, i, 0, this.itemGravity);
    linearLayout = this.innerContentContainer;
    if (this.itemIconGravity == 0) {
      i = 0;
    } else {
      i = this.itemActiveIndicatorExpandedPadding.top;
    } 
    if (this.itemIconGravity == 0) {
      j = 0;
    } else {
      j = this.itemActiveIndicatorExpandedPadding.bottom;
    } 
    if (this.itemIconGravity == 0) {
      k = 17;
    } else {
      k = 8388627;
    } 
    setViewMarginAndGravity((View)linearLayout, i, j, k);
    updateViewPaddingBottom((View)this.labelGroup, this.itemPaddingBottom);
    this.currentLabelGroup.setVisibility(0);
    setViewScaleValues(paramView1, 1.0F, 1.0F, 0);
    setViewScaleValues(paramView2, paramFloat1, paramFloat1, 4);
  }
  
  private void setLayoutConfigurationIconOnly() {
    int i;
    LinearLayout linearLayout = this.contentContainer;
    int j = this.itemPaddingTop;
    if (this.itemIconGravity == 0) {
      i = 17;
    } else {
      i = this.itemGravity;
    } 
    setViewMarginAndGravity((View)linearLayout, j, j, i);
    setViewMarginAndGravity((View)this.innerContentContainer, 0, 0, 17);
    updateViewPaddingBottom((View)this.labelGroup, 0);
    this.currentLabelGroup.setVisibility(8);
  }
  
  private void setTextAppearanceForLabel(TextView paramTextView, int paramInt) {
    if (this.scaleLabelSizeWithFont) {
      TextViewCompat.setTextAppearance(paramTextView, paramInt);
    } else {
      setTextAppearanceWithoutFontScaling(paramTextView, paramInt);
    } 
  }
  
  private static void setTextAppearanceWithoutFontScaling(TextView paramTextView, int paramInt) {
    TextViewCompat.setTextAppearance(paramTextView, paramInt);
    paramInt = MaterialResources.getUnscaledTextSize(paramTextView.getContext(), paramInt, 0);
    if (paramInt != 0)
      paramTextView.setTextSize(0, paramInt); 
  }
  
  private static void setViewMarginAndGravity(View paramView, int paramInt1, int paramInt2, int paramInt3) {
    FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams)paramView.getLayoutParams();
    layoutParams.topMargin = paramInt1;
    layoutParams.bottomMargin = paramInt2;
    layoutParams.gravity = paramInt3;
    paramView.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
  }
  
  private static void setViewScaleValues(View paramView, float paramFloat1, float paramFloat2, int paramInt) {
    paramView.setScaleX(paramFloat1);
    paramView.setScaleY(paramFloat2);
    paramView.setVisibility(paramInt);
  }
  
  private void tryAttachBadgeToAnchor(View paramView) {
    if (!hasBadge())
      return; 
    if (paramView != null) {
      setClipChildren(false);
      setClipToPadding(false);
      BadgeUtils.attachBadgeDrawable(this.badgeDrawable, paramView);
    } 
  }
  
  private void tryRemoveBadgeFromAnchor(View paramView) {
    if (!hasBadge())
      return; 
    if (paramView != null) {
      setClipChildren(true);
      setClipToPadding(true);
      BadgeUtils.detachBadgeDrawable(this.badgeDrawable, paramView);
    } 
    this.badgeDrawable = null;
  }
  
  private void tryUpdateBadgeBounds(View paramView) {
    if (!hasBadge())
      return; 
    BadgeUtils.setBadgeDrawableBounds(this.badgeDrawable, paramView, null);
  }
  
  private void updateActiveIndicatorTransform() {
    if (isActiveIndicatorResizeableAndUnlabeled()) {
      this.activeIndicatorTransform = ACTIVE_INDICATOR_UNLABELED_TRANSFORM;
    } else {
      this.activeIndicatorTransform = ACTIVE_INDICATOR_LABELED_TRANSFORM;
    } 
  }
  
  private void updateActiveLabelBoldness() {
    TextView textView = this.largeLabel;
    textView.setTypeface(textView.getTypeface(), this.boldText);
    textView = this.expandedLargeLabel;
    textView.setTypeface(textView.getTypeface(), this.boldText);
  }
  
  private void updateActiveLabelTextAppearance(TextView paramTextView, int paramInt) {
    if (paramTextView == null)
      return; 
    setTextAppearanceForLabel(paramTextView, paramInt);
    calculateTextScaleFactors();
    paramTextView.setMinimumHeight(MaterialResources.getUnscaledLineHeight(paramTextView.getContext(), paramInt, 0));
    ColorStateList colorStateList = this.textColor;
    if (colorStateList != null)
      paramTextView.setTextColor(colorStateList); 
    updateActiveLabelBoldness();
  }
  
  private void updateInactiveLabelTextAppearance(TextView paramTextView, int paramInt) {
    if (paramTextView == null)
      return; 
    setTextAppearanceForLabel(paramTextView, paramInt);
    calculateTextScaleFactors();
    paramTextView.setMinimumHeight(MaterialResources.getUnscaledLineHeight(paramTextView.getContext(), paramInt, 0));
    ColorStateList colorStateList = this.textColor;
    if (colorStateList != null)
      paramTextView.setTextColor(colorStateList); 
  }
  
  private void updateItemIconGravity() {
    int j;
    int k;
    byte b;
    boolean bool1;
    boolean bool2;
    int n;
    this.badgeFixedEdge = 0;
    this.currentLabelGroup = this.labelGroup;
    int i = this.itemIconGravity;
    int m = 8;
    if (i == 1) {
      if (this.expandedLabelGroup.getParent() == null)
        addDefaultExpandedLabelGroupViews(); 
      bool1 = this.itemActiveIndicatorExpandedPadding.left;
      n = this.itemActiveIndicatorExpandedPadding.right;
      j = this.itemActiveIndicatorExpandedPadding.top;
      i = this.itemActiveIndicatorExpandedPadding.bottom;
      this.badgeFixedEdge = 1;
      bool2 = this.activeIndicatorExpandedMarginHorizontal;
      this.currentLabelGroup = this.expandedLabelGroup;
      b = 0;
      k = i;
    } else {
      bool1 = false;
      bool2 = false;
      i = bool2;
      j = i;
      k = j;
      b = 8;
      m = k;
      n = i;
    } 
    this.labelGroup.setVisibility(m);
    this.expandedLabelGroup.setVisibility(b);
    ((FrameLayout.LayoutParams)this.contentContainer.getLayoutParams()).gravity = this.itemGravity;
    FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams)this.innerContentContainer.getLayoutParams();
    layoutParams.leftMargin = bool1;
    layoutParams.rightMargin = n;
    layoutParams.topMargin = j;
    layoutParams.bottomMargin = k;
    setPadding(bool2, 0, bool2, 0);
    updateActiveIndicatorLayoutParams(getWidth());
  }
  
  private static void updateViewPaddingBottom(View paramView, int paramInt) {
    paramView.setPadding(paramView.getPaddingLeft(), paramView.getPaddingTop(), paramView.getPaddingRight(), paramInt);
  }
  
  private void updateVisibility() {
    MenuItemImpl menuItemImpl = this.itemData;
    if (menuItemImpl != null) {
      byte b;
      if (menuItemImpl.isVisible() && (this.expanded || !this.onlyShowWhenExpanded)) {
        b = 0;
      } else {
        b = 8;
      } 
      setVisibility(b);
    } 
  }
  
  void clear() {
    removeBadge();
    this.itemData = null;
    this.activeIndicatorProgress = 0.0F;
    this.initialized = false;
  }
  
  public boolean dispatchTouchEvent(MotionEvent paramMotionEvent) {
    if (this.activeIndicatorEnabled)
      this.iconContainer.dispatchTouchEvent(paramMotionEvent); 
    return super.dispatchTouchEvent(paramMotionEvent);
  }
  
  public Drawable getActiveIndicatorDrawable() {
    return this.activeIndicatorView.getBackground();
  }
  
  public BadgeDrawable getBadge() {
    return this.badgeDrawable;
  }
  
  public BaselineLayout getExpandedLabelGroup() {
    return this.expandedLabelGroup;
  }
  
  protected int getItemBackgroundResId() {
    return R.drawable.mtrl_navigation_bar_item_background;
  }
  
  public MenuItemImpl getItemData() {
    return this.itemData;
  }
  
  protected int getItemDefaultMarginResId() {
    return R.dimen.mtrl_navigation_bar_item_default_margin;
  }
  
  protected abstract int getItemLayoutResId();
  
  public int getItemPosition() {
    return this.itemPosition;
  }
  
  public BaselineLayout getLabelGroup() {
    return this.labelGroup;
  }
  
  protected int getSuggestedMinimumHeight() {
    FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams)this.contentContainer.getLayoutParams();
    return this.contentContainer.getMeasuredHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
  }
  
  protected int getSuggestedMinimumWidth() {
    if (this.itemIconGravity == 1) {
      FrameLayout.LayoutParams layoutParams1 = (FrameLayout.LayoutParams)this.innerContentContainer.getLayoutParams();
      return this.innerContentContainer.getMeasuredWidth() + layoutParams1.leftMargin + layoutParams1.rightMargin;
    } 
    LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams)this.labelGroup.getLayoutParams();
    int k = layoutParams.leftMargin;
    int i = this.labelGroup.getMeasuredWidth();
    int j = layoutParams.rightMargin;
    return Math.max(getSuggestedIconWidth(), k + i + j);
  }
  
  public void initialize(MenuItemImpl paramMenuItemImpl, int paramInt) {
    CharSequence charSequence;
    this.itemData = paramMenuItemImpl;
    setCheckable(paramMenuItemImpl.isCheckable());
    setChecked(paramMenuItemImpl.isChecked());
    setEnabled(paramMenuItemImpl.isEnabled());
    setIcon(paramMenuItemImpl.getIcon());
    setTitle(paramMenuItemImpl.getTitle());
    setId(paramMenuItemImpl.getItemId());
    if (!TextUtils.isEmpty(paramMenuItemImpl.getContentDescription()))
      setContentDescription(paramMenuItemImpl.getContentDescription()); 
    if (!TextUtils.isEmpty(paramMenuItemImpl.getTooltipText())) {
      charSequence = paramMenuItemImpl.getTooltipText();
    } else {
      charSequence = charSequence.getTitle();
    } 
    TooltipCompat.setTooltipText((View)this, charSequence);
    updateVisibility();
    this.initialized = true;
  }
  
  public boolean isExpanded() {
    return this.expanded;
  }
  
  public boolean isOnlyVisibleWhenExpanded() {
    return this.onlyShowWhenExpanded;
  }
  
  public int[] onCreateDrawableState(int paramInt) {
    int[] arrayOfInt = super.onCreateDrawableState(paramInt + 1);
    MenuItemImpl menuItemImpl = this.itemData;
    if (menuItemImpl != null && menuItemImpl.isCheckable() && this.itemData.isChecked())
      mergeDrawableStates(arrayOfInt, CHECKED_STATE_SET); 
    return arrayOfInt;
  }
  
  public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo paramAccessibilityNodeInfo) {
    super.onInitializeAccessibilityNodeInfo(paramAccessibilityNodeInfo);
    BadgeDrawable badgeDrawable = this.badgeDrawable;
    if (badgeDrawable != null && badgeDrawable.isVisible()) {
      CharSequence charSequence = this.itemData.getTitle();
      if (!TextUtils.isEmpty(this.itemData.getContentDescription()))
        charSequence = this.itemData.getContentDescription(); 
      paramAccessibilityNodeInfo.setContentDescription(charSequence + ", " + this.badgeDrawable.getContentDescription());
    } 
    AccessibilityNodeInfoCompat accessibilityNodeInfoCompat = AccessibilityNodeInfoCompat.wrap(paramAccessibilityNodeInfo);
    accessibilityNodeInfoCompat.setCollectionItemInfo(AccessibilityNodeInfoCompat.CollectionItemInfoCompat.obtain(0, 1, getItemVisiblePosition(), 1, false, isSelected()));
    if (isSelected()) {
      accessibilityNodeInfoCompat.setClickable(false);
      accessibilityNodeInfoCompat.removeAction(AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_CLICK);
    } 
    accessibilityNodeInfoCompat.setRoleDescription(getResources().getString(R.string.item_view_role_description));
  }
  
  protected void onSizeChanged(final int width, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(width, paramInt2, paramInt3, paramInt4);
    post(new Runnable() {
          final NavigationBarItemView this$0;
          
          final int val$width;
          
          public void run() {
            NavigationBarItemView.this.updateActiveIndicatorLayoutParams(width);
          }
        });
  }
  
  public boolean prefersCondensedTitle() {
    return false;
  }
  
  void removeBadge() {
    tryRemoveBadgeFromAnchor((View)this.icon);
  }
  
  public void setActiveIndicatorDrawable(Drawable paramDrawable) {
    this.activeIndicatorView.setBackground(paramDrawable);
    refreshItemBackground();
  }
  
  public void setActiveIndicatorEnabled(boolean paramBoolean) {
    byte b;
    this.activeIndicatorEnabled = paramBoolean;
    refreshItemBackground();
    View view = this.activeIndicatorView;
    if (paramBoolean) {
      b = 0;
    } else {
      b = 8;
    } 
    view.setVisibility(b);
    requestLayout();
  }
  
  public void setActiveIndicatorExpandedHeight(int paramInt) {
    this.activeIndicatorExpandedDesiredHeight = paramInt;
    updateActiveIndicatorLayoutParams(getWidth());
  }
  
  public void setActiveIndicatorExpandedMarginHorizontal(int paramInt) {
    this.activeIndicatorExpandedMarginHorizontal = paramInt;
    if (this.itemIconGravity == 1)
      setPadding(paramInt, 0, paramInt, 0); 
    updateActiveIndicatorLayoutParams(getWidth());
  }
  
  public void setActiveIndicatorExpandedPadding(Rect paramRect) {
    this.itemActiveIndicatorExpandedPadding = paramRect;
  }
  
  public void setActiveIndicatorExpandedWidth(int paramInt) {
    this.activeIndicatorExpandedDesiredWidth = paramInt;
    updateActiveIndicatorLayoutParams(getWidth());
  }
  
  public void setActiveIndicatorHeight(int paramInt) {
    this.activeIndicatorDesiredHeight = paramInt;
    updateActiveIndicatorLayoutParams(getWidth());
  }
  
  public void setActiveIndicatorLabelPadding(int paramInt) {
    if (this.activeIndicatorLabelPadding != paramInt) {
      this.activeIndicatorLabelPadding = paramInt;
      ((LinearLayout.LayoutParams)this.labelGroup.getLayoutParams()).topMargin = paramInt;
      if (this.expandedLabelGroup.getLayoutParams() != null) {
        boolean bool;
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams)this.expandedLabelGroup.getLayoutParams();
        if (getLayoutDirection() == 1) {
          bool = paramInt;
        } else {
          bool = false;
        } 
        layoutParams.rightMargin = bool;
        if (getLayoutDirection() == 1)
          paramInt = 0; 
        layoutParams.leftMargin = paramInt;
        requestLayout();
      } 
    } 
  }
  
  public void setActiveIndicatorMarginHorizontal(int paramInt) {
    this.activeIndicatorMarginHorizontal = paramInt;
    updateActiveIndicatorLayoutParams(getWidth());
  }
  
  public void setActiveIndicatorResizeable(boolean paramBoolean) {
    this.activeIndicatorResizeable = paramBoolean;
  }
  
  public void setActiveIndicatorWidth(int paramInt) {
    this.activeIndicatorDesiredWidth = paramInt;
    updateActiveIndicatorLayoutParams(getWidth());
  }
  
  void setBadge(BadgeDrawable paramBadgeDrawable) {
    if (this.badgeDrawable == paramBadgeDrawable)
      return; 
    if (hasBadge() && this.icon != null) {
      Log.w("NavigationBar", "Multiple badges shouldn't be attached to one item.");
      tryRemoveBadgeFromAnchor((View)this.icon);
    } 
    this.badgeDrawable = paramBadgeDrawable;
    paramBadgeDrawable.setBadgeFixedEdge(this.badgeFixedEdge);
    ImageView imageView = this.icon;
    if (imageView != null)
      tryAttachBadgeToAnchor((View)imageView); 
  }
  
  public void setCheckable(boolean paramBoolean) {
    refreshDrawableState();
  }
  
  public void setChecked(boolean paramBoolean) {
    setLabelPivots(this.largeLabel);
    setLabelPivots(this.smallLabel);
    setLabelPivots(this.expandedLargeLabel);
    setLabelPivots(this.expandedSmallLabel);
    if (paramBoolean) {
      f1 = 1.0F;
    } else {
      f1 = 0.0F;
    } 
    maybeAnimateActiveIndicatorToProgress(f1);
    TextView textView1 = this.largeLabel;
    TextView textView2 = this.smallLabel;
    float f3 = this.shiftAmountY;
    float f2 = this.scaleUpFactor;
    float f1 = this.scaleDownFactor;
    if (this.itemIconGravity == 1) {
      textView1 = this.expandedLargeLabel;
      textView2 = this.expandedSmallLabel;
      f3 = this.expandedLabelShiftAmountY;
      f2 = this.expandedLabelScaleUpFactor;
      f1 = this.expandedLabelScaleDownFactor;
    } 
    int i = this.labelVisibilityMode;
    if (i != -1) {
      if (i != 0) {
        if (i != 1) {
          if (i == 2)
            setLayoutConfigurationIconOnly(); 
        } else if (paramBoolean) {
          setLayoutConfigurationIconAndLabel((View)textView1, (View)textView2, f2, f3);
        } else {
          setLayoutConfigurationIconAndLabel((View)textView2, (View)textView1, f1, 0.0F);
        } 
      } else if (paramBoolean) {
        setLayoutConfigurationIconAndLabel((View)textView1, (View)textView2, f2, 0.0F);
      } else {
        setLayoutConfigurationIconOnly();
      } 
    } else if (this.isShifting) {
      if (paramBoolean) {
        setLayoutConfigurationIconAndLabel((View)textView1, (View)textView2, f2, 0.0F);
      } else {
        setLayoutConfigurationIconOnly();
      } 
    } else if (paramBoolean) {
      setLayoutConfigurationIconAndLabel((View)textView1, (View)textView2, f2, f3);
    } else {
      setLayoutConfigurationIconAndLabel((View)textView2, (View)textView1, f1, 0.0F);
    } 
    refreshDrawableState();
    setSelected(paramBoolean);
  }
  
  public void setEnabled(boolean paramBoolean) {
    super.setEnabled(paramBoolean);
    this.smallLabel.setEnabled(paramBoolean);
    this.largeLabel.setEnabled(paramBoolean);
    this.expandedSmallLabel.setEnabled(paramBoolean);
    this.expandedLargeLabel.setEnabled(paramBoolean);
    this.icon.setEnabled(paramBoolean);
  }
  
  public void setExpanded(boolean paramBoolean) {
    this.expanded = paramBoolean;
    updateVisibility();
  }
  
  public void setHorizontalTextAppearanceActive(int paramInt) {
    this.horizontalTextAppearanceActive = paramInt;
    TextView textView = this.expandedLargeLabel;
    if (paramInt == 0)
      paramInt = this.textAppearanceActive; 
    updateActiveLabelTextAppearance(textView, paramInt);
  }
  
  public void setHorizontalTextAppearanceInactive(int paramInt) {
    this.horizontalTextAppearanceInactive = paramInt;
    TextView textView = this.expandedSmallLabel;
    if (paramInt == 0)
      paramInt = this.textAppearanceInactive; 
    updateInactiveLabelTextAppearance(textView, paramInt);
  }
  
  public void setIcon(Drawable paramDrawable) {
    if (paramDrawable == this.originalIconDrawable)
      return; 
    this.originalIconDrawable = paramDrawable;
    Drawable drawable = paramDrawable;
    if (paramDrawable != null) {
      Drawable.ConstantState constantState = paramDrawable.getConstantState();
      if (constantState != null)
        paramDrawable = constantState.newDrawable(); 
      paramDrawable = DrawableCompat.wrap(paramDrawable).mutate();
      this.wrappedIconDrawable = paramDrawable;
      ColorStateList colorStateList = this.iconTint;
      drawable = paramDrawable;
      if (colorStateList != null) {
        paramDrawable.setTintList(colorStateList);
        drawable = paramDrawable;
      } 
    } 
    this.icon.setImageDrawable(drawable);
  }
  
  public void setIconLabelHorizontalSpacing(int paramInt) {
    if (this.iconLabelHorizontalSpacing != paramInt) {
      this.iconLabelHorizontalSpacing = paramInt;
      setExpandedLabelGroupMargins();
      requestLayout();
    } 
  }
  
  public void setIconSize(int paramInt) {
    LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams)this.icon.getLayoutParams();
    layoutParams.width = paramInt;
    layoutParams.height = paramInt;
    this.icon.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
    setExpandedLabelGroupMargins();
  }
  
  public void setIconTintList(ColorStateList paramColorStateList) {
    this.iconTint = paramColorStateList;
    if (this.itemData != null) {
      Drawable drawable = this.wrappedIconDrawable;
      if (drawable != null) {
        drawable.setTintList(paramColorStateList);
        this.wrappedIconDrawable.invalidateSelf();
      } 
    } 
  }
  
  public void setItemBackground(int paramInt) {
    Drawable drawable;
    if (paramInt == 0) {
      drawable = null;
    } else {
      drawable = getContext().getDrawable(paramInt);
    } 
    setItemBackground(drawable);
  }
  
  public void setItemBackground(Drawable paramDrawable) {
    Drawable drawable = paramDrawable;
    if (paramDrawable != null) {
      drawable = paramDrawable;
      if (paramDrawable.getConstantState() != null)
        drawable = paramDrawable.getConstantState().newDrawable().mutate(); 
    } 
    this.itemBackground = drawable;
    refreshItemBackground();
  }
  
  public void setItemGravity(int paramInt) {
    this.itemGravity = paramInt;
    requestLayout();
  }
  
  public void setItemIconGravity(int paramInt) {
    if (this.itemIconGravity != paramInt) {
      this.itemIconGravity = paramInt;
      updateItemIconGravity();
      refreshItemBackground();
    } 
  }
  
  public void setItemPaddingBottom(int paramInt) {
    if (this.itemPaddingBottom != paramInt) {
      this.itemPaddingBottom = paramInt;
      refreshChecked();
    } 
  }
  
  public void setItemPaddingTop(int paramInt) {
    if (this.itemPaddingTop != paramInt) {
      this.itemPaddingTop = paramInt;
      refreshChecked();
    } 
  }
  
  public void setItemPosition(int paramInt) {
    this.itemPosition = paramInt;
  }
  
  public void setItemRippleColor(ColorStateList paramColorStateList) {
    this.itemRippleColor = paramColorStateList;
    refreshItemBackground();
  }
  
  public void setLabelFontScalingEnabled(boolean paramBoolean) {
    this.scaleLabelSizeWithFont = paramBoolean;
    setTextAppearanceActive(this.textAppearanceActive);
    setTextAppearanceInactive(this.textAppearanceInactive);
    setHorizontalTextAppearanceActive(this.horizontalTextAppearanceActive);
    setHorizontalTextAppearanceInactive(this.horizontalTextAppearanceInactive);
  }
  
  public void setLabelMaxLines(int paramInt) {
    this.smallLabel.setMaxLines(paramInt);
    this.largeLabel.setMaxLines(paramInt);
    this.expandedSmallLabel.setMaxLines(paramInt);
    this.expandedLargeLabel.setMaxLines(paramInt);
    if (Build.VERSION.SDK_INT > 34) {
      this.smallLabel.setGravity(17);
      this.largeLabel.setGravity(17);
    } else if (paramInt > 1) {
      this.smallLabel.setEllipsize(null);
      this.largeLabel.setEllipsize(null);
      this.smallLabel.setGravity(17);
      this.largeLabel.setGravity(17);
    } else {
      this.smallLabel.setGravity(16);
      this.largeLabel.setGravity(16);
    } 
    requestLayout();
  }
  
  public void setLabelVisibilityMode(int paramInt) {
    if (this.labelVisibilityMode != paramInt) {
      this.labelVisibilityMode = paramInt;
      updateActiveIndicatorTransform();
      updateActiveIndicatorLayoutParams(getWidth());
      refreshChecked();
    } 
  }
  
  public void setMeasureBottomPaddingFromLabelBaseline(boolean paramBoolean) {
    this.measurePaddingFromBaseline = paramBoolean;
    this.labelGroup.setMeasurePaddingFromBaseline(paramBoolean);
    this.smallLabel.setIncludeFontPadding(paramBoolean);
    this.largeLabel.setIncludeFontPadding(paramBoolean);
    this.expandedLabelGroup.setMeasurePaddingFromBaseline(paramBoolean);
    this.expandedSmallLabel.setIncludeFontPadding(paramBoolean);
    this.expandedLargeLabel.setIncludeFontPadding(paramBoolean);
    requestLayout();
  }
  
  public void setOnlyShowWhenExpanded(boolean paramBoolean) {
    this.onlyShowWhenExpanded = paramBoolean;
    updateVisibility();
  }
  
  public void setShifting(boolean paramBoolean) {
    if (this.isShifting != paramBoolean) {
      this.isShifting = paramBoolean;
      refreshChecked();
    } 
  }
  
  public void setShortcut(boolean paramBoolean, char paramChar) {}
  
  public void setTextAppearanceActive(int paramInt) {
    this.textAppearanceActive = paramInt;
    updateActiveLabelTextAppearance(this.largeLabel, paramInt);
  }
  
  public void setTextAppearanceActiveBoldEnabled(boolean paramBoolean) {
    this.boldText = paramBoolean;
    setTextAppearanceActive(this.textAppearanceActive);
    setHorizontalTextAppearanceActive(this.horizontalTextAppearanceActive);
    updateActiveLabelBoldness();
  }
  
  public void setTextAppearanceInactive(int paramInt) {
    this.textAppearanceInactive = paramInt;
    updateInactiveLabelTextAppearance(this.smallLabel, paramInt);
  }
  
  public void setTextColor(ColorStateList paramColorStateList) {
    this.textColor = paramColorStateList;
    if (paramColorStateList != null) {
      this.smallLabel.setTextColor(paramColorStateList);
      this.largeLabel.setTextColor(paramColorStateList);
      this.expandedSmallLabel.setTextColor(paramColorStateList);
      this.expandedLargeLabel.setTextColor(paramColorStateList);
    } 
  }
  
  public void setTitle(CharSequence paramCharSequence) {
    this.smallLabel.setText(paramCharSequence);
    this.largeLabel.setText(paramCharSequence);
    this.expandedSmallLabel.setText(paramCharSequence);
    this.expandedLargeLabel.setText(paramCharSequence);
    MenuItemImpl menuItemImpl1 = this.itemData;
    if (menuItemImpl1 == null || TextUtils.isEmpty(menuItemImpl1.getContentDescription()))
      setContentDescription(paramCharSequence); 
    MenuItemImpl menuItemImpl2 = this.itemData;
    CharSequence charSequence = paramCharSequence;
    if (menuItemImpl2 != null)
      if (TextUtils.isEmpty(menuItemImpl2.getTooltipText())) {
        charSequence = paramCharSequence;
      } else {
        charSequence = this.itemData.getTooltipText();
      }  
    TooltipCompat.setTooltipText((View)this, charSequence);
  }
  
  public boolean showsIcon() {
    return true;
  }
  
  public void updateActiveIndicatorLayoutParams(int paramInt) {
    if (paramInt <= 0 && getVisibility() == 0)
      return; 
    int i = Math.min(this.activeIndicatorDesiredWidth, paramInt - this.activeIndicatorMarginHorizontal * 2);
    int j = this.activeIndicatorDesiredHeight;
    if (this.itemIconGravity == 1) {
      paramInt -= this.activeIndicatorExpandedMarginHorizontal * 2;
      i = this.activeIndicatorExpandedDesiredWidth;
      if (i != -1)
        if (i == -2) {
          paramInt = this.contentContainer.getMeasuredWidth();
        } else {
          paramInt = Math.min(i, paramInt);
        }  
      j = Math.max(this.activeIndicatorExpandedDesiredHeight, this.innerContentContainer.getMeasuredHeight());
      i = paramInt;
    } 
    FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams)this.activeIndicatorView.getLayoutParams();
    if (isActiveIndicatorResizeableAndUnlabeled())
      j = i; 
    layoutParams.height = j;
    layoutParams.width = Math.max(0, i);
    this.activeIndicatorView.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
  }
  
  private static class ActiveIndicatorTransform {
    private static final float ALPHA_FRACTION = 0.2F;
    
    private static final float SCALE_X_HIDDEN = 0.4F;
    
    private static final float SCALE_X_SHOWN = 1.0F;
    
    private ActiveIndicatorTransform() {}
    
    protected float calculateAlpha(float param1Float1, float param1Float2) {
      float f;
      int i = param1Float2 cmp 0.0F;
      if (i == 0) {
        param1Float2 = 0.8F;
      } else {
        param1Float2 = 0.0F;
      } 
      if (i == 0) {
        f = 1.0F;
      } else {
        f = 0.2F;
      } 
      return AnimationUtils.lerp(0.0F, 1.0F, param1Float2, f, param1Float1);
    }
    
    protected float calculateScaleX(float param1Float) {
      return AnimationUtils.lerp(0.4F, 1.0F, param1Float);
    }
    
    protected float calculateScaleY(float param1Float) {
      return 1.0F;
    }
    
    public void updateForProgress(float param1Float1, float param1Float2, View param1View) {
      param1View.setScaleX(calculateScaleX(param1Float1));
      param1View.setScaleY(calculateScaleY(param1Float1));
      param1View.setAlpha(calculateAlpha(param1Float1, param1Float2));
    }
  }
  
  private static class ActiveIndicatorUnlabeledTransform extends ActiveIndicatorTransform {
    private ActiveIndicatorUnlabeledTransform() {}
    
    protected float calculateScaleY(float param1Float) {
      return calculateScaleX(param1Float);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\navigation\NavigationBarItemView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */