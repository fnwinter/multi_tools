package com.google.android.material.tabs;

import android.animation.Animator;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.database.DataSetObserver;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.text.Layout;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.R;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.core.util.Pools;
import androidx.core.view.PointerIconCompat;
import androidx.core.view.ViewCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import androidx.core.widget.TextViewCompat;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import androidx.viewpager.widget.ViewPager.DecorView;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.badge.BadgeDrawable;
import com.google.android.material.badge.BadgeUtils;
import com.google.android.material.drawable.DrawableUtils;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.motion.MotionUtils;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.ripple.RippleUtils;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.MaterialShapeUtils;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;

@DecorView
public class TabLayout extends HorizontalScrollView {
  private static final int ANIMATION_DURATION = 300;
  
  static final int DEFAULT_GAP_TEXT_ICON = 8;
  
  private static final int DEFAULT_HEIGHT = 48;
  
  private static final int DEFAULT_HEIGHT_WITH_TEXT_ICON = 72;
  
  private static final int DEF_STYLE_RES = R.style.Widget_Design_TabLayout;
  
  static final int FIXED_WRAP_GUTTER_MIN = 16;
  
  public static final int GRAVITY_CENTER = 1;
  
  public static final int GRAVITY_FILL = 0;
  
  public static final int GRAVITY_START = 2;
  
  public static final int INDICATOR_ANIMATION_MODE_ELASTIC = 1;
  
  public static final int INDICATOR_ANIMATION_MODE_FADE = 2;
  
  public static final int INDICATOR_ANIMATION_MODE_LINEAR = 0;
  
  public static final int INDICATOR_GRAVITY_BOTTOM = 0;
  
  public static final int INDICATOR_GRAVITY_CENTER = 1;
  
  public static final int INDICATOR_GRAVITY_STRETCH = 3;
  
  public static final int INDICATOR_GRAVITY_TOP = 2;
  
  private static final int INVALID_WIDTH = -1;
  
  private static final String LOG_TAG = "TabLayout";
  
  public static final int MODE_AUTO = 2;
  
  public static final int MODE_FIXED = 1;
  
  public static final int MODE_SCROLLABLE = 0;
  
  private static final int SELECTED_INDICATOR_HEIGHT_DEFAULT = -1;
  
  public static final int TAB_LABEL_VISIBILITY_LABELED = 1;
  
  public static final int TAB_LABEL_VISIBILITY_UNLABELED = 0;
  
  private static final int TAB_MIN_WIDTH_MARGIN = 56;
  
  private static final Pools.Pool<Tab> tabPool = (Pools.Pool<Tab>)new Pools.SynchronizedPool(16);
  
  private AdapterChangeListener adapterChangeListener;
  
  private int contentInsetStart;
  
  private BaseOnTabSelectedListener currentVpSelectedListener;
  
  private final int defaultTabTextAppearance;
  
  int indicatorPosition = -1;
  
  boolean inlineLabel;
  
  int mode;
  
  private TabLayoutOnPageChangeListener pageChangeListener;
  
  private PagerAdapter pagerAdapter;
  
  private DataSetObserver pagerAdapterObserver;
  
  private final int requestedTabMaxWidth;
  
  private final int requestedTabMinWidth;
  
  private ValueAnimator scrollAnimator;
  
  private final int scrollableTabMinWidth;
  
  private BaseOnTabSelectedListener selectedListener;
  
  private final ArrayList<BaseOnTabSelectedListener> selectedListeners = new ArrayList<>();
  
  private Tab selectedTab;
  
  private int selectedTabTextAppearance = -1;
  
  float selectedTabTextSize;
  
  private boolean setupViewPagerImplicitly;
  
  final SlidingTabIndicator slidingTabIndicator;
  
  final int tabBackgroundResId;
  
  int tabGravity;
  
  ColorStateList tabIconTint;
  
  PorterDuff.Mode tabIconTintMode;
  
  int tabIndicatorAnimationDuration;
  
  int tabIndicatorAnimationMode;
  
  boolean tabIndicatorFullWidth;
  
  int tabIndicatorGravity;
  
  int tabIndicatorHeight = -1;
  
  private TabIndicatorInterpolator tabIndicatorInterpolator;
  
  private final TimeInterpolator tabIndicatorTimeInterpolator;
  
  int tabMaxWidth = Integer.MAX_VALUE;
  
  int tabPaddingBottom;
  
  int tabPaddingEnd;
  
  int tabPaddingStart;
  
  int tabPaddingTop;
  
  ColorStateList tabRippleColorStateList;
  
  Drawable tabSelectedIndicator;
  
  private int tabSelectedIndicatorColor = 0;
  
  private final int tabTextAppearance;
  
  ColorStateList tabTextColors;
  
  float tabTextMultiLineSize;
  
  float tabTextSize;
  
  private final Pools.Pool<TabView> tabViewPool = (Pools.Pool<TabView>)new Pools.SimplePool(12);
  
  private final ArrayList<Tab> tabs = new ArrayList<>();
  
  boolean unboundedRipple;
  
  ViewPager viewPager;
  
  private int viewPagerScrollState;
  
  public TabLayout(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public TabLayout(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.tabStyle);
  }
  
  public TabLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, i), paramAttributeSet, paramInt);
    paramContext = getContext();
    setHorizontalScrollBarEnabled(false);
    SlidingTabIndicator slidingTabIndicator = new SlidingTabIndicator(paramContext);
    this.slidingTabIndicator = slidingTabIndicator;
    super.addView((View)slidingTabIndicator, 0, (ViewGroup.LayoutParams)new FrameLayout.LayoutParams(-2, -1));
    TypedArray typedArray1 = ThemeEnforcement.obtainStyledAttributes(paramContext, paramAttributeSet, R.styleable.TabLayout, paramInt, i, new int[] { R.styleable.TabLayout_tabTextAppearance });
    ColorStateList colorStateList = DrawableUtils.getColorStateListOrNull(getBackground());
    if (colorStateList != null) {
      MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable();
      materialShapeDrawable.setFillColor(colorStateList);
      materialShapeDrawable.initializeElevationOverlay(paramContext);
      materialShapeDrawable.setElevation(getElevation());
      setBackground((Drawable)materialShapeDrawable);
    } 
    setSelectedTabIndicator(MaterialResources.getDrawable(paramContext, typedArray1, R.styleable.TabLayout_tabIndicator));
    setSelectedTabIndicatorColor(typedArray1.getColor(R.styleable.TabLayout_tabIndicatorColor, 0));
    slidingTabIndicator.setSelectedIndicatorHeight(typedArray1.getDimensionPixelSize(R.styleable.TabLayout_tabIndicatorHeight, -1));
    setSelectedTabIndicatorGravity(typedArray1.getInt(R.styleable.TabLayout_tabIndicatorGravity, 0));
    setTabIndicatorAnimationMode(typedArray1.getInt(R.styleable.TabLayout_tabIndicatorAnimationMode, 0));
    setTabIndicatorFullWidth(typedArray1.getBoolean(R.styleable.TabLayout_tabIndicatorFullWidth, true));
    paramInt = typedArray1.getDimensionPixelSize(R.styleable.TabLayout_tabPadding, 0);
    this.tabPaddingBottom = paramInt;
    this.tabPaddingEnd = paramInt;
    this.tabPaddingTop = paramInt;
    this.tabPaddingStart = paramInt;
    this.tabPaddingStart = typedArray1.getDimensionPixelSize(R.styleable.TabLayout_tabPaddingStart, this.tabPaddingStart);
    this.tabPaddingTop = typedArray1.getDimensionPixelSize(R.styleable.TabLayout_tabPaddingTop, this.tabPaddingTop);
    this.tabPaddingEnd = typedArray1.getDimensionPixelSize(R.styleable.TabLayout_tabPaddingEnd, this.tabPaddingEnd);
    this.tabPaddingBottom = typedArray1.getDimensionPixelSize(R.styleable.TabLayout_tabPaddingBottom, this.tabPaddingBottom);
    if (ThemeEnforcement.isMaterial3Theme(paramContext)) {
      this.defaultTabTextAppearance = R.attr.textAppearanceTitleSmall;
    } else {
      this.defaultTabTextAppearance = R.attr.textAppearanceButton;
    } 
    paramInt = typedArray1.getResourceId(R.styleable.TabLayout_tabTextAppearance, R.style.TextAppearance_Design_Tab);
    this.tabTextAppearance = paramInt;
    TypedArray typedArray2 = paramContext.obtainStyledAttributes(paramInt, R.styleable.TextAppearance);
    try {
      this.tabTextSize = typedArray2.getDimensionPixelSize(R.styleable.TextAppearance_android_textSize, 0);
      this.tabTextColors = MaterialResources.getColorStateList(paramContext, typedArray2, R.styleable.TextAppearance_android_textColor);
      typedArray2.recycle();
      if (typedArray1.hasValue(R.styleable.TabLayout_tabSelectedTextAppearance))
        this.selectedTabTextAppearance = typedArray1.getResourceId(R.styleable.TabLayout_tabSelectedTextAppearance, paramInt); 
      paramInt = this.selectedTabTextAppearance;
      if (paramInt != -1) {
        typedArray2 = paramContext.obtainStyledAttributes(paramInt, R.styleable.TextAppearance);
        try {
          this.selectedTabTextSize = typedArray2.getDimensionPixelSize(R.styleable.TextAppearance_android_textSize, (int)this.tabTextSize);
          ColorStateList colorStateList1 = MaterialResources.getColorStateList(paramContext, typedArray2, R.styleable.TextAppearance_android_textColor);
          if (colorStateList1 != null) {
            i = this.tabTextColors.getDefaultColor();
            paramInt = colorStateList1.getDefaultColor();
            this.tabTextColors = createColorStateList(i, colorStateList1.getColorForState(new int[] { 16842913 }, paramInt));
          } 
        } finally {
          typedArray2.recycle();
        } 
      } 
      if (typedArray1.hasValue(R.styleable.TabLayout_tabTextColor))
        this.tabTextColors = MaterialResources.getColorStateList(paramContext, typedArray1, R.styleable.TabLayout_tabTextColor); 
      if (typedArray1.hasValue(R.styleable.TabLayout_tabSelectedTextColor)) {
        paramInt = typedArray1.getColor(R.styleable.TabLayout_tabSelectedTextColor, 0);
        this.tabTextColors = createColorStateList(this.tabTextColors.getDefaultColor(), paramInt);
      } 
      this.tabIconTint = MaterialResources.getColorStateList(paramContext, typedArray1, R.styleable.TabLayout_tabIconTint);
      this.tabIconTintMode = ViewUtils.parseTintMode(typedArray1.getInt(R.styleable.TabLayout_tabIconTintMode, -1), null);
      this.tabRippleColorStateList = MaterialResources.getColorStateList(paramContext, typedArray1, R.styleable.TabLayout_tabRippleColor);
      this.tabIndicatorAnimationDuration = typedArray1.getInt(R.styleable.TabLayout_tabIndicatorAnimationDuration, 300);
      this.tabIndicatorTimeInterpolator = MotionUtils.resolveThemeInterpolator(paramContext, R.attr.motionEasingEmphasizedInterpolator, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR);
      this.requestedTabMinWidth = typedArray1.getDimensionPixelSize(R.styleable.TabLayout_tabMinWidth, -1);
      this.requestedTabMaxWidth = typedArray1.getDimensionPixelSize(R.styleable.TabLayout_tabMaxWidth, -1);
      this.tabBackgroundResId = typedArray1.getResourceId(R.styleable.TabLayout_tabBackground, 0);
      this.contentInsetStart = typedArray1.getDimensionPixelSize(R.styleable.TabLayout_tabContentStart, 0);
      this.mode = typedArray1.getInt(R.styleable.TabLayout_tabMode, 1);
      this.tabGravity = typedArray1.getInt(R.styleable.TabLayout_tabGravity, 0);
      this.inlineLabel = typedArray1.getBoolean(R.styleable.TabLayout_tabInlineLabel, false);
      this.unboundedRipple = typedArray1.getBoolean(R.styleable.TabLayout_tabUnboundedRipple, false);
      typedArray1.recycle();
      Resources resources = getResources();
      this.tabTextMultiLineSize = resources.getDimensionPixelSize(R.dimen.design_tab_text_size_2line);
      this.scrollableTabMinWidth = resources.getDimensionPixelSize(R.dimen.design_tab_scrollable_min_width);
      return;
    } finally {
      typedArray2.recycle();
    } 
  }
  
  private void addTabFromItemView(TabItem paramTabItem) {
    Tab tab = newTab();
    if (paramTabItem.text != null)
      tab.setText(paramTabItem.text); 
    if (paramTabItem.icon != null)
      tab.setIcon(paramTabItem.icon); 
    if (paramTabItem.customLayout != 0)
      tab.setCustomView(paramTabItem.customLayout); 
    if (!TextUtils.isEmpty(paramTabItem.getContentDescription()))
      tab.setContentDescription(paramTabItem.getContentDescription()); 
    addTab(tab);
  }
  
  private void addTabView(Tab paramTab) {
    TabView tabView = paramTab.view;
    tabView.setSelected(false);
    tabView.setActivated(false);
    this.slidingTabIndicator.addView((View)tabView, paramTab.getPosition(), (ViewGroup.LayoutParams)createLayoutParamsForTabs());
  }
  
  private void addViewInternal(View paramView) {
    if (paramView instanceof TabItem) {
      addTabFromItemView((TabItem)paramView);
      return;
    } 
    throw new IllegalArgumentException("Only TabItem instances can be added to TabLayout");
  }
  
  private void animateToTab(int paramInt) {
    if (paramInt == -1)
      return; 
    if (getWindowToken() == null || !isLaidOut() || this.slidingTabIndicator.childrenNeedLayout()) {
      setScrollPosition(paramInt, 0.0F, true);
      return;
    } 
    int i = getScrollX();
    int j = calculateScrollXForTab(paramInt, 0.0F);
    if (i != j) {
      ensureScrollAnimator();
      this.scrollAnimator.setIntValues(new int[] { i, j });
      this.scrollAnimator.start();
    } 
    this.slidingTabIndicator.animateIndicatorToPosition(paramInt, this.tabIndicatorAnimationDuration);
  }
  
  private void applyGravityForModeScrollable(int paramInt) {
    if (paramInt != 0) {
      if (paramInt != 1) {
        if (paramInt != 2)
          return; 
      } else {
        this.slidingTabIndicator.setGravity(1);
        return;
      } 
    } else {
      Log.w("TabLayout", "MODE_SCROLLABLE + GRAVITY_FILL is not supported, GRAVITY_START will be used instead");
    } 
    this.slidingTabIndicator.setGravity(8388611);
  }
  
  private void applyModeAndGravity() {
    int i = this.mode;
    if (i == 0 || i == 2) {
      i = Math.max(0, this.contentInsetStart - this.tabPaddingStart);
    } else {
      i = 0;
    } 
    this.slidingTabIndicator.setPaddingRelative(i, 0, 0, 0);
    i = this.mode;
    if (i != 0) {
      if (i == 1 || i == 2) {
        if (this.tabGravity == 2)
          Log.w("TabLayout", "GRAVITY_START is not supported with the current tab mode, GRAVITY_CENTER will be used instead"); 
        this.slidingTabIndicator.setGravity(1);
      } 
    } else {
      applyGravityForModeScrollable(this.tabGravity);
    } 
    updateTabViews(true);
  }
  
  private int calculateScrollXForTab(int paramInt, float paramFloat) {
    int j = this.mode;
    int i = 0;
    if (j == 0 || j == 2) {
      View view1;
      View view2 = this.slidingTabIndicator.getChildAt(paramInt);
      if (view2 == null)
        return 0; 
      if (++paramInt < this.slidingTabIndicator.getChildCount()) {
        view1 = this.slidingTabIndicator.getChildAt(paramInt);
      } else {
        view1 = null;
      } 
      j = view2.getWidth();
      paramInt = i;
      if (view1 != null)
        paramInt = view1.getWidth(); 
      i = view2.getLeft() + j / 2 - getWidth() / 2;
      paramInt = (int)((j + paramInt) * 0.5F * paramFloat);
      if (getLayoutDirection() == 0) {
        paramInt = i + paramInt;
      } else {
        paramInt = i - paramInt;
      } 
      return paramInt;
    } 
    return 0;
  }
  
  private void configureTab(Tab paramTab, int paramInt) {
    paramTab.setPosition(paramInt);
    this.tabs.add(paramInt, paramTab);
    int j = this.tabs.size();
    paramInt++;
    int i = -1;
    while (paramInt < j) {
      if (((Tab)this.tabs.get(paramInt)).getPosition() == this.indicatorPosition)
        i = paramInt; 
      ((Tab)this.tabs.get(paramInt)).setPosition(paramInt);
      paramInt++;
    } 
    this.indicatorPosition = i;
  }
  
  private static ColorStateList createColorStateList(int paramInt1, int paramInt2) {
    return new ColorStateList(new int[][] { SELECTED_STATE_SET, EMPTY_STATE_SET }, new int[] { paramInt2, paramInt1 });
  }
  
  private LinearLayout.LayoutParams createLayoutParamsForTabs() {
    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -1);
    updateTabViewLayoutParams(layoutParams);
    return layoutParams;
  }
  
  private TabView createTabView(Tab paramTab) {
    TabView tabView;
    Pools.Pool<TabView> pool1 = this.tabViewPool;
    if (pool1 != null) {
      TabView tabView1 = (TabView)pool1.acquire();
    } else {
      pool1 = null;
    } 
    Pools.Pool<TabView> pool2 = pool1;
    if (pool1 == null)
      tabView = new TabView(getContext()); 
    tabView.setTab(paramTab);
    tabView.setFocusable(true);
    tabView.setMinimumWidth(getTabMinWidth());
    if (TextUtils.isEmpty(paramTab.contentDesc)) {
      tabView.setContentDescription(paramTab.text);
    } else {
      tabView.setContentDescription(paramTab.contentDesc);
    } 
    return tabView;
  }
  
  private void dispatchTabReselected(Tab paramTab) {
    for (int i = this.selectedListeners.size() - 1; i >= 0; i--)
      ((BaseOnTabSelectedListener<Tab>)this.selectedListeners.get(i)).onTabReselected(paramTab); 
  }
  
  private void dispatchTabSelected(Tab paramTab) {
    for (int i = this.selectedListeners.size() - 1; i >= 0; i--)
      ((BaseOnTabSelectedListener<Tab>)this.selectedListeners.get(i)).onTabSelected(paramTab); 
  }
  
  private void dispatchTabUnselected(Tab paramTab) {
    for (int i = this.selectedListeners.size() - 1; i >= 0; i--)
      ((BaseOnTabSelectedListener<Tab>)this.selectedListeners.get(i)).onTabUnselected(paramTab); 
  }
  
  private void ensureScrollAnimator() {
    if (this.scrollAnimator == null) {
      ValueAnimator valueAnimator = new ValueAnimator();
      this.scrollAnimator = valueAnimator;
      valueAnimator.setInterpolator(this.tabIndicatorTimeInterpolator);
      this.scrollAnimator.setDuration(this.tabIndicatorAnimationDuration);
      this.scrollAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final TabLayout this$0;
            
            public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
              TabLayout.this.scrollTo(((Integer)param1ValueAnimator.getAnimatedValue()).intValue(), 0);
            }
          });
    } 
  }
  
  private int getDefaultHeight() {
    int i = this.tabs.size();
    byte b = 0;
    while (true) {
      if (b < i) {
        Tab tab = this.tabs.get(b);
        if (tab != null && tab.getIcon() != null && !TextUtils.isEmpty(tab.getText())) {
          if (!this.inlineLabel) {
            b = 72;
            break;
          } 
        } else {
          b++;
          continue;
        } 
      } 
      b = 48;
      break;
    } 
    return b;
  }
  
  private int getTabMinWidth() {
    null = this.requestedTabMinWidth;
    if (null != -1)
      return null; 
    null = this.mode;
    return (null == 0 || null == 2) ? this.scrollableTabMinWidth : 0;
  }
  
  private int getTabScrollRange() {
    return Math.max(0, this.slidingTabIndicator.getWidth() - getWidth() - getPaddingLeft() - getPaddingRight());
  }
  
  private boolean isScrollingEnabled() {
    return (getTabMode() == 0 || getTabMode() == 2);
  }
  
  private void removeTabViewAt(int paramInt) {
    TabView tabView = (TabView)this.slidingTabIndicator.getChildAt(paramInt);
    this.slidingTabIndicator.removeViewAt(paramInt);
    if (tabView != null) {
      tabView.reset();
      this.tabViewPool.release(tabView);
    } 
    requestLayout();
  }
  
  private void setSelectedTabView(int paramInt) {
    int i = this.slidingTabIndicator.getChildCount();
    if (paramInt < i)
      for (byte b = 0; b < i; b++) {
        View view = this.slidingTabIndicator.getChildAt(b);
        boolean bool1 = true;
        boolean bool2 = true;
        if ((b == paramInt && !view.isSelected()) || (b != paramInt && view.isSelected())) {
          boolean bool;
          if (b == paramInt) {
            bool = true;
          } else {
            bool = false;
          } 
          view.setSelected(bool);
          if (b == paramInt) {
            bool = bool2;
          } else {
            bool = false;
          } 
          view.setActivated(bool);
          if (view instanceof TabView)
            ((TabView)view).updateTab(); 
        } else {
          boolean bool;
          if (b == paramInt) {
            bool = true;
          } else {
            bool = false;
          } 
          view.setSelected(bool);
          if (b == paramInt) {
            bool = bool1;
          } else {
            bool = false;
          } 
          view.setActivated(bool);
        } 
      }  
  }
  
  private void setupWithViewPager(ViewPager paramViewPager, boolean paramBoolean1, boolean paramBoolean2) {
    ViewPager viewPager = this.viewPager;
    if (viewPager != null) {
      TabLayoutOnPageChangeListener tabLayoutOnPageChangeListener = this.pageChangeListener;
      if (tabLayoutOnPageChangeListener != null)
        viewPager.removeOnPageChangeListener(tabLayoutOnPageChangeListener); 
      AdapterChangeListener adapterChangeListener = this.adapterChangeListener;
      if (adapterChangeListener != null)
        this.viewPager.removeOnAdapterChangeListener(adapterChangeListener); 
    } 
    BaseOnTabSelectedListener baseOnTabSelectedListener = this.currentVpSelectedListener;
    if (baseOnTabSelectedListener != null) {
      removeOnTabSelectedListener(baseOnTabSelectedListener);
      this.currentVpSelectedListener = null;
    } 
    if (paramViewPager != null) {
      this.viewPager = paramViewPager;
      if (this.pageChangeListener == null)
        this.pageChangeListener = new TabLayoutOnPageChangeListener(this); 
      this.pageChangeListener.reset();
      paramViewPager.addOnPageChangeListener(this.pageChangeListener);
      baseOnTabSelectedListener = new ViewPagerOnTabSelectedListener(paramViewPager);
      this.currentVpSelectedListener = baseOnTabSelectedListener;
      addOnTabSelectedListener(baseOnTabSelectedListener);
      PagerAdapter pagerAdapter = paramViewPager.getAdapter();
      if (pagerAdapter != null)
        setPagerAdapter(pagerAdapter, paramBoolean1); 
      if (this.adapterChangeListener == null)
        this.adapterChangeListener = new AdapterChangeListener(); 
      this.adapterChangeListener.setAutoRefresh(paramBoolean1);
      paramViewPager.addOnAdapterChangeListener(this.adapterChangeListener);
      setScrollPosition(paramViewPager.getCurrentItem(), 0.0F, true);
    } else {
      this.viewPager = null;
      setPagerAdapter((PagerAdapter)null, false);
    } 
    this.setupViewPagerImplicitly = paramBoolean2;
  }
  
  private void updateAllTabs() {
    int i = this.tabs.size();
    for (byte b = 0; b < i; b++)
      ((Tab)this.tabs.get(b)).updateView(); 
  }
  
  private void updateTabViewLayoutParams(LinearLayout.LayoutParams paramLayoutParams) {
    if (this.mode == 1 && this.tabGravity == 0) {
      paramLayoutParams.width = 0;
      paramLayoutParams.weight = 1.0F;
    } else {
      paramLayoutParams.width = -2;
      paramLayoutParams.weight = 0.0F;
    } 
  }
  
  @Deprecated
  public void addOnTabSelectedListener(BaseOnTabSelectedListener paramBaseOnTabSelectedListener) {
    if (!this.selectedListeners.contains(paramBaseOnTabSelectedListener))
      this.selectedListeners.add(paramBaseOnTabSelectedListener); 
  }
  
  public void addOnTabSelectedListener(OnTabSelectedListener paramOnTabSelectedListener) {
    addOnTabSelectedListener(paramOnTabSelectedListener);
  }
  
  public void addTab(Tab paramTab) {
    addTab(paramTab, this.tabs.isEmpty());
  }
  
  public void addTab(Tab paramTab, int paramInt) {
    addTab(paramTab, paramInt, this.tabs.isEmpty());
  }
  
  public void addTab(Tab paramTab, int paramInt, boolean paramBoolean) {
    if (paramTab.parent == this) {
      configureTab(paramTab, paramInt);
      addTabView(paramTab);
      if (paramBoolean)
        paramTab.select(); 
      return;
    } 
    throw new IllegalArgumentException("Tab belongs to a different TabLayout.");
  }
  
  public void addTab(Tab paramTab, boolean paramBoolean) {
    addTab(paramTab, this.tabs.size(), paramBoolean);
  }
  
  public void addView(View paramView) {
    addViewInternal(paramView);
  }
  
  public void addView(View paramView, int paramInt) {
    addViewInternal(paramView);
  }
  
  public void addView(View paramView, int paramInt, ViewGroup.LayoutParams paramLayoutParams) {
    addViewInternal(paramView);
  }
  
  public void addView(View paramView, ViewGroup.LayoutParams paramLayoutParams) {
    addViewInternal(paramView);
  }
  
  public void clearOnTabSelectedListeners() {
    this.selectedListeners.clear();
  }
  
  protected Tab createTabFromPool() {
    Tab tab2 = (Tab)tabPool.acquire();
    Tab tab1 = tab2;
    if (tab2 == null)
      tab1 = new Tab(); 
    return tab1;
  }
  
  public FrameLayout.LayoutParams generateLayoutParams(AttributeSet paramAttributeSet) {
    return generateDefaultLayoutParams();
  }
  
  public int getSelectedTabPosition() {
    byte b;
    Tab tab = this.selectedTab;
    if (tab != null) {
      b = tab.getPosition();
    } else {
      b = -1;
    } 
    return b;
  }
  
  public Tab getTabAt(int paramInt) {
    return (paramInt < 0 || paramInt >= getTabCount()) ? null : this.tabs.get(paramInt);
  }
  
  public int getTabCount() {
    return this.tabs.size();
  }
  
  public int getTabGravity() {
    return this.tabGravity;
  }
  
  public ColorStateList getTabIconTint() {
    return this.tabIconTint;
  }
  
  public int getTabIndicatorAnimationMode() {
    return this.tabIndicatorAnimationMode;
  }
  
  public int getTabIndicatorGravity() {
    return this.tabIndicatorGravity;
  }
  
  int getTabMaxWidth() {
    return this.tabMaxWidth;
  }
  
  public int getTabMode() {
    return this.mode;
  }
  
  public ColorStateList getTabRippleColor() {
    return this.tabRippleColorStateList;
  }
  
  public Drawable getTabSelectedIndicator() {
    return this.tabSelectedIndicator;
  }
  
  public ColorStateList getTabTextColors() {
    return this.tabTextColors;
  }
  
  public boolean hasUnboundedRipple() {
    return this.unboundedRipple;
  }
  
  public boolean isInlineLabel() {
    return this.inlineLabel;
  }
  
  public boolean isTabIndicatorFullWidth() {
    return this.tabIndicatorFullWidth;
  }
  
  public Tab newTab() {
    Tab tab = createTabFromPool();
    tab.parent = this;
    tab.view = createTabView(tab);
    if (tab.id != -1)
      tab.view.setId(tab.id); 
    return tab;
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    MaterialShapeUtils.setParentAbsoluteElevation((View)this);
    if (this.viewPager == null) {
      ViewParent viewParent = getParent();
      if (viewParent instanceof ViewPager)
        setupWithViewPager((ViewPager)viewParent, true, true); 
    } 
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
    if (this.setupViewPagerImplicitly) {
      setupWithViewPager((ViewPager)null);
      this.setupViewPagerImplicitly = false;
    } 
  }
  
  protected void onDraw(Canvas paramCanvas) {
    for (byte b = 0; b < this.slidingTabIndicator.getChildCount(); b++) {
      View view = this.slidingTabIndicator.getChildAt(b);
      if (view instanceof TabView)
        ((TabView)view).drawBackground(paramCanvas); 
    } 
    super.onDraw(paramCanvas);
  }
  
  public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo paramAccessibilityNodeInfo) {
    super.onInitializeAccessibilityNodeInfo(paramAccessibilityNodeInfo);
    AccessibilityNodeInfoCompat.wrap(paramAccessibilityNodeInfo).setCollectionInfo(AccessibilityNodeInfoCompat.CollectionInfoCompat.obtain(1, getTabCount(), false, 1));
  }
  
  public boolean onInterceptTouchEvent(MotionEvent paramMotionEvent) {
    boolean bool;
    if (isScrollingEnabled() && super.onInterceptTouchEvent(paramMotionEvent)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    int j = Math.round(ViewUtils.dpToPx(getContext(), getDefaultHeight()));
    int i = View.MeasureSpec.getMode(paramInt2);
    if (i != Integer.MIN_VALUE) {
      if (i != 0) {
        i = paramInt2;
      } else {
        i = View.MeasureSpec.makeMeasureSpec(j + getPaddingTop() + getPaddingBottom(), 1073741824);
      } 
    } else {
      i = paramInt2;
      if (getChildCount() == 1) {
        i = paramInt2;
        if (View.MeasureSpec.getSize(paramInt2) >= j) {
          getChildAt(0).setMinimumHeight(j);
          i = paramInt2;
        } 
      } 
    } 
    j = View.MeasureSpec.getSize(paramInt1);
    if (View.MeasureSpec.getMode(paramInt1) != 0) {
      paramInt2 = this.requestedTabMaxWidth;
      if (paramInt2 <= 0)
        paramInt2 = (int)(j - ViewUtils.dpToPx(getContext(), 56)); 
      this.tabMaxWidth = paramInt2;
    } 
    super.onMeasure(paramInt1, i);
    if (getChildCount() == 1) {
      View view = getChildAt(0);
      paramInt1 = this.mode;
      if (paramInt1 != 0)
        if (paramInt1 != 1) {
          if (paramInt1 != 2)
            return; 
        } else {
          if (view.getMeasuredWidth() != getMeasuredWidth()) {
            paramInt1 = getChildMeasureSpec(i, getPaddingTop() + getPaddingBottom(), (view.getLayoutParams()).height);
            view.measure(View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 1073741824), paramInt1);
            return;
          } 
          return;
        }  
      if (view.getMeasuredWidth() < getMeasuredWidth()) {
        paramInt1 = getChildMeasureSpec(i, getPaddingTop() + getPaddingBottom(), (view.getLayoutParams()).height);
        view.measure(View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 1073741824), paramInt1);
        return;
      } 
    } 
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    return (paramMotionEvent.getActionMasked() == 8 && !isScrollingEnabled()) ? false : super.onTouchEvent(paramMotionEvent);
  }
  
  void populateFromPagerAdapter() {
    removeAllTabs();
    PagerAdapter pagerAdapter = this.pagerAdapter;
    if (pagerAdapter != null) {
      int j = pagerAdapter.getCount();
      int i;
      for (i = 0; i < j; i++)
        addTab(newTab().setText(this.pagerAdapter.getPageTitle(i)), false); 
      ViewPager viewPager = this.viewPager;
      if (viewPager != null && j > 0) {
        i = viewPager.getCurrentItem();
        if (i != getSelectedTabPosition() && i < getTabCount())
          selectTab(getTabAt(i)); 
      } 
    } 
  }
  
  protected boolean releaseFromTabPool(Tab paramTab) {
    return tabPool.release(paramTab);
  }
  
  public void removeAllTabs() {
    for (int i = this.slidingTabIndicator.getChildCount() - 1; i >= 0; i--)
      removeTabViewAt(i); 
    Iterator<Tab> iterator = this.tabs.iterator();
    while (iterator.hasNext()) {
      Tab tab = iterator.next();
      iterator.remove();
      tab.reset();
      releaseFromTabPool(tab);
    } 
    this.selectedTab = null;
  }
  
  @Deprecated
  public void removeOnTabSelectedListener(BaseOnTabSelectedListener paramBaseOnTabSelectedListener) {
    this.selectedListeners.remove(paramBaseOnTabSelectedListener);
  }
  
  public void removeOnTabSelectedListener(OnTabSelectedListener paramOnTabSelectedListener) {
    removeOnTabSelectedListener(paramOnTabSelectedListener);
  }
  
  public void removeTab(Tab paramTab) {
    if (paramTab.parent == this) {
      removeTabAt(paramTab.getPosition());
      return;
    } 
    throw new IllegalArgumentException("Tab does not belong to this TabLayout.");
  }
  
  public void removeTabAt(int paramInt) {
    int j;
    Tab tab = this.selectedTab;
    if (tab != null) {
      j = tab.getPosition();
    } else {
      j = 0;
    } 
    removeTabViewAt(paramInt);
    tab = this.tabs.remove(paramInt);
    if (tab != null) {
      tab.reset();
      releaseFromTabPool(tab);
    } 
    int m = this.tabs.size();
    int k = -1;
    for (int i = paramInt; i < m; i++) {
      if (((Tab)this.tabs.get(i)).getPosition() == this.indicatorPosition)
        k = i; 
      ((Tab)this.tabs.get(i)).setPosition(i);
    } 
    this.indicatorPosition = k;
    if (j == paramInt) {
      if (this.tabs.isEmpty()) {
        tab = null;
      } else {
        tab = this.tabs.get(Math.max(0, paramInt - 1));
      } 
      selectTab(tab);
    } 
  }
  
  public void selectTab(Tab paramTab) {
    selectTab(paramTab, true);
  }
  
  public void selectTab(Tab paramTab, boolean paramBoolean) {
    Tab tab = this.selectedTab;
    if (tab == paramTab) {
      if (tab != null) {
        dispatchTabReselected(paramTab);
        animateToTab(paramTab.getPosition());
      } 
    } else {
      byte b;
      if (paramTab != null) {
        b = paramTab.getPosition();
      } else {
        b = -1;
      } 
      if (paramBoolean) {
        if ((tab == null || tab.getPosition() == -1) && b != -1) {
          setScrollPosition(b, 0.0F, true);
        } else {
          animateToTab(b);
        } 
        if (b != -1)
          setSelectedTabView(b); 
      } 
      this.selectedTab = paramTab;
      if (tab != null && tab.parent != null)
        dispatchTabUnselected(tab); 
      if (paramTab != null)
        dispatchTabSelected(paramTab); 
    } 
  }
  
  public void setElevation(float paramFloat) {
    super.setElevation(paramFloat);
    MaterialShapeUtils.setElevation((View)this, paramFloat);
  }
  
  public void setInlineLabel(boolean paramBoolean) {
    if (this.inlineLabel != paramBoolean) {
      this.inlineLabel = paramBoolean;
      for (byte b = 0; b < this.slidingTabIndicator.getChildCount(); b++) {
        View view = this.slidingTabIndicator.getChildAt(b);
        if (view instanceof TabView)
          ((TabView)view).updateOrientation(); 
      } 
      applyModeAndGravity();
    } 
  }
  
  public void setInlineLabelResource(int paramInt) {
    setInlineLabel(getResources().getBoolean(paramInt));
  }
  
  @Deprecated
  public void setOnTabSelectedListener(BaseOnTabSelectedListener paramBaseOnTabSelectedListener) {
    BaseOnTabSelectedListener baseOnTabSelectedListener = this.selectedListener;
    if (baseOnTabSelectedListener != null)
      removeOnTabSelectedListener(baseOnTabSelectedListener); 
    this.selectedListener = paramBaseOnTabSelectedListener;
    if (paramBaseOnTabSelectedListener != null)
      addOnTabSelectedListener(paramBaseOnTabSelectedListener); 
  }
  
  @Deprecated
  public void setOnTabSelectedListener(OnTabSelectedListener paramOnTabSelectedListener) {
    setOnTabSelectedListener(paramOnTabSelectedListener);
  }
  
  void setPagerAdapter(PagerAdapter paramPagerAdapter, boolean paramBoolean) {
    PagerAdapter pagerAdapter = this.pagerAdapter;
    if (pagerAdapter != null) {
      DataSetObserver dataSetObserver = this.pagerAdapterObserver;
      if (dataSetObserver != null)
        pagerAdapter.unregisterDataSetObserver(dataSetObserver); 
    } 
    this.pagerAdapter = paramPagerAdapter;
    if (paramBoolean && paramPagerAdapter != null) {
      if (this.pagerAdapterObserver == null)
        this.pagerAdapterObserver = new PagerAdapterObserver(); 
      paramPagerAdapter.registerDataSetObserver(this.pagerAdapterObserver);
    } 
    populateFromPagerAdapter();
  }
  
  void setScrollAnimatorListener(Animator.AnimatorListener paramAnimatorListener) {
    ensureScrollAnimator();
    this.scrollAnimator.addListener(paramAnimatorListener);
  }
  
  public void setScrollPosition(int paramInt, float paramFloat, boolean paramBoolean) {
    setScrollPosition(paramInt, paramFloat, paramBoolean, true);
  }
  
  public void setScrollPosition(int paramInt, float paramFloat, boolean paramBoolean1, boolean paramBoolean2) {
    setScrollPosition(paramInt, paramFloat, paramBoolean1, paramBoolean2, true);
  }
  
  void setScrollPosition(int paramInt, float paramFloat, boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3) {
    int i = Math.round(paramInt + paramFloat);
    if (i >= 0 && i < this.slidingTabIndicator.getChildCount()) {
      int j;
      if (paramBoolean2)
        this.slidingTabIndicator.setIndicatorPositionFromTabPosition(paramInt, paramFloat); 
      ValueAnimator valueAnimator = this.scrollAnimator;
      if (valueAnimator != null && valueAnimator.isRunning())
        this.scrollAnimator.cancel(); 
      int k = calculateScrollXForTab(paramInt, paramFloat);
      int m = getScrollX();
      if ((paramInt < getSelectedTabPosition() && k >= m) || (paramInt > getSelectedTabPosition() && k <= m) || paramInt == getSelectedTabPosition()) {
        j = 1;
      } else {
        j = 0;
      } 
      if (getLayoutDirection() == 1)
        if ((paramInt < getSelectedTabPosition() && k <= m) || (paramInt > getSelectedTabPosition() && k >= m) || paramInt == getSelectedTabPosition()) {
          j = 1;
        } else {
          j = 0;
        }  
      if (j || this.viewPagerScrollState == 1 || paramBoolean3) {
        j = k;
        if (paramInt < 0)
          j = 0; 
        scrollTo(j, 0);
      } 
      if (paramBoolean1)
        setSelectedTabView(i); 
    } 
  }
  
  public void setSelectedTabIndicator(int paramInt) {
    if (paramInt != 0) {
      setSelectedTabIndicator(AppCompatResources.getDrawable(getContext(), paramInt));
    } else {
      setSelectedTabIndicator((Drawable)null);
    } 
  }
  
  public void setSelectedTabIndicator(Drawable paramDrawable) {
    GradientDrawable gradientDrawable;
    Drawable drawable = paramDrawable;
    if (paramDrawable == null)
      gradientDrawable = new GradientDrawable(); 
    paramDrawable = DrawableCompat.wrap((Drawable)gradientDrawable).mutate();
    this.tabSelectedIndicator = paramDrawable;
    DrawableUtils.setTint(paramDrawable, this.tabSelectedIndicatorColor);
    int j = this.tabIndicatorHeight;
    int i = j;
    if (j == -1)
      i = this.tabSelectedIndicator.getIntrinsicHeight(); 
    this.slidingTabIndicator.setSelectedIndicatorHeight(i);
  }
  
  public void setSelectedTabIndicatorColor(int paramInt) {
    this.tabSelectedIndicatorColor = paramInt;
    DrawableUtils.setTint(this.tabSelectedIndicator, paramInt);
    updateTabViews(false);
  }
  
  public void setSelectedTabIndicatorGravity(int paramInt) {
    if (this.tabIndicatorGravity != paramInt) {
      this.tabIndicatorGravity = paramInt;
      this.slidingTabIndicator.postInvalidateOnAnimation();
    } 
  }
  
  @Deprecated
  public void setSelectedTabIndicatorHeight(int paramInt) {
    this.tabIndicatorHeight = paramInt;
    this.slidingTabIndicator.setSelectedIndicatorHeight(paramInt);
  }
  
  public void setTabGravity(int paramInt) {
    if (this.tabGravity != paramInt) {
      this.tabGravity = paramInt;
      applyModeAndGravity();
    } 
  }
  
  public void setTabIconTint(ColorStateList paramColorStateList) {
    if (this.tabIconTint != paramColorStateList) {
      this.tabIconTint = paramColorStateList;
      updateAllTabs();
    } 
  }
  
  public void setTabIconTintResource(int paramInt) {
    setTabIconTint(AppCompatResources.getColorStateList(getContext(), paramInt));
  }
  
  public void setTabIndicatorAnimationMode(int paramInt) {
    this.tabIndicatorAnimationMode = paramInt;
    if (paramInt != 0) {
      if (paramInt != 1) {
        if (paramInt == 2) {
          this.tabIndicatorInterpolator = new FadeTabIndicatorInterpolator();
        } else {
          throw new IllegalArgumentException(paramInt + " is not a valid TabIndicatorAnimationMode");
        } 
      } else {
        this.tabIndicatorInterpolator = new ElasticTabIndicatorInterpolator();
      } 
    } else {
      this.tabIndicatorInterpolator = new TabIndicatorInterpolator();
    } 
  }
  
  public void setTabIndicatorFullWidth(boolean paramBoolean) {
    this.tabIndicatorFullWidth = paramBoolean;
    this.slidingTabIndicator.jumpIndicatorToSelectedPosition();
    this.slidingTabIndicator.postInvalidateOnAnimation();
  }
  
  public void setTabMode(int paramInt) {
    if (paramInt != this.mode) {
      this.mode = paramInt;
      applyModeAndGravity();
    } 
  }
  
  public void setTabRippleColor(ColorStateList paramColorStateList) {
    if (this.tabRippleColorStateList != paramColorStateList) {
      this.tabRippleColorStateList = paramColorStateList;
      for (byte b = 0; b < this.slidingTabIndicator.getChildCount(); b++) {
        View view = this.slidingTabIndicator.getChildAt(b);
        if (view instanceof TabView)
          ((TabView)view).updateBackgroundDrawable(getContext()); 
      } 
    } 
  }
  
  public void setTabRippleColorResource(int paramInt) {
    setTabRippleColor(AppCompatResources.getColorStateList(getContext(), paramInt));
  }
  
  public void setTabTextColors(int paramInt1, int paramInt2) {
    setTabTextColors(createColorStateList(paramInt1, paramInt2));
  }
  
  public void setTabTextColors(ColorStateList paramColorStateList) {
    if (this.tabTextColors != paramColorStateList) {
      this.tabTextColors = paramColorStateList;
      updateAllTabs();
    } 
  }
  
  @Deprecated
  public void setTabsFromPagerAdapter(PagerAdapter paramPagerAdapter) {
    setPagerAdapter(paramPagerAdapter, false);
  }
  
  public void setUnboundedRipple(boolean paramBoolean) {
    if (this.unboundedRipple != paramBoolean) {
      this.unboundedRipple = paramBoolean;
      for (byte b = 0; b < this.slidingTabIndicator.getChildCount(); b++) {
        View view = this.slidingTabIndicator.getChildAt(b);
        if (view instanceof TabView)
          ((TabView)view).updateBackgroundDrawable(getContext()); 
      } 
    } 
  }
  
  public void setUnboundedRippleResource(int paramInt) {
    setUnboundedRipple(getResources().getBoolean(paramInt));
  }
  
  public void setupWithViewPager(ViewPager paramViewPager) {
    setupWithViewPager(paramViewPager, true);
  }
  
  public void setupWithViewPager(ViewPager paramViewPager, boolean paramBoolean) {
    setupWithViewPager(paramViewPager, paramBoolean, false);
  }
  
  public boolean shouldDelayChildPressedState() {
    boolean bool;
    if (getTabScrollRange() > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  void updateTabViews(boolean paramBoolean) {
    for (byte b = 0; b < this.slidingTabIndicator.getChildCount(); b++) {
      View view = this.slidingTabIndicator.getChildAt(b);
      view.setMinimumWidth(getTabMinWidth());
      updateTabViewLayoutParams((LinearLayout.LayoutParams)view.getLayoutParams());
      if (paramBoolean)
        view.requestLayout(); 
    } 
  }
  
  void updateViewPagerScrollState(int paramInt) {
    this.viewPagerScrollState = paramInt;
  }
  
  private class AdapterChangeListener implements ViewPager.OnAdapterChangeListener {
    private boolean autoRefresh;
    
    final TabLayout this$0;
    
    public void onAdapterChanged(ViewPager param1ViewPager, PagerAdapter param1PagerAdapter1, PagerAdapter param1PagerAdapter2) {
      if (TabLayout.this.viewPager == param1ViewPager)
        TabLayout.this.setPagerAdapter(param1PagerAdapter2, this.autoRefresh); 
    }
    
    void setAutoRefresh(boolean param1Boolean) {
      this.autoRefresh = param1Boolean;
    }
  }
  
  @Deprecated
  public static interface BaseOnTabSelectedListener<T extends Tab> {
    void onTabReselected(T param1T);
    
    void onTabSelected(T param1T);
    
    void onTabUnselected(T param1T);
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface LabelVisibility {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface Mode {}
  
  public static interface OnTabSelectedListener extends BaseOnTabSelectedListener<Tab> {}
  
  private class PagerAdapterObserver extends DataSetObserver {
    final TabLayout this$0;
    
    public void onChanged() {
      TabLayout.this.populateFromPagerAdapter();
    }
    
    public void onInvalidated() {
      TabLayout.this.populateFromPagerAdapter();
    }
  }
  
  class SlidingTabIndicator extends LinearLayout {
    ValueAnimator indicatorAnimator;
    
    private int layoutDirection = -1;
    
    final TabLayout this$0;
    
    SlidingTabIndicator(Context param1Context) {
      super(param1Context);
      setWillNotDraw(false);
    }
    
    private void jumpIndicatorToIndicatorPosition() {
      if (TabLayout.this.indicatorPosition == -1) {
        TabLayout tabLayout = TabLayout.this;
        tabLayout.indicatorPosition = tabLayout.getSelectedTabPosition();
      } 
      jumpIndicatorToPosition(TabLayout.this.indicatorPosition);
    }
    
    private void jumpIndicatorToPosition(int param1Int) {
      if (TabLayout.this.viewPagerScrollState != 0 && ((TabLayout.this.getTabSelectedIndicator().getBounds()).left != -1 || (TabLayout.this.getTabSelectedIndicator().getBounds()).right != -1))
        return; 
      View view = getChildAt(param1Int);
      TabIndicatorInterpolator tabIndicatorInterpolator = TabLayout.this.tabIndicatorInterpolator;
      TabLayout tabLayout = TabLayout.this;
      tabIndicatorInterpolator.setIndicatorBoundsForTab(tabLayout, view, tabLayout.tabSelectedIndicator);
      TabLayout.this.indicatorPosition = param1Int;
    }
    
    private void jumpIndicatorToSelectedPosition() {
      jumpIndicatorToPosition(TabLayout.this.getSelectedTabPosition());
    }
    
    private void tweenIndicatorPosition(View param1View1, View param1View2, float param1Float) {
      if (param1View1 != null && param1View1.getWidth() > 0) {
        TabIndicatorInterpolator tabIndicatorInterpolator = TabLayout.this.tabIndicatorInterpolator;
        TabLayout tabLayout = TabLayout.this;
        tabIndicatorInterpolator.updateIndicatorForOffset(tabLayout, param1View1, param1View2, param1Float, tabLayout.tabSelectedIndicator);
      } else {
        TabLayout.this.tabSelectedIndicator.setBounds(-1, (TabLayout.this.tabSelectedIndicator.getBounds()).top, -1, (TabLayout.this.tabSelectedIndicator.getBounds()).bottom);
      } 
      postInvalidateOnAnimation();
    }
    
    private void updateOrRecreateIndicatorAnimation(boolean param1Boolean, int param1Int1, int param1Int2) {
      if (TabLayout.this.indicatorPosition == param1Int1)
        return; 
      final View currentView = getChildAt(TabLayout.this.getSelectedTabPosition());
      final View targetView = getChildAt(param1Int1);
      if (view2 == null) {
        jumpIndicatorToSelectedPosition();
        return;
      } 
      TabLayout.this.indicatorPosition = param1Int1;
      ValueAnimator.AnimatorUpdateListener animatorUpdateListener = new ValueAnimator.AnimatorUpdateListener() {
          final TabLayout.SlidingTabIndicator this$1;
          
          final View val$currentView;
          
          final View val$targetView;
          
          public void onAnimationUpdate(ValueAnimator param2ValueAnimator) {
            TabLayout.SlidingTabIndicator.this.tweenIndicatorPosition(currentView, targetView, param2ValueAnimator.getAnimatedFraction());
          }
        };
      if (param1Boolean) {
        ValueAnimator valueAnimator = new ValueAnimator();
        this.indicatorAnimator = valueAnimator;
        valueAnimator.setInterpolator(TabLayout.this.tabIndicatorTimeInterpolator);
        valueAnimator.setDuration(param1Int2);
        valueAnimator.setFloatValues(new float[] { 0.0F, 1.0F });
        valueAnimator.addUpdateListener(animatorUpdateListener);
        valueAnimator.start();
      } else {
        this.indicatorAnimator.removeAllUpdateListeners();
        this.indicatorAnimator.addUpdateListener(animatorUpdateListener);
      } 
    }
    
    void animateIndicatorToPosition(int param1Int1, int param1Int2) {
      ValueAnimator valueAnimator = this.indicatorAnimator;
      if (valueAnimator != null && valueAnimator.isRunning() && TabLayout.this.indicatorPosition != param1Int1)
        this.indicatorAnimator.cancel(); 
      updateOrRecreateIndicatorAnimation(true, param1Int1, param1Int2);
    }
    
    boolean childrenNeedLayout() {
      int i = getChildCount();
      for (byte b = 0; b < i; b++) {
        if (getChildAt(b).getWidth() <= 0)
          return true; 
      } 
      return false;
    }
    
    public void draw(Canvas param1Canvas) {
      int j = TabLayout.this.tabSelectedIndicator.getBounds().height();
      int i = j;
      if (j < 0)
        i = TabLayout.this.tabSelectedIndicator.getIntrinsicHeight(); 
      int k = TabLayout.this.tabIndicatorGravity;
      if (k != 0) {
        if (k != 1) {
          boolean bool = false;
          j = bool;
          if (k != 2)
            if (k != 3) {
              i = 0;
              j = bool;
            } else {
              i = getHeight();
              j = bool;
            }  
        } else {
          j = (getHeight() - i) / 2;
          i = (getHeight() + i) / 2;
        } 
      } else {
        j = getHeight() - i;
        i = getHeight();
      } 
      if (TabLayout.this.tabSelectedIndicator.getBounds().width() > 0) {
        Rect rect = TabLayout.this.tabSelectedIndicator.getBounds();
        TabLayout.this.tabSelectedIndicator.setBounds(rect.left, j, rect.right, i);
        TabLayout.this.tabSelectedIndicator.draw(param1Canvas);
      } 
      super.draw(param1Canvas);
    }
    
    protected void onLayout(boolean param1Boolean, int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
      super.onLayout(param1Boolean, param1Int1, param1Int2, param1Int3, param1Int4);
      ValueAnimator valueAnimator = this.indicatorAnimator;
      if (valueAnimator != null && valueAnimator.isRunning()) {
        updateOrRecreateIndicatorAnimation(false, TabLayout.this.getSelectedTabPosition(), -1);
      } else {
        jumpIndicatorToIndicatorPosition();
      } 
    }
    
    protected void onMeasure(int param1Int1, int param1Int2) {
      super.onMeasure(param1Int1, param1Int2);
      if (View.MeasureSpec.getMode(param1Int1) != 1073741824)
        return; 
      int i = TabLayout.this.tabGravity;
      boolean bool = true;
      if (i == 1 || TabLayout.this.mode == 2) {
        int k = getChildCount();
        boolean bool1 = false;
        byte b = 0;
        int j;
        for (j = 0; b < k; j = i) {
          View view = getChildAt(b);
          i = j;
          if (view.getVisibility() == 0)
            i = Math.max(j, view.getMeasuredWidth()); 
          b++;
        } 
        if (j <= 0)
          return; 
        i = (int)ViewUtils.dpToPx(getContext(), 16);
        if (j * k <= getMeasuredWidth() - i * 2) {
          i = 0;
          for (b = bool1; b < k; b++) {
            LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams)getChildAt(b).getLayoutParams();
            if (layoutParams.width != j || layoutParams.weight != 0.0F) {
              layoutParams.width = j;
              layoutParams.weight = 0.0F;
              i = 1;
            } 
          } 
        } else {
          TabLayout.this.tabGravity = 0;
          TabLayout.this.updateTabViews(false);
          i = bool;
        } 
        if (i != 0)
          super.onMeasure(param1Int1, param1Int2); 
      } 
    }
    
    public void onRtlPropertiesChanged(int param1Int) {
      super.onRtlPropertiesChanged(param1Int);
    }
    
    void setIndicatorPositionFromTabPosition(int param1Int, float param1Float) {
      TabLayout.this.indicatorPosition = Math.round(param1Int + param1Float);
      ValueAnimator valueAnimator = this.indicatorAnimator;
      if (valueAnimator != null && valueAnimator.isRunning())
        this.indicatorAnimator.cancel(); 
      tweenIndicatorPosition(getChildAt(param1Int), getChildAt(param1Int + 1), param1Float);
    }
    
    void setSelectedIndicatorHeight(int param1Int) {
      Rect rect = TabLayout.this.tabSelectedIndicator.getBounds();
      TabLayout.this.tabSelectedIndicator.setBounds(rect.left, 0, rect.right, param1Int);
      requestLayout();
    }
  }
  
  class null implements ValueAnimator.AnimatorUpdateListener {
    final TabLayout.SlidingTabIndicator this$1;
    
    final View val$currentView;
    
    final View val$targetView;
    
    public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
      this.this$1.tweenIndicatorPosition(currentView, targetView, param1ValueAnimator.getAnimatedFraction());
    }
  }
  
  public static class Tab {
    public static final int INVALID_POSITION = -1;
    
    private CharSequence contentDesc;
    
    private View customView;
    
    private Drawable icon;
    
    private int id = -1;
    
    private int labelVisibilityMode = 1;
    
    public TabLayout parent;
    
    private int position = -1;
    
    private Object tag;
    
    private CharSequence text;
    
    public TabLayout.TabView view;
    
    public BadgeDrawable getBadge() {
      return this.view.getBadge();
    }
    
    public CharSequence getContentDescription() {
      CharSequence charSequence;
      TabLayout.TabView tabView = this.view;
      if (tabView == null) {
        tabView = null;
      } else {
        charSequence = tabView.getContentDescription();
      } 
      return charSequence;
    }
    
    public View getCustomView() {
      return this.customView;
    }
    
    public Drawable getIcon() {
      return this.icon;
    }
    
    public int getId() {
      return this.id;
    }
    
    public BadgeDrawable getOrCreateBadge() {
      return this.view.getOrCreateBadge();
    }
    
    public int getPosition() {
      return this.position;
    }
    
    public int getTabLabelVisibility() {
      return this.labelVisibilityMode;
    }
    
    public Object getTag() {
      return this.tag;
    }
    
    public CharSequence getText() {
      return this.text;
    }
    
    public boolean isSelected() {
      TabLayout tabLayout = this.parent;
      if (tabLayout != null) {
        boolean bool;
        int i = tabLayout.getSelectedTabPosition();
        if (i != -1 && i == this.position) {
          bool = true;
        } else {
          bool = false;
        } 
        return bool;
      } 
      throw new IllegalArgumentException("Tab not attached to a TabLayout");
    }
    
    public void removeBadge() {
      this.view.removeBadge();
    }
    
    void reset() {
      this.parent = null;
      this.view = null;
      this.tag = null;
      this.icon = null;
      this.id = -1;
      this.text = null;
      this.contentDesc = null;
      this.position = -1;
      this.customView = null;
    }
    
    public void select() {
      TabLayout tabLayout = this.parent;
      if (tabLayout != null) {
        tabLayout.selectTab(this);
        return;
      } 
      throw new IllegalArgumentException("Tab not attached to a TabLayout");
    }
    
    public Tab setContentDescription(int param1Int) {
      TabLayout tabLayout = this.parent;
      if (tabLayout != null)
        return setContentDescription(tabLayout.getResources().getText(param1Int)); 
      throw new IllegalArgumentException("Tab not attached to a TabLayout");
    }
    
    public Tab setContentDescription(CharSequence param1CharSequence) {
      this.contentDesc = param1CharSequence;
      updateView();
      return this;
    }
    
    public Tab setCustomView(int param1Int) {
      return setCustomView(LayoutInflater.from(this.view.getContext()).inflate(param1Int, (ViewGroup)this.view, false));
    }
    
    public Tab setCustomView(View param1View) {
      this.customView = param1View;
      updateView();
      return this;
    }
    
    public Tab setIcon(int param1Int) {
      TabLayout tabLayout = this.parent;
      if (tabLayout != null)
        return setIcon(AppCompatResources.getDrawable(tabLayout.getContext(), param1Int)); 
      throw new IllegalArgumentException("Tab not attached to a TabLayout");
    }
    
    public Tab setIcon(Drawable param1Drawable) {
      this.icon = param1Drawable;
      if (this.parent.tabGravity == 1 || this.parent.mode == 2)
        this.parent.updateTabViews(true); 
      updateView();
      return this;
    }
    
    public Tab setId(int param1Int) {
      this.id = param1Int;
      TabLayout.TabView tabView = this.view;
      if (tabView != null)
        tabView.setId(param1Int); 
      return this;
    }
    
    void setPosition(int param1Int) {
      this.position = param1Int;
    }
    
    public Tab setTabLabelVisibility(int param1Int) {
      this.labelVisibilityMode = param1Int;
      if (this.parent.tabGravity == 1 || this.parent.mode == 2)
        this.parent.updateTabViews(true); 
      updateView();
      return this;
    }
    
    public Tab setTag(Object param1Object) {
      this.tag = param1Object;
      return this;
    }
    
    public Tab setText(int param1Int) {
      TabLayout tabLayout = this.parent;
      if (tabLayout != null)
        return setText(tabLayout.getResources().getText(param1Int)); 
      throw new IllegalArgumentException("Tab not attached to a TabLayout");
    }
    
    public Tab setText(CharSequence param1CharSequence) {
      if (TextUtils.isEmpty(this.contentDesc) && !TextUtils.isEmpty(param1CharSequence))
        this.view.setContentDescription(param1CharSequence); 
      this.text = param1CharSequence;
      updateView();
      return this;
    }
    
    void updateView() {
      TabLayout.TabView tabView = this.view;
      if (tabView != null)
        tabView.update(); 
    }
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface TabGravity {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface TabIndicatorAnimationMode {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface TabIndicatorGravity {}
  
  public static class TabLayoutOnPageChangeListener implements ViewPager.OnPageChangeListener {
    private int previousScrollState;
    
    private int scrollState;
    
    private final WeakReference<TabLayout> tabLayoutRef;
    
    public TabLayoutOnPageChangeListener(TabLayout param1TabLayout) {
      this.tabLayoutRef = new WeakReference<>(param1TabLayout);
    }
    
    public void onPageScrollStateChanged(int param1Int) {
      this.previousScrollState = this.scrollState;
      this.scrollState = param1Int;
      TabLayout tabLayout = this.tabLayoutRef.get();
      if (tabLayout != null)
        tabLayout.updateViewPagerScrollState(this.scrollState); 
    }
    
    public void onPageScrolled(int param1Int1, float param1Float, int param1Int2) {
      TabLayout tabLayout = this.tabLayoutRef.get();
      if (tabLayout != null) {
        boolean bool1;
        boolean bool2;
        param1Int2 = this.scrollState;
        if (param1Int2 != 2 || this.previousScrollState == 1) {
          bool1 = true;
        } else {
          bool1 = false;
        } 
        if (param1Int2 != 2 || this.previousScrollState != 0) {
          bool2 = true;
        } else {
          bool2 = false;
        } 
        tabLayout.setScrollPosition(param1Int1, param1Float, bool1, bool2, false);
      } 
    }
    
    public void onPageSelected(int param1Int) {
      TabLayout tabLayout = this.tabLayoutRef.get();
      if (tabLayout != null && tabLayout.getSelectedTabPosition() != param1Int && param1Int < tabLayout.getTabCount()) {
        boolean bool;
        int i = this.scrollState;
        if (i == 0 || (i == 2 && this.previousScrollState == 0)) {
          bool = true;
        } else {
          bool = false;
        } 
        tabLayout.selectTab(tabLayout.getTabAt(param1Int), bool);
      } 
    }
    
    void reset() {
      this.scrollState = 0;
      this.previousScrollState = 0;
    }
  }
  
  public final class TabView extends LinearLayout {
    private View badgeAnchorView;
    
    private BadgeDrawable badgeDrawable;
    
    private Drawable baseBackgroundDrawable;
    
    private ImageView customIconView;
    
    private TextView customTextView;
    
    private View customView;
    
    private int defaultMaxLines = 2;
    
    private ImageView iconView;
    
    private TabLayout.Tab tab;
    
    private TextView textView;
    
    final TabLayout this$0;
    
    public TabView(Context param1Context) {
      super(param1Context);
      updateBackgroundDrawable(param1Context);
      setPaddingRelative(TabLayout.this.tabPaddingStart, TabLayout.this.tabPaddingTop, TabLayout.this.tabPaddingEnd, TabLayout.this.tabPaddingBottom);
      setGravity(17);
      setOrientation(TabLayout.this.inlineLabel ^ true);
      setClickable(true);
      ViewCompat.setPointerIcon((View)this, PointerIconCompat.getSystemIcon(getContext(), 1002));
    }
    
    private void addOnLayoutChangeListener(final View view) {
      if (view == null)
        return; 
      view.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
            final TabLayout.TabView this$1;
            
            final View val$view;
            
            public void onLayoutChange(View param2View, int param2Int1, int param2Int2, int param2Int3, int param2Int4, int param2Int5, int param2Int6, int param2Int7, int param2Int8) {
              if (view.getVisibility() == 0)
                TabLayout.TabView.this.tryUpdateBadgeDrawableBounds(view); 
            }
          });
    }
    
    private float approximateLineWidth(Layout param1Layout, int param1Int, float param1Float) {
      return param1Layout.getLineWidth(param1Int) * param1Float / param1Layout.getPaint().getTextSize();
    }
    
    private void clipViewToPaddingForBadge(boolean param1Boolean) {
      setClipChildren(param1Boolean);
      setClipToPadding(param1Boolean);
      ViewGroup viewGroup = (ViewGroup)getParent();
      if (viewGroup != null) {
        viewGroup.setClipChildren(param1Boolean);
        viewGroup.setClipToPadding(param1Boolean);
      } 
    }
    
    private void drawBackground(Canvas param1Canvas) {
      Drawable drawable = this.baseBackgroundDrawable;
      if (drawable != null) {
        drawable.setBounds(getLeft(), getTop(), getRight(), getBottom());
        this.baseBackgroundDrawable.draw(param1Canvas);
      } 
    }
    
    private BadgeDrawable getBadge() {
      return this.badgeDrawable;
    }
    
    private BadgeDrawable getOrCreateBadge() {
      if (this.badgeDrawable == null)
        this.badgeDrawable = BadgeDrawable.create(getContext()); 
      tryUpdateBadgeAnchor();
      BadgeDrawable badgeDrawable = this.badgeDrawable;
      if (badgeDrawable != null)
        return badgeDrawable; 
      throw new IllegalStateException("Unable to create badge");
    }
    
    private boolean hasBadgeDrawable() {
      boolean bool;
      if (this.badgeDrawable != null) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    private void inflateAndAddDefaultIconView() {
      ImageView imageView = (ImageView)LayoutInflater.from(getContext()).inflate(R.layout.design_layout_tab_icon, (ViewGroup)this, false);
      this.iconView = imageView;
      addView((View)imageView, 0);
    }
    
    private void inflateAndAddDefaultTextView() {
      TextView textView = (TextView)LayoutInflater.from(getContext()).inflate(R.layout.design_layout_tab_text, (ViewGroup)this, false);
      this.textView = textView;
      addView((View)textView);
    }
    
    private void removeBadge() {
      if (this.badgeAnchorView != null)
        tryRemoveBadgeFromAnchor(); 
      this.badgeDrawable = null;
    }
    
    private void tryAttachBadgeToAnchor(View param1View) {
      if (!hasBadgeDrawable())
        return; 
      if (param1View != null) {
        clipViewToPaddingForBadge(false);
        BadgeUtils.attachBadgeDrawable(this.badgeDrawable, param1View, null);
        this.badgeAnchorView = param1View;
      } 
    }
    
    private void tryRemoveBadgeFromAnchor() {
      if (!hasBadgeDrawable())
        return; 
      clipViewToPaddingForBadge(true);
      View view = this.badgeAnchorView;
      if (view != null) {
        BadgeUtils.detachBadgeDrawable(this.badgeDrawable, view);
        this.badgeAnchorView = null;
      } 
    }
    
    private void tryUpdateBadgeAnchor() {
      if (!hasBadgeDrawable())
        return; 
      if (this.customView != null) {
        tryRemoveBadgeFromAnchor();
      } else {
        if (this.iconView != null) {
          TabLayout.Tab tab = this.tab;
          if (tab != null && tab.getIcon() != null) {
            View view = this.badgeAnchorView;
            ImageView imageView = this.iconView;
            if (view != imageView) {
              tryRemoveBadgeFromAnchor();
              tryAttachBadgeToAnchor((View)this.iconView);
            } else {
              tryUpdateBadgeDrawableBounds((View)imageView);
            } 
            return;
          } 
        } 
        if (this.textView != null) {
          TabLayout.Tab tab = this.tab;
          if (tab != null && tab.getTabLabelVisibility() == 1) {
            View view = this.badgeAnchorView;
            TextView textView = this.textView;
            if (view != textView) {
              tryRemoveBadgeFromAnchor();
              tryAttachBadgeToAnchor((View)this.textView);
            } else {
              tryUpdateBadgeDrawableBounds((View)textView);
            } 
            return;
          } 
        } 
        tryRemoveBadgeFromAnchor();
      } 
    }
    
    private void tryUpdateBadgeDrawableBounds(View param1View) {
      if (hasBadgeDrawable() && param1View == this.badgeAnchorView)
        BadgeUtils.setBadgeDrawableBounds(this.badgeDrawable, param1View, null); 
    }
    
    private void updateBackgroundDrawable(Context param1Context) {
      RippleDrawable rippleDrawable;
      int i = TabLayout.this.tabBackgroundResId;
      GradientDrawable gradientDrawable3 = null;
      if (i != 0) {
        Drawable drawable = AppCompatResources.getDrawable(param1Context, TabLayout.this.tabBackgroundResId);
        this.baseBackgroundDrawable = drawable;
        if (drawable != null && drawable.isStateful())
          this.baseBackgroundDrawable.setState(getDrawableState()); 
      } else {
        this.baseBackgroundDrawable = null;
      } 
      GradientDrawable gradientDrawable1 = new GradientDrawable();
      GradientDrawable gradientDrawable2 = gradientDrawable1;
      gradientDrawable1.setColor(0);
      gradientDrawable2 = gradientDrawable1;
      if (TabLayout.this.tabRippleColorStateList != null) {
        gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setCornerRadius(1.0E-5F);
        gradientDrawable2.setColor(-1);
        ColorStateList colorStateList = RippleUtils.convertToRippleDrawableColor(TabLayout.this.tabRippleColorStateList);
        if (TabLayout.this.unboundedRipple)
          gradientDrawable1 = null; 
        if (TabLayout.this.unboundedRipple)
          gradientDrawable2 = gradientDrawable3; 
        rippleDrawable = new RippleDrawable(colorStateList, (Drawable)gradientDrawable1, (Drawable)gradientDrawable2);
      } 
      setBackground((Drawable)rippleDrawable);
      TabLayout.this.invalidate();
    }
    
    private void updateTextAndIcon(TextView param1TextView, ImageView param1ImageView, boolean param1Boolean) {
      // Byte code:
      //   0: aload_0
      //   1: getfield tab : Lcom/google/android/material/tabs/TabLayout$Tab;
      //   4: astore #7
      //   6: aconst_null
      //   7: astore #9
      //   9: aload #7
      //   11: ifnull -> 40
      //   14: aload #7
      //   16: invokevirtual getIcon : ()Landroid/graphics/drawable/Drawable;
      //   19: ifnull -> 40
      //   22: aload_0
      //   23: getfield tab : Lcom/google/android/material/tabs/TabLayout$Tab;
      //   26: invokevirtual getIcon : ()Landroid/graphics/drawable/Drawable;
      //   29: invokestatic wrap : (Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
      //   32: invokevirtual mutate : ()Landroid/graphics/drawable/Drawable;
      //   35: astore #8
      //   37: goto -> 43
      //   40: aconst_null
      //   41: astore #8
      //   43: aload #8
      //   45: ifnull -> 82
      //   48: aload #8
      //   50: aload_0
      //   51: getfield this$0 : Lcom/google/android/material/tabs/TabLayout;
      //   54: getfield tabIconTint : Landroid/content/res/ColorStateList;
      //   57: invokevirtual setTintList : (Landroid/content/res/ColorStateList;)V
      //   60: aload_0
      //   61: getfield this$0 : Lcom/google/android/material/tabs/TabLayout;
      //   64: getfield tabIconTintMode : Landroid/graphics/PorterDuff$Mode;
      //   67: ifnull -> 82
      //   70: aload #8
      //   72: aload_0
      //   73: getfield this$0 : Lcom/google/android/material/tabs/TabLayout;
      //   76: getfield tabIconTintMode : Landroid/graphics/PorterDuff$Mode;
      //   79: invokevirtual setTintMode : (Landroid/graphics/PorterDuff$Mode;)V
      //   82: aload_0
      //   83: getfield tab : Lcom/google/android/material/tabs/TabLayout$Tab;
      //   86: astore #7
      //   88: aload #7
      //   90: ifnull -> 103
      //   93: aload #7
      //   95: invokevirtual getText : ()Ljava/lang/CharSequence;
      //   98: astore #7
      //   100: goto -> 106
      //   103: aconst_null
      //   104: astore #7
      //   106: aload_2
      //   107: ifnull -> 145
      //   110: aload #8
      //   112: ifnull -> 134
      //   115: aload_2
      //   116: aload #8
      //   118: invokevirtual setImageDrawable : (Landroid/graphics/drawable/Drawable;)V
      //   121: aload_2
      //   122: iconst_0
      //   123: invokevirtual setVisibility : (I)V
      //   126: aload_0
      //   127: iconst_0
      //   128: invokevirtual setVisibility : (I)V
      //   131: goto -> 145
      //   134: aload_2
      //   135: bipush #8
      //   137: invokevirtual setVisibility : (I)V
      //   140: aload_2
      //   141: aconst_null
      //   142: invokevirtual setImageDrawable : (Landroid/graphics/drawable/Drawable;)V
      //   145: aload #7
      //   147: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
      //   150: istore #6
      //   152: aload_1
      //   153: ifnull -> 248
      //   156: iload #6
      //   158: ifne -> 182
      //   161: aload_0
      //   162: getfield tab : Lcom/google/android/material/tabs/TabLayout$Tab;
      //   165: invokestatic access$1300 : (Lcom/google/android/material/tabs/TabLayout$Tab;)I
      //   168: istore #5
      //   170: iconst_1
      //   171: istore #4
      //   173: iload #5
      //   175: iconst_1
      //   176: if_icmpne -> 182
      //   179: goto -> 185
      //   182: iconst_0
      //   183: istore #4
      //   185: iload #6
      //   187: ifne -> 197
      //   190: aload #7
      //   192: astore #8
      //   194: goto -> 200
      //   197: aconst_null
      //   198: astore #8
      //   200: aload_1
      //   201: aload #8
      //   203: invokevirtual setText : (Ljava/lang/CharSequence;)V
      //   206: iload #4
      //   208: ifeq -> 217
      //   211: iconst_0
      //   212: istore #5
      //   214: goto -> 221
      //   217: bipush #8
      //   219: istore #5
      //   221: aload_1
      //   222: iload #5
      //   224: invokevirtual setVisibility : (I)V
      //   227: iload #4
      //   229: istore #5
      //   231: iload #6
      //   233: ifne -> 251
      //   236: aload_0
      //   237: iconst_0
      //   238: invokevirtual setVisibility : (I)V
      //   241: iload #4
      //   243: istore #5
      //   245: goto -> 251
      //   248: iconst_0
      //   249: istore #5
      //   251: iload_3
      //   252: ifeq -> 368
      //   255: aload_2
      //   256: ifnull -> 368
      //   259: aload_2
      //   260: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
      //   263: checkcast android/view/ViewGroup$MarginLayoutParams
      //   266: astore_1
      //   267: iload #5
      //   269: ifeq -> 294
      //   272: aload_2
      //   273: invokevirtual getVisibility : ()I
      //   276: ifne -> 294
      //   279: aload_0
      //   280: invokevirtual getContext : ()Landroid/content/Context;
      //   283: bipush #8
      //   285: invokestatic dpToPx : (Landroid/content/Context;I)F
      //   288: f2i
      //   289: istore #4
      //   291: goto -> 297
      //   294: iconst_0
      //   295: istore #4
      //   297: aload_0
      //   298: getfield this$0 : Lcom/google/android/material/tabs/TabLayout;
      //   301: getfield inlineLabel : Z
      //   304: ifeq -> 339
      //   307: iload #4
      //   309: aload_1
      //   310: invokevirtual getMarginEnd : ()I
      //   313: if_icmpeq -> 368
      //   316: aload_1
      //   317: iload #4
      //   319: invokevirtual setMarginEnd : (I)V
      //   322: aload_1
      //   323: iconst_0
      //   324: putfield bottomMargin : I
      //   327: aload_2
      //   328: aload_1
      //   329: invokevirtual setLayoutParams : (Landroid/view/ViewGroup$LayoutParams;)V
      //   332: aload_2
      //   333: invokevirtual requestLayout : ()V
      //   336: goto -> 368
      //   339: iload #4
      //   341: aload_1
      //   342: getfield bottomMargin : I
      //   345: if_icmpeq -> 368
      //   348: aload_1
      //   349: iload #4
      //   351: putfield bottomMargin : I
      //   354: aload_1
      //   355: iconst_0
      //   356: invokevirtual setMarginEnd : (I)V
      //   359: aload_2
      //   360: aload_1
      //   361: invokevirtual setLayoutParams : (Landroid/view/ViewGroup$LayoutParams;)V
      //   364: aload_2
      //   365: invokevirtual requestLayout : ()V
      //   368: aload_0
      //   369: getfield tab : Lcom/google/android/material/tabs/TabLayout$Tab;
      //   372: astore_2
      //   373: aload #9
      //   375: astore_1
      //   376: aload_2
      //   377: ifnull -> 385
      //   380: aload_2
      //   381: invokestatic access$300 : (Lcom/google/android/material/tabs/TabLayout$Tab;)Ljava/lang/CharSequence;
      //   384: astore_1
      //   385: iload #6
      //   387: ifne -> 396
      //   390: aload #7
      //   392: astore_1
      //   393: goto -> 396
      //   396: aload_0
      //   397: aload_1
      //   398: invokestatic setTooltipText : (Landroid/view/View;Ljava/lang/CharSequence;)V
      //   401: return
    }
    
    protected void drawableStateChanged() {
      boolean bool;
      super.drawableStateChanged();
      int[] arrayOfInt = getDrawableState();
      Drawable drawable = this.baseBackgroundDrawable;
      if (drawable != null && drawable.isStateful()) {
        bool = this.baseBackgroundDrawable.setState(arrayOfInt);
      } else {
        bool = false;
      } 
      if (bool) {
        invalidate();
        TabLayout.this.invalidate();
      } 
    }
    
    int getContentHeight() {
      TextView textView = this.textView;
      byte b = 0;
      ImageView imageView = this.iconView;
      View view = this.customView;
      int k = 0;
      int i = 0;
      for (int j = i; b < 3; j = m) {
        (new View[3])[0] = (View)textView;
        (new View[3])[1] = (View)imageView;
        (new View[3])[2] = view;
        View view1 = (new View[3])[b];
        int i1 = k;
        int n = i;
        int m = j;
        if (view1 != null) {
          i1 = k;
          n = i;
          m = j;
          if (view1.getVisibility() == 0) {
            if (j) {
              i = Math.min(i, view1.getTop());
            } else {
              i = view1.getTop();
            } 
            if (j != 0) {
              j = Math.max(k, view1.getBottom());
            } else {
              j = view1.getBottom();
            } 
            m = 1;
            n = i;
            i1 = j;
          } 
        } 
        b++;
        k = i1;
        i = n;
      } 
      return k - i;
    }
    
    int getContentWidth() {
      TextView textView = this.textView;
      byte b = 0;
      ImageView imageView = this.iconView;
      View view = this.customView;
      int k = 0;
      int i = 0;
      for (int j = i; b < 3; j = m) {
        (new View[3])[0] = (View)textView;
        (new View[3])[1] = (View)imageView;
        (new View[3])[2] = view;
        View view1 = (new View[3])[b];
        int i1 = k;
        int n = i;
        int m = j;
        if (view1 != null) {
          i1 = k;
          n = i;
          m = j;
          if (view1.getVisibility() == 0) {
            if (j) {
              i = Math.min(i, view1.getLeft());
            } else {
              i = view1.getLeft();
            } 
            if (j != 0) {
              j = Math.max(k, view1.getRight());
            } else {
              j = view1.getRight();
            } 
            m = 1;
            n = i;
            i1 = j;
          } 
        } 
        b++;
        k = i1;
        i = n;
      } 
      return k - i;
    }
    
    public TabLayout.Tab getTab() {
      return this.tab;
    }
    
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo param1AccessibilityNodeInfo) {
      super.onInitializeAccessibilityNodeInfo(param1AccessibilityNodeInfo);
      AccessibilityNodeInfoCompat accessibilityNodeInfoCompat = AccessibilityNodeInfoCompat.wrap(param1AccessibilityNodeInfo);
      BadgeDrawable badgeDrawable = this.badgeDrawable;
      if (badgeDrawable != null && badgeDrawable.isVisible())
        accessibilityNodeInfoCompat.setContentDescription(this.badgeDrawable.getContentDescription()); 
      accessibilityNodeInfoCompat.setCollectionItemInfo(AccessibilityNodeInfoCompat.CollectionItemInfoCompat.obtain(0, 1, this.tab.getPosition(), 1, false, isSelected()));
      if (isSelected()) {
        accessibilityNodeInfoCompat.setClickable(false);
        accessibilityNodeInfoCompat.removeAction(AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_CLICK);
      } 
      accessibilityNodeInfoCompat.setRoleDescription(getResources().getString(R.string.item_view_role_description));
    }
    
    public void onMeasure(int param1Int1, int param1Int2) {
      // Byte code:
      //   0: iload_1
      //   1: invokestatic getSize : (I)I
      //   4: istore #6
      //   6: iload_1
      //   7: invokestatic getMode : (I)I
      //   10: istore #7
      //   12: aload_0
      //   13: getfield this$0 : Lcom/google/android/material/tabs/TabLayout;
      //   16: invokevirtual getTabMaxWidth : ()I
      //   19: istore #8
      //   21: iload_1
      //   22: istore #5
      //   24: iload #8
      //   26: ifle -> 59
      //   29: iload #7
      //   31: ifeq -> 44
      //   34: iload_1
      //   35: istore #5
      //   37: iload #6
      //   39: iload #8
      //   41: if_icmple -> 59
      //   44: aload_0
      //   45: getfield this$0 : Lcom/google/android/material/tabs/TabLayout;
      //   48: getfield tabMaxWidth : I
      //   51: ldc_w -2147483648
      //   54: invokestatic makeMeasureSpec : (II)I
      //   57: istore #5
      //   59: aload_0
      //   60: iload #5
      //   62: iload_2
      //   63: invokespecial onMeasure : (II)V
      //   66: aload_0
      //   67: getfield textView : Landroid/widget/TextView;
      //   70: ifnull -> 331
      //   73: aload_0
      //   74: getfield this$0 : Lcom/google/android/material/tabs/TabLayout;
      //   77: getfield tabTextSize : F
      //   80: fstore #4
      //   82: fload #4
      //   84: fstore_3
      //   85: aload_0
      //   86: invokevirtual isSelected : ()Z
      //   89: ifeq -> 114
      //   92: fload #4
      //   94: fstore_3
      //   95: aload_0
      //   96: getfield this$0 : Lcom/google/android/material/tabs/TabLayout;
      //   99: invokestatic access$900 : (Lcom/google/android/material/tabs/TabLayout;)I
      //   102: iconst_m1
      //   103: if_icmpeq -> 114
      //   106: aload_0
      //   107: getfield this$0 : Lcom/google/android/material/tabs/TabLayout;
      //   110: getfield selectedTabTextSize : F
      //   113: fstore_3
      //   114: aload_0
      //   115: getfield defaultMaxLines : I
      //   118: istore #6
      //   120: aload_0
      //   121: getfield iconView : Landroid/widget/ImageView;
      //   124: astore #9
      //   126: aload #9
      //   128: ifnull -> 147
      //   131: aload #9
      //   133: invokevirtual getVisibility : ()I
      //   136: ifne -> 147
      //   139: iconst_1
      //   140: istore_1
      //   141: fload_3
      //   142: fstore #4
      //   144: goto -> 191
      //   147: aload_0
      //   148: getfield textView : Landroid/widget/TextView;
      //   151: astore #9
      //   153: fload_3
      //   154: fstore #4
      //   156: iload #6
      //   158: istore_1
      //   159: aload #9
      //   161: ifnull -> 191
      //   164: fload_3
      //   165: fstore #4
      //   167: iload #6
      //   169: istore_1
      //   170: aload #9
      //   172: invokevirtual getLineCount : ()I
      //   175: iconst_1
      //   176: if_icmple -> 191
      //   179: aload_0
      //   180: getfield this$0 : Lcom/google/android/material/tabs/TabLayout;
      //   183: getfield tabTextMultiLineSize : F
      //   186: fstore #4
      //   188: iload #6
      //   190: istore_1
      //   191: aload_0
      //   192: getfield textView : Landroid/widget/TextView;
      //   195: invokevirtual getTextSize : ()F
      //   198: fstore_3
      //   199: aload_0
      //   200: getfield textView : Landroid/widget/TextView;
      //   203: invokevirtual getLineCount : ()I
      //   206: istore #8
      //   208: aload_0
      //   209: getfield textView : Landroid/widget/TextView;
      //   212: invokevirtual getMaxLines : ()I
      //   215: istore #7
      //   217: fload #4
      //   219: fload_3
      //   220: fcmpl
      //   221: istore #6
      //   223: iload #6
      //   225: ifne -> 239
      //   228: iload #7
      //   230: iflt -> 331
      //   233: iload_1
      //   234: iload #7
      //   236: if_icmpeq -> 331
      //   239: aload_0
      //   240: getfield this$0 : Lcom/google/android/material/tabs/TabLayout;
      //   243: getfield mode : I
      //   246: iconst_1
      //   247: if_icmpne -> 306
      //   250: iload #6
      //   252: ifle -> 306
      //   255: iload #8
      //   257: iconst_1
      //   258: if_icmpne -> 306
      //   261: aload_0
      //   262: getfield textView : Landroid/widget/TextView;
      //   265: invokevirtual getLayout : ()Landroid/text/Layout;
      //   268: astore #9
      //   270: aload #9
      //   272: ifnull -> 331
      //   275: aload_0
      //   276: aload #9
      //   278: iconst_0
      //   279: fload #4
      //   281: invokespecial approximateLineWidth : (Landroid/text/Layout;IF)F
      //   284: aload_0
      //   285: invokevirtual getMeasuredWidth : ()I
      //   288: aload_0
      //   289: invokevirtual getPaddingLeft : ()I
      //   292: isub
      //   293: aload_0
      //   294: invokevirtual getPaddingRight : ()I
      //   297: isub
      //   298: i2f
      //   299: fcmpl
      //   300: ifle -> 306
      //   303: goto -> 331
      //   306: aload_0
      //   307: getfield textView : Landroid/widget/TextView;
      //   310: iconst_0
      //   311: fload #4
      //   313: invokevirtual setTextSize : (IF)V
      //   316: aload_0
      //   317: getfield textView : Landroid/widget/TextView;
      //   320: iload_1
      //   321: invokevirtual setMaxLines : (I)V
      //   324: aload_0
      //   325: iload #5
      //   327: iload_2
      //   328: invokespecial onMeasure : (II)V
      //   331: return
    }
    
    public boolean performClick() {
      boolean bool2 = super.performClick();
      boolean bool1 = bool2;
      if (this.tab != null) {
        if (!bool2)
          playSoundEffect(0); 
        this.tab.select();
        bool1 = true;
      } 
      return bool1;
    }
    
    void reset() {
      setTab((TabLayout.Tab)null);
      setSelected(false);
    }
    
    public void setSelected(boolean param1Boolean) {
      isSelected();
      super.setSelected(param1Boolean);
      TextView textView = this.textView;
      if (textView != null)
        textView.setSelected(param1Boolean); 
      ImageView imageView = this.iconView;
      if (imageView != null)
        imageView.setSelected(param1Boolean); 
      View view = this.customView;
      if (view != null)
        view.setSelected(param1Boolean); 
    }
    
    void setTab(TabLayout.Tab param1Tab) {
      if (param1Tab != this.tab) {
        this.tab = param1Tab;
        update();
      } 
    }
    
    final void update() {
      boolean bool;
      updateTab();
      TabLayout.Tab tab = this.tab;
      if (tab != null && tab.isSelected()) {
        bool = true;
      } else {
        bool = false;
      } 
      setSelected(bool);
    }
    
    final void updateOrientation() {
      setOrientation(TabLayout.this.inlineLabel ^ true);
      TextView textView = this.customTextView;
      if (textView != null || this.customIconView != null) {
        updateTextAndIcon(textView, this.customIconView, false);
        return;
      } 
      updateTextAndIcon(this.textView, this.iconView, true);
    }
    
    final void updateTab() {
      View view;
      TabLayout.Tab tab = this.tab;
      if (tab != null) {
        view = tab.getCustomView();
      } else {
        view = null;
      } 
      if (view != null) {
        ViewParent viewParent = view.getParent();
        if (viewParent != this) {
          if (viewParent != null)
            ((ViewGroup)viewParent).removeView(view); 
          View view1 = this.customView;
          if (view1 != null) {
            ViewParent viewParent1 = view1.getParent();
            if (viewParent1 != null)
              ((ViewGroup)viewParent1).removeView(this.customView); 
          } 
          addView(view);
        } 
        this.customView = view;
        TextView textView2 = this.textView;
        if (textView2 != null)
          textView2.setVisibility(8); 
        ImageView imageView = this.iconView;
        if (imageView != null) {
          imageView.setVisibility(8);
          this.iconView.setImageDrawable(null);
        } 
        TextView textView1 = (TextView)view.findViewById(16908308);
        this.customTextView = textView1;
        if (textView1 != null)
          this.defaultMaxLines = textView1.getMaxLines(); 
        this.customIconView = (ImageView)view.findViewById(16908294);
      } else {
        view = this.customView;
        if (view != null) {
          removeView(view);
          this.customView = null;
        } 
        this.customTextView = null;
        this.customIconView = null;
      } 
      if (this.customView == null) {
        if (this.iconView == null)
          inflateAndAddDefaultIconView(); 
        if (this.textView == null) {
          inflateAndAddDefaultTextView();
          this.defaultMaxLines = this.textView.getMaxLines();
        } 
        TextViewCompat.setTextAppearance(this.textView, TabLayout.this.defaultTabTextAppearance);
        if (isSelected() && TabLayout.this.selectedTabTextAppearance != -1) {
          TextViewCompat.setTextAppearance(this.textView, TabLayout.this.selectedTabTextAppearance);
        } else {
          TextViewCompat.setTextAppearance(this.textView, TabLayout.this.tabTextAppearance);
        } 
        if (TabLayout.this.tabTextColors != null)
          this.textView.setTextColor(TabLayout.this.tabTextColors); 
        updateTextAndIcon(this.textView, this.iconView, true);
        tryUpdateBadgeAnchor();
        addOnLayoutChangeListener((View)this.iconView);
        addOnLayoutChangeListener((View)this.textView);
      } else {
        TextView textView = this.customTextView;
        if (textView != null || this.customIconView != null)
          updateTextAndIcon(textView, this.customIconView, false); 
      } 
      if (tab != null && !TextUtils.isEmpty(tab.contentDesc))
        setContentDescription(tab.contentDesc); 
    }
  }
  
  class null implements View.OnLayoutChangeListener {
    final TabLayout.TabView this$1;
    
    final View val$view;
    
    public void onLayoutChange(View param1View, int param1Int1, int param1Int2, int param1Int3, int param1Int4, int param1Int5, int param1Int6, int param1Int7, int param1Int8) {
      if (view.getVisibility() == 0)
        this.this$1.tryUpdateBadgeDrawableBounds(view); 
    }
  }
  
  public static class ViewPagerOnTabSelectedListener implements OnTabSelectedListener {
    private final ViewPager viewPager;
    
    public ViewPagerOnTabSelectedListener(ViewPager param1ViewPager) {
      this.viewPager = param1ViewPager;
    }
    
    public void onTabReselected(TabLayout.Tab param1Tab) {}
    
    public void onTabSelected(TabLayout.Tab param1Tab) {
      this.viewPager.setCurrentItem(param1Tab.getPosition());
    }
    
    public void onTabUnselected(TabLayout.Tab param1Tab) {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\tabs\TabLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */