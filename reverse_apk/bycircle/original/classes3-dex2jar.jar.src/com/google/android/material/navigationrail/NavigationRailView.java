package com.google.android.material.navigationrail;

import android.animation.TimeInterpolator;
import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.PathInterpolator;
import android.widget.FrameLayout;
import android.widget.ScrollView;
import androidx.appcompat.widget.TintTypedArray;
import androidx.core.graphics.Insets;
import androidx.core.view.WindowInsetsCompat;
import androidx.transition.ChangeBounds;
import androidx.transition.Fade;
import androidx.transition.Transition;
import androidx.transition.TransitionManager;
import androidx.transition.TransitionSet;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.navigation.NavigationBarItemView;
import com.google.android.material.navigation.NavigationBarMenuView;
import com.google.android.material.navigation.NavigationBarView;
import com.google.android.material.resources.MaterialResources;

public class NavigationRailView extends NavigationBarView {
  static final int COLLAPSED_MAX_ITEM_COUNT = 7;
  
  private static final TimeInterpolator CUBIC_BEZIER_INTERPOLATOR = (TimeInterpolator)new PathInterpolator(0.38F, 1.21F, 0.22F, 1.0F);
  
  private static final int DEFAULT_HEADER_GRAVITY = 49;
  
  static final int DEFAULT_MENU_GRAVITY = 49;
  
  private static final int EXPAND_DURATION = 500;
  
  private static final int FADE_DURATION = 100;
  
  static final int NO_ITEM_MINIMUM_HEIGHT = -1;
  
  private int collapsedIconGravity = 0;
  
  private int collapsedItemGravity = 49;
  
  private int collapsedItemMinHeight = -1;
  
  private int collapsedItemSpacing;
  
  private NavigationRailFrameLayout contentContainer;
  
  private final int contentMarginTop;
  
  private boolean expanded = false;
  
  private int expandedIconGravity;
  
  private int expandedItemGravity;
  
  private int expandedItemMinHeight;
  
  private int expandedItemSpacing;
  
  private final int headerMarginBottom;
  
  private View headerView;
  
  private final int maxExpandedWidth;
  
  private final int minExpandedWidth;
  
  private Boolean paddingBottomSystemWindowInsets = null;
  
  private Boolean paddingStartSystemWindowInsets = null;
  
  private Boolean paddingTopSystemWindowInsets = null;
  
  private final boolean scrollingEnabled;
  
  private boolean submenuDividersEnabled;
  
  public NavigationRailView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public NavigationRailView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.navigationRailStyle);
  }
  
  public NavigationRailView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    this(paramContext, paramAttributeSet, paramInt, R.style.Widget_MaterialComponents_NavigationRailView);
  }
  
  public NavigationRailView(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(paramContext, paramAttributeSet, paramInt1, paramInt2);
    paramContext = getContext();
    this.expandedItemSpacing = getContext().getResources().getDimensionPixelSize(R.dimen.m3_navigation_rail_expanded_item_spacing);
    this.expandedItemGravity = 8388627;
    this.expandedIconGravity = 1;
    TintTypedArray tintTypedArray = ThemeEnforcement.obtainTintedStyledAttributes(paramContext, paramAttributeSet, R.styleable.NavigationRailView, paramInt1, paramInt2, new int[0]);
    this.contentMarginTop = tintTypedArray.getDimensionPixelSize(R.styleable.NavigationRailView_contentMarginTop, getResources().getDimensionPixelSize(R.dimen.mtrl_navigation_rail_margin));
    this.headerMarginBottom = tintTypedArray.getDimensionPixelSize(R.styleable.NavigationRailView_headerMarginBottom, getResources().getDimensionPixelSize(R.dimen.mtrl_navigation_rail_margin));
    this.scrollingEnabled = tintTypedArray.getBoolean(R.styleable.NavigationRailView_scrollingEnabled, false);
    setSubmenuDividersEnabled(tintTypedArray.getBoolean(R.styleable.NavigationRailView_submenuDividersEnabled, false));
    addContentContainer();
    paramInt1 = tintTypedArray.getResourceId(R.styleable.NavigationRailView_headerLayout, 0);
    if (paramInt1 != 0)
      addHeaderView(paramInt1); 
    setMenuGravity(tintTypedArray.getInt(R.styleable.NavigationRailView_menuGravity, 49));
    paramInt1 = tintTypedArray.getDimensionPixelSize(R.styleable.NavigationRailView_itemMinHeight, -1);
    paramInt2 = tintTypedArray.getDimensionPixelSize(R.styleable.NavigationRailView_itemMinHeight, -1);
    if (tintTypedArray.hasValue(R.styleable.NavigationRailView_collapsedItemMinHeight))
      paramInt1 = tintTypedArray.getDimensionPixelSize(R.styleable.NavigationRailView_collapsedItemMinHeight, -1); 
    if (tintTypedArray.hasValue(R.styleable.NavigationRailView_expandedItemMinHeight))
      paramInt2 = tintTypedArray.getDimensionPixelSize(R.styleable.NavigationRailView_expandedItemMinHeight, -1); 
    setCollapsedItemMinimumHeight(paramInt1);
    setExpandedItemMinimumHeight(paramInt2);
    this.minExpandedWidth = tintTypedArray.getDimensionPixelSize(R.styleable.NavigationRailView_expandedMinWidth, paramContext.getResources().getDimensionPixelSize(R.dimen.m3_navigation_rail_min_expanded_width));
    this.maxExpandedWidth = tintTypedArray.getDimensionPixelSize(R.styleable.NavigationRailView_expandedMaxWidth, paramContext.getResources().getDimensionPixelSize(R.dimen.m3_navigation_rail_max_expanded_width));
    if (tintTypedArray.hasValue(R.styleable.NavigationRailView_paddingTopSystemWindowInsets))
      this.paddingTopSystemWindowInsets = Boolean.valueOf(tintTypedArray.getBoolean(R.styleable.NavigationRailView_paddingTopSystemWindowInsets, false)); 
    if (tintTypedArray.hasValue(R.styleable.NavigationRailView_paddingBottomSystemWindowInsets))
      this.paddingBottomSystemWindowInsets = Boolean.valueOf(tintTypedArray.getBoolean(R.styleable.NavigationRailView_paddingBottomSystemWindowInsets, false)); 
    if (tintTypedArray.hasValue(R.styleable.NavigationRailView_paddingStartSystemWindowInsets))
      this.paddingStartSystemWindowInsets = Boolean.valueOf(tintTypedArray.getBoolean(R.styleable.NavigationRailView_paddingStartSystemWindowInsets, false)); 
    paramInt1 = getResources().getDimensionPixelOffset(R.dimen.m3_navigation_rail_item_padding_top_with_large_font);
    paramInt2 = getResources().getDimensionPixelOffset(R.dimen.m3_navigation_rail_item_padding_bottom_with_large_font);
    float f2 = AnimationUtils.lerp(0.0F, 1.0F, 0.3F, 1.0F, MaterialResources.getFontScale(paramContext) - 1.0F);
    float f1 = AnimationUtils.lerp(getItemPaddingTop(), paramInt1, f2);
    f2 = AnimationUtils.lerp(getItemPaddingBottom(), paramInt2, f2);
    setItemPaddingTop(Math.round(f1));
    setItemPaddingBottom(Math.round(f2));
    setCollapsedItemSpacing(tintTypedArray.getDimensionPixelSize(R.styleable.NavigationRailView_itemSpacing, 0));
    setExpanded(tintTypedArray.getBoolean(R.styleable.NavigationRailView_expanded, false));
    tintTypedArray.recycle();
    applyWindowInsets();
  }
  
  private void addContentContainer() {
    View view = (View)getMenuView();
    NavigationRailFrameLayout navigationRailFrameLayout = new NavigationRailFrameLayout(getContext());
    this.contentContainer = navigationRailFrameLayout;
    navigationRailFrameLayout.setPaddingTop(this.contentMarginTop);
    this.contentContainer.setScrollingEnabled(this.scrollingEnabled);
    this.contentContainer.setClipChildren(false);
    this.contentContainer.setLayoutParams((ViewGroup.LayoutParams)new FrameLayout.LayoutParams(-1, -1));
    view.setLayoutParams((ViewGroup.LayoutParams)new FrameLayout.LayoutParams(-2, -2));
    this.contentContainer.addView(view);
    if (!this.scrollingEnabled) {
      addView((View)this.contentContainer);
      return;
    } 
    ScrollView scrollView = new ScrollView(getContext());
    scrollView.setVerticalScrollBarEnabled(false);
    scrollView.addView((View)this.contentContainer);
    scrollView.setLayoutParams((ViewGroup.LayoutParams)new FrameLayout.LayoutParams(-1, -1));
    addView((View)scrollView);
  }
  
  private void applyWindowInsets() {
    ViewUtils.doOnApplyWindowInsets((View)this, new ViewUtils.OnApplyWindowInsetsListener() {
          final NavigationRailView this$0;
          
          public WindowInsetsCompat onApplyWindowInsets(View param1View, WindowInsetsCompat param1WindowInsetsCompat, ViewUtils.RelativePadding param1RelativePadding) {
            Insets insets1 = param1WindowInsetsCompat.getInsets(WindowInsetsCompat.Type.systemBars());
            Insets insets2 = param1WindowInsetsCompat.getInsets(WindowInsetsCompat.Type.displayCutout());
            NavigationRailView navigationRailView = NavigationRailView.this;
            if (navigationRailView.shouldApplyWindowInsetPadding(navigationRailView.paddingTopSystemWindowInsets))
              param1RelativePadding.top += insets1.top; 
            navigationRailView = NavigationRailView.this;
            if (navigationRailView.shouldApplyWindowInsetPadding(navigationRailView.paddingBottomSystemWindowInsets))
              param1RelativePadding.bottom += insets1.bottom; 
            navigationRailView = NavigationRailView.this;
            if (navigationRailView.shouldApplyWindowInsetPadding(navigationRailView.paddingStartSystemWindowInsets))
              if (ViewUtils.isLayoutRtl(param1View)) {
                param1RelativePadding.start += Math.max(insets1.right, insets2.right);
              } else {
                param1RelativePadding.start += Math.max(insets1.left, insets2.left);
              }  
            param1RelativePadding.applyToView(param1View);
            return param1WindowInsetsCompat;
          }
        });
  }
  
  private int getMaxChildWidth() {
    int j = getNavigationRailMenuView().getChildCount();
    byte b = 0;
    int i;
    for (i = 0; b < j; i = k) {
      View view = getNavigationRailMenuView().getChildAt(b);
      int k = i;
      if (view.getVisibility() != 8) {
        k = i;
        if (!(view instanceof com.google.android.material.navigation.NavigationBarDividerView))
          k = Math.max(i, view.getMeasuredWidth()); 
      } 
      b++;
    } 
    return i;
  }
  
  private NavigationRailMenuView getNavigationRailMenuView() {
    return (NavigationRailMenuView)getMenuView();
  }
  
  private int makeExpandedWidthMeasureSpec(int paramInt1, int paramInt2) {
    int j = Math.min(this.minExpandedWidth, View.MeasureSpec.getSize(paramInt1));
    int i = paramInt1;
    if (View.MeasureSpec.getMode(paramInt1) != 1073741824) {
      paramInt2 = Math.max(paramInt2, j);
      View view = this.headerView;
      paramInt1 = paramInt2;
      if (view != null)
        paramInt1 = Math.max(paramInt2, view.getMeasuredWidth()); 
      i = View.MeasureSpec.makeMeasureSpec(Math.max(getSuggestedMinimumWidth(), Math.min(paramInt1, this.maxExpandedWidth)), 1073741824);
    } 
    return i;
  }
  
  private int makeMinWidthSpec(int paramInt) {
    int j = getSuggestedMinimumWidth();
    int i = paramInt;
    if (View.MeasureSpec.getMode(paramInt) != 1073741824) {
      i = paramInt;
      if (j > 0) {
        i = getPaddingLeft();
        int k = getPaddingRight();
        i = View.MeasureSpec.makeMeasureSpec(Math.min(View.MeasureSpec.getSize(paramInt), j + i + k), 1073741824);
      } 
    } 
    return i;
  }
  
  private void setExpanded(boolean paramBoolean) {
    if (this.expanded == paramBoolean)
      return; 
    startTransitionAnimation();
    this.expanded = paramBoolean;
    int i = this.collapsedIconGravity;
    int j = this.collapsedItemSpacing;
    int m = this.collapsedItemMinHeight;
    int k = this.collapsedItemGravity;
    if (paramBoolean) {
      i = this.expandedIconGravity;
      j = this.expandedItemSpacing;
      m = this.expandedItemMinHeight;
      k = this.expandedItemGravity;
    } 
    getNavigationRailMenuView().setItemGravity(k);
    super.setItemIconGravity(i);
    getNavigationRailMenuView().setItemSpacing(j);
    getNavigationRailMenuView().setItemMinimumHeight(m);
    getNavigationRailMenuView().setExpanded(paramBoolean);
  }
  
  private boolean shouldApplyWindowInsetPadding(Boolean paramBoolean) {
    boolean bool;
    if (paramBoolean != null) {
      bool = paramBoolean.booleanValue();
    } else {
      bool = getFitsSystemWindows();
    } 
    return bool;
  }
  
  private void startTransitionAnimation() {
    if (!isLaidOut())
      return; 
    Transition transition3 = (new ChangeBounds()).setDuration(500L).setInterpolator(CUBIC_BEZIER_INTERPOLATOR);
    Transition transition4 = (new Fade()).setDuration(100L);
    Transition transition2 = (new Fade()).setDuration(100L);
    LabelMoveTransition labelMoveTransition = new LabelMoveTransition();
    Transition transition1 = (new Fade()).setDuration(100L);
    int i = getNavigationRailMenuView().getChildCount();
    for (byte b = 0; b < i; b++) {
      View view = getNavigationRailMenuView().getChildAt(b);
      if (view instanceof NavigationBarItemView) {
        NavigationBarItemView navigationBarItemView = (NavigationBarItemView)view;
        transition3.excludeTarget((View)navigationBarItemView.getLabelGroup(), true);
        transition3.excludeTarget((View)navigationBarItemView.getExpandedLabelGroup(), true);
        if (this.expanded) {
          transition2.addTarget((View)navigationBarItemView.getExpandedLabelGroup());
          transition4.addTarget((View)navigationBarItemView.getLabelGroup());
        } else {
          transition2.addTarget((View)navigationBarItemView.getLabelGroup());
          transition4.addTarget((View)navigationBarItemView.getExpandedLabelGroup());
        } 
        labelMoveTransition.addTarget((View)navigationBarItemView.getExpandedLabelGroup());
      } 
      transition1.addTarget(view);
    } 
    TransitionSet transitionSet3 = new TransitionSet();
    transitionSet3.setOrdering(0);
    transitionSet3.addTransition(transition3).addTransition(transition4).addTransition(labelMoveTransition);
    if (!this.expanded)
      transitionSet3.addTransition(transition1); 
    TransitionSet transitionSet2 = new TransitionSet();
    transitionSet2.setOrdering(0);
    transitionSet2.addTransition(transition2);
    if (this.expanded)
      transitionSet2.addTransition(transition1); 
    TransitionSet transitionSet1 = new TransitionSet();
    transitionSet1.setOrdering(1);
    transitionSet1.addTransition((Transition)transitionSet2).addTransition((Transition)transitionSet3);
    TransitionManager.beginDelayedTransition((ViewGroup)getParent(), (Transition)transitionSet1);
  }
  
  public void addHeaderView(int paramInt) {
    addHeaderView(LayoutInflater.from(getContext()).inflate(paramInt, (ViewGroup)this, false));
  }
  
  public void addHeaderView(View paramView) {
    removeHeaderView();
    this.headerView = paramView;
    FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2);
    layoutParams.gravity = 49;
    layoutParams.bottomMargin = this.headerMarginBottom;
    this.contentContainer.addView(paramView, 0, (ViewGroup.LayoutParams)layoutParams);
  }
  
  public void collapse() {
    if (!this.expanded)
      return; 
    setExpanded(false);
    announceForAccessibility(getResources().getString(R.string.nav_rail_collapsed_a11y_label));
  }
  
  protected NavigationRailMenuView createNavigationBarMenuView(Context paramContext) {
    return new NavigationRailMenuView(paramContext);
  }
  
  public void expand() {
    if (this.expanded)
      return; 
    setExpanded(true);
    announceForAccessibility(getResources().getString(R.string.nav_rail_expanded_a11y_label));
  }
  
  public int getCollapsedItemMinimumHeight() {
    return this.collapsedItemMinHeight;
  }
  
  public int getCollapsedMaxItemCount() {
    return 7;
  }
  
  public int getExpandedItemMinimumHeight() {
    return this.expandedItemMinHeight;
  }
  
  public View getHeaderView() {
    return this.headerView;
  }
  
  public int getItemGravity() {
    return getNavigationRailMenuView().getItemGravity();
  }
  
  public int getItemIconGravity() {
    return getNavigationRailMenuView().getItemIconGravity();
  }
  
  public int getItemMinimumHeight() {
    return getNavigationRailMenuView().getItemMinimumHeight();
  }
  
  public int getItemSpacing() {
    return getNavigationRailMenuView().getItemSpacing();
  }
  
  public int getMaxItemCount() {
    return Integer.MAX_VALUE;
  }
  
  public int getMenuGravity() {
    return getNavigationRailMenuView().getMenuGravity();
  }
  
  public boolean getSubmenuDividersEnabled() {
    return this.submenuDividersEnabled;
  }
  
  public boolean isExpanded() {
    return this.expanded;
  }
  
  protected boolean isSubMenuSupported() {
    return true;
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    int i = makeMinWidthSpec(paramInt1);
    if (this.expanded) {
      measureChild((View)getNavigationRailMenuView(), paramInt1, paramInt2);
      View view = this.headerView;
      if (view != null)
        measureChild(view, paramInt1, paramInt2); 
      paramInt1 = makeExpandedWidthMeasureSpec(paramInt1, getMaxChildWidth());
      i = paramInt1;
      if (getItemActiveIndicatorExpandedWidth() == -1) {
        getNavigationRailMenuView().updateActiveIndicator(View.MeasureSpec.getSize(paramInt1));
        i = paramInt1;
      } 
    } 
    super.onMeasure(i, paramInt2);
    if (this.contentContainer.getMeasuredHeight() < getMeasuredHeight())
      measureChild((View)this.contentContainer, i, View.MeasureSpec.makeMeasureSpec(getMeasuredHeight(), 1073741824)); 
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    super.onTouchEvent(paramMotionEvent);
    return true;
  }
  
  public void removeHeaderView() {
    View view = this.headerView;
    if (view != null) {
      this.contentContainer.removeView(view);
      this.headerView = null;
    } 
  }
  
  public void setCollapsedItemMinimumHeight(int paramInt) {
    this.collapsedItemMinHeight = paramInt;
    if (!this.expanded)
      ((NavigationRailMenuView)getMenuView()).setItemMinimumHeight(paramInt); 
  }
  
  public void setCollapsedItemSpacing(int paramInt) {
    this.collapsedItemSpacing = paramInt;
    if (!this.expanded)
      getNavigationRailMenuView().setItemSpacing(paramInt); 
  }
  
  public void setExpandedItemMinimumHeight(int paramInt) {
    this.expandedItemMinHeight = paramInt;
    if (this.expanded)
      ((NavigationRailMenuView)getMenuView()).setItemMinimumHeight(paramInt); 
  }
  
  public void setItemGravity(int paramInt) {
    this.collapsedItemGravity = paramInt;
    this.expandedItemGravity = paramInt;
    super.setItemGravity(paramInt);
  }
  
  public void setItemIconGravity(int paramInt) {
    this.collapsedIconGravity = paramInt;
    this.expandedIconGravity = paramInt;
    super.setItemIconGravity(paramInt);
  }
  
  public void setItemMinimumHeight(int paramInt) {
    this.collapsedItemMinHeight = paramInt;
    this.expandedItemMinHeight = paramInt;
    ((NavigationRailMenuView)getMenuView()).setItemMinimumHeight(paramInt);
  }
  
  public void setItemSpacing(int paramInt) {
    this.collapsedItemSpacing = paramInt;
    this.expandedItemSpacing = paramInt;
    getNavigationRailMenuView().setItemSpacing(paramInt);
  }
  
  public void setMenuGravity(int paramInt) {
    getNavigationRailMenuView().setMenuGravity(paramInt);
  }
  
  public void setSubmenuDividersEnabled(boolean paramBoolean) {
    if (this.submenuDividersEnabled == paramBoolean)
      return; 
    this.submenuDividersEnabled = paramBoolean;
    getNavigationRailMenuView().setSubmenuDividersEnabled(paramBoolean);
  }
  
  public boolean shouldAddMenuView() {
    return true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\navigationrail\NavigationRailView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */