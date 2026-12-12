package com.google.android.material.navigation;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.SparseArray;
import android.util.TypedValue;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.TextView;
import androidx.appcompat.R;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.appcompat.view.menu.MenuBuilder;
import androidx.appcompat.view.menu.MenuItemImpl;
import androidx.appcompat.view.menu.MenuView;
import androidx.core.util.Pools;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import androidx.transition.AutoTransition;
import androidx.transition.Transition;
import androidx.transition.TransitionManager;
import androidx.transition.TransitionSet;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.badge.BadgeDrawable;
import com.google.android.material.internal.TextScale;
import com.google.android.material.motion.MotionUtils;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.ShapeAppearanceModel;
import java.util.HashSet;

public abstract class NavigationBarMenuView extends ViewGroup implements MenuView {
  private static final int[] CHECKED_STATE_SET = new int[] { 16842912 };
  
  private static final int DEFAULT_COLLAPSED_MAX_COUNT = 7;
  
  private static final int[] DISABLED_STATE_SET = new int[] { -16842910 };
  
  private static final int NO_PADDING = -1;
  
  private static final int NO_SELECTED_ITEM = -1;
  
  private final SparseArray<BadgeDrawable> badgeDrawables = new SparseArray();
  
  private NavigationBarMenuItemView[] buttons;
  
  private MenuItem checkedItem = null;
  
  private int collapsedMaxItemCount = 7;
  
  private boolean dividersEnabled = false;
  
  private boolean expanded;
  
  private int horizontalItemTextAppearanceActive;
  
  private int horizontalItemTextAppearanceInactive;
  
  private int iconLabelHorizontalSpacing = -1;
  
  private ColorStateList itemActiveIndicatorColor;
  
  private boolean itemActiveIndicatorEnabled;
  
  private int itemActiveIndicatorExpandedHeight;
  
  private int itemActiveIndicatorExpandedMarginHorizontal;
  
  private final Rect itemActiveIndicatorExpandedPadding = new Rect();
  
  private int itemActiveIndicatorExpandedWidth;
  
  private int itemActiveIndicatorHeight;
  
  private int itemActiveIndicatorLabelPadding = -1;
  
  private int itemActiveIndicatorMarginHorizontal;
  
  private boolean itemActiveIndicatorResizeable = false;
  
  private ShapeAppearanceModel itemActiveIndicatorShapeAppearance;
  
  private int itemActiveIndicatorWidth;
  
  private Drawable itemBackground;
  
  private int itemBackgroundRes;
  
  private int itemGravity = 49;
  
  private int itemIconGravity;
  
  private int itemIconSize;
  
  private ColorStateList itemIconTint;
  
  private int itemPaddingBottom = -1;
  
  private int itemPaddingTop = -1;
  
  private Pools.Pool<NavigationBarItemView> itemPool;
  
  private int itemPoolSize = 0;
  
  private ColorStateList itemRippleColor;
  
  private int itemTextAppearanceActive;
  
  private boolean itemTextAppearanceActiveBoldEnabled;
  
  private int itemTextAppearanceInactive;
  
  private final ColorStateList itemTextColorDefault = createDefaultColorStateList(16842808);
  
  private ColorStateList itemTextColorFromUser;
  
  private int labelMaxLines = 1;
  
  private int labelVisibilityMode;
  
  private boolean measurePaddingFromLabelBaseline;
  
  private NavigationBarMenuBuilder menu;
  
  private final View.OnClickListener onClickListener;
  
  private final SparseArray<View.OnTouchListener> onTouchListeners = new SparseArray();
  
  private NavigationBarPresenter presenter;
  
  private boolean scaleLabelWithFont;
  
  private int selectedItemId = -1;
  
  private int selectedItemPosition = -1;
  
  private final TransitionSet set;
  
  public NavigationBarMenuView(Context paramContext) {
    super(paramContext);
    if (isInEditMode()) {
      this.set = null;
    } else {
      AutoTransition autoTransition = new AutoTransition();
      this.set = (TransitionSet)autoTransition;
      autoTransition.setOrdering(0);
      autoTransition.excludeTarget(TextView.class, true);
      autoTransition.setDuration(MotionUtils.resolveThemeDuration(getContext(), R.attr.motionDurationMedium4, getResources().getInteger(R.integer.material_motion_duration_long_1)));
      autoTransition.setInterpolator(MotionUtils.resolveThemeInterpolator(getContext(), R.attr.motionEasingStandard, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
      autoTransition.addTransition((Transition)new TextScale());
    } 
    this.onClickListener = new View.OnClickListener() {
        final NavigationBarMenuView this$0;
        
        public void onClick(View param1View) {
          MenuItemImpl menuItemImpl = ((NavigationBarItemView)param1View).getItemData();
          boolean bool = NavigationBarMenuView.this.menu.performItemAction((MenuItem)menuItemImpl, NavigationBarMenuView.this.presenter, 0);
          if (menuItemImpl != null && menuItemImpl.isCheckable() && (!bool || menuItemImpl.isChecked()))
            NavigationBarMenuView.this.setCheckedItem((MenuItem)menuItemImpl); 
        }
      };
    setImportantForAccessibility(1);
  }
  
  private Drawable createItemActiveIndicatorDrawable() {
    if (this.itemActiveIndicatorShapeAppearance != null && this.itemActiveIndicatorColor != null) {
      MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable(this.itemActiveIndicatorShapeAppearance);
      materialShapeDrawable.setFillColor(this.itemActiveIndicatorColor);
      return (Drawable)materialShapeDrawable;
    } 
    return null;
  }
  
  private NavigationBarItemView createMenuItem(int paramInt, MenuItemImpl paramMenuItemImpl, boolean paramBoolean1, boolean paramBoolean2) {
    this.presenter.setUpdateSuspended(true);
    paramMenuItemImpl.setCheckable(true);
    this.presenter.setUpdateSuspended(false);
    NavigationBarItemView navigationBarItemView = getNewItem();
    navigationBarItemView.setShifting(paramBoolean1);
    navigationBarItemView.setLabelMaxLines(this.labelMaxLines);
    navigationBarItemView.setIconTintList(this.itemIconTint);
    navigationBarItemView.setIconSize(this.itemIconSize);
    navigationBarItemView.setTextColor(this.itemTextColorDefault);
    navigationBarItemView.setTextAppearanceInactive(this.itemTextAppearanceInactive);
    navigationBarItemView.setTextAppearanceActive(this.itemTextAppearanceActive);
    navigationBarItemView.setHorizontalTextAppearanceInactive(this.horizontalItemTextAppearanceInactive);
    navigationBarItemView.setHorizontalTextAppearanceActive(this.horizontalItemTextAppearanceActive);
    navigationBarItemView.setTextAppearanceActiveBoldEnabled(this.itemTextAppearanceActiveBoldEnabled);
    navigationBarItemView.setTextColor(this.itemTextColorFromUser);
    int i = this.itemPaddingTop;
    if (i != -1)
      navigationBarItemView.setItemPaddingTop(i); 
    i = this.itemPaddingBottom;
    if (i != -1)
      navigationBarItemView.setItemPaddingBottom(i); 
    navigationBarItemView.setMeasureBottomPaddingFromLabelBaseline(this.measurePaddingFromLabelBaseline);
    navigationBarItemView.setLabelFontScalingEnabled(this.scaleLabelWithFont);
    i = this.itemActiveIndicatorLabelPadding;
    if (i != -1)
      navigationBarItemView.setActiveIndicatorLabelPadding(i); 
    i = this.iconLabelHorizontalSpacing;
    if (i != -1)
      navigationBarItemView.setIconLabelHorizontalSpacing(i); 
    navigationBarItemView.setActiveIndicatorWidth(this.itemActiveIndicatorWidth);
    navigationBarItemView.setActiveIndicatorHeight(this.itemActiveIndicatorHeight);
    navigationBarItemView.setActiveIndicatorExpandedWidth(this.itemActiveIndicatorExpandedWidth);
    navigationBarItemView.setActiveIndicatorExpandedHeight(this.itemActiveIndicatorExpandedHeight);
    navigationBarItemView.setActiveIndicatorMarginHorizontal(this.itemActiveIndicatorMarginHorizontal);
    navigationBarItemView.setItemGravity(this.itemGravity);
    navigationBarItemView.setActiveIndicatorExpandedPadding(this.itemActiveIndicatorExpandedPadding);
    navigationBarItemView.setActiveIndicatorExpandedMarginHorizontal(this.itemActiveIndicatorExpandedMarginHorizontal);
    navigationBarItemView.setActiveIndicatorDrawable(createItemActiveIndicatorDrawable());
    navigationBarItemView.setActiveIndicatorResizeable(this.itemActiveIndicatorResizeable);
    navigationBarItemView.setActiveIndicatorEnabled(this.itemActiveIndicatorEnabled);
    Drawable drawable = this.itemBackground;
    if (drawable != null) {
      navigationBarItemView.setItemBackground(drawable);
    } else {
      navigationBarItemView.setItemBackground(this.itemBackgroundRes);
    } 
    navigationBarItemView.setItemRippleColor(this.itemRippleColor);
    navigationBarItemView.setLabelVisibilityMode(this.labelVisibilityMode);
    navigationBarItemView.setItemIconGravity(this.itemIconGravity);
    navigationBarItemView.setOnlyShowWhenExpanded(paramBoolean2);
    navigationBarItemView.setExpanded(this.expanded);
    navigationBarItemView.initialize(paramMenuItemImpl, 0);
    navigationBarItemView.setItemPosition(paramInt);
    int j = paramMenuItemImpl.getItemId();
    navigationBarItemView.setOnTouchListener((View.OnTouchListener)this.onTouchListeners.get(j));
    navigationBarItemView.setOnClickListener(this.onClickListener);
    i = this.selectedItemId;
    if (i != 0 && j == i)
      this.selectedItemPosition = paramInt; 
    setBadgeIfNeeded(navigationBarItemView);
    return navigationBarItemView;
  }
  
  private int getCollapsedVisibleItemCount() {
    return Math.min(this.collapsedMaxItemCount, this.menu.getVisibleMainContentItemCount());
  }
  
  private NavigationBarItemView getNewItem() {
    NavigationBarItemView navigationBarItemView;
    Pools.Pool<NavigationBarItemView> pool1 = this.itemPool;
    if (pool1 != null) {
      NavigationBarItemView navigationBarItemView1 = (NavigationBarItemView)pool1.acquire();
    } else {
      pool1 = null;
    } 
    Pools.Pool<NavigationBarItemView> pool2 = pool1;
    if (pool1 == null)
      navigationBarItemView = createNavigationBarItemView(getContext()); 
    return navigationBarItemView;
  }
  
  private boolean isMenuStructureSame() {
    if (this.buttons != null) {
      NavigationBarMenuBuilder navigationBarMenuBuilder = this.menu;
      if (navigationBarMenuBuilder != null && navigationBarMenuBuilder.size() == this.buttons.length) {
        byte b = 0;
        while (true) {
          int i = this.buttons.length;
          boolean bool = true;
          if (b < i) {
            if (this.menu.getItemAt(b) instanceof DividerMenuItem && !(this.buttons[b] instanceof NavigationBarDividerView))
              return false; 
            if (this.menu.getItemAt(b).hasSubMenu() && !(this.buttons[b] instanceof NavigationBarSubheaderView)) {
              i = 1;
            } else {
              i = 0;
            } 
            if (this.menu.getItemAt(b).hasSubMenu() || this.buttons[b] instanceof NavigationBarItemView)
              bool = false; 
            if (!(this.menu.getItemAt(b) instanceof DividerMenuItem) && (i != 0 || bool))
              return false; 
            b++;
            continue;
          } 
          return true;
        } 
      } 
    } 
    return false;
  }
  
  private boolean isValidId(int paramInt) {
    boolean bool;
    if (paramInt != -1) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void releaseItemPool() {
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null && this.itemPool != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView) {
          Pools.Pool<NavigationBarItemView> pool = this.itemPool;
          navigationBarMenuItemView = navigationBarMenuItemView;
          pool.release(navigationBarMenuItemView);
          navigationBarMenuItemView.clear();
        } 
      } 
    } 
  }
  
  private void removeUnusedBadges() {
    byte b1;
    HashSet<Integer> hashSet = new HashSet();
    byte b2 = 0;
    int i = 0;
    while (true) {
      b1 = b2;
      if (i < this.menu.size()) {
        hashSet.add(Integer.valueOf(this.menu.getItemAt(i).getItemId()));
        i++;
        continue;
      } 
      break;
    } 
    while (b1 < this.badgeDrawables.size()) {
      i = this.badgeDrawables.keyAt(b1);
      if (!hashSet.contains(Integer.valueOf(i)))
        this.badgeDrawables.delete(i); 
      b1++;
    } 
  }
  
  private void setBadgeIfNeeded(NavigationBarItemView paramNavigationBarItemView) {
    int i = paramNavigationBarItemView.getId();
    if (!isValidId(i))
      return; 
    BadgeDrawable badgeDrawable = (BadgeDrawable)this.badgeDrawables.get(i);
    if (badgeDrawable != null)
      paramNavigationBarItemView.setBadge(badgeDrawable); 
  }
  
  private void validateMenuItemId(int paramInt) {
    if (isValidId(paramInt))
      return; 
    throw new IllegalArgumentException(paramInt + " is not a valid view id");
  }
  
  public void buildMenuView() {
    removeAllViews();
    releaseItemPool();
    this.presenter.setUpdateSuspended(true);
    this.menu.refreshItems();
    this.presenter.setUpdateSuspended(false);
    int i = this.menu.getContentItemCount();
    if (i == 0) {
      this.selectedItemId = 0;
      this.selectedItemPosition = 0;
      this.buttons = null;
      this.itemPool = null;
      return;
    } 
    if (this.itemPool == null || this.itemPoolSize != i) {
      this.itemPoolSize = i;
      this.itemPool = (Pools.Pool<NavigationBarItemView>)new Pools.SynchronizedPool(i);
    } 
    removeUnusedBadges();
    int k = this.menu.size();
    this.buttons = new NavigationBarMenuItemView[k];
    boolean bool = isShifting(this.labelVisibilityMode, getCurrentVisibleContentItemCount());
    byte b = 0;
    i = 0;
    int j = i;
    while (b < k) {
      NavigationBarItemView navigationBarItemView;
      MenuItem menuItem = this.menu.getItemAt(b);
      boolean bool1 = menuItem instanceof DividerMenuItem;
      if (bool1) {
        NavigationBarDividerView navigationBarDividerView1 = new NavigationBarDividerView(getContext());
        navigationBarDividerView1.setOnlyShowWhenExpanded(true);
        NavigationBarDividerView navigationBarDividerView2 = navigationBarDividerView1;
        navigationBarDividerView1.setDividersEnabled(this.dividersEnabled);
      } else if (menuItem.hasSubMenu()) {
        if (i <= 0) {
          NavigationBarSubheaderView navigationBarSubheaderView1 = new NavigationBarSubheaderView(getContext());
          NavigationBarSubheaderView navigationBarSubheaderView2 = navigationBarSubheaderView1;
          i = this.horizontalItemTextAppearanceActive;
          if (i == 0)
            i = this.itemTextAppearanceActive; 
          navigationBarSubheaderView1.setTextAppearance(i);
          navigationBarSubheaderView1.setTextColor(this.itemTextColorFromUser);
          navigationBarSubheaderView1.setOnlyShowWhenExpanded(true);
          navigationBarSubheaderView1.initialize((MenuItemImpl)menuItem, 0);
          i = menuItem.getSubMenu().size();
        } else {
          throw new IllegalArgumentException("Only one layer of submenu is supported; a submenu inside a submenu is not supported by the Navigation Bar.");
        } 
      } else if (i > 0) {
        navigationBarItemView = createMenuItem(b, (MenuItemImpl)menuItem, bool, true);
        i--;
      } else {
        boolean bool2;
        MenuItemImpl menuItemImpl = (MenuItemImpl)menuItem;
        if (j >= this.collapsedMaxItemCount) {
          bool2 = true;
        } else {
          bool2 = false;
        } 
        navigationBarItemView = createMenuItem(b, menuItemImpl, bool, bool2);
        j++;
      } 
      if (!bool1 && menuItem.isCheckable() && this.selectedItemPosition == -1)
        this.selectedItemPosition = b; 
      this.buttons[b] = navigationBarItemView;
      addView((View)navigationBarItemView);
      b++;
    } 
    i = Math.min(k - 1, this.selectedItemPosition);
    this.selectedItemPosition = i;
    setCheckedItem((MenuItem)this.buttons[i].getItemData());
  }
  
  public ColorStateList createDefaultColorStateList(int paramInt) {
    TypedValue typedValue = new TypedValue();
    if (!getContext().getTheme().resolveAttribute(paramInt, typedValue, true))
      return null; 
    ColorStateList colorStateList = AppCompatResources.getColorStateList(getContext(), typedValue.resourceId);
    if (!getContext().getTheme().resolveAttribute(R.attr.colorPrimary, typedValue, true))
      return null; 
    int j = typedValue.data;
    paramInt = colorStateList.getDefaultColor();
    int[] arrayOfInt3 = DISABLED_STATE_SET;
    int[] arrayOfInt2 = CHECKED_STATE_SET;
    int[] arrayOfInt1 = EMPTY_STATE_SET;
    int i = colorStateList.getColorForState(arrayOfInt3, paramInt);
    return new ColorStateList(new int[][] { arrayOfInt3, arrayOfInt2, arrayOfInt1 }, new int[] { i, j, paramInt });
  }
  
  protected abstract NavigationBarItemView createNavigationBarItemView(Context paramContext);
  
  public NavigationBarItemView findItemView(int paramInt) {
    validateMenuItemId(paramInt);
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView) {
          navigationBarMenuItemView = navigationBarMenuItemView;
          if (navigationBarMenuItemView.getId() == paramInt)
            return (NavigationBarItemView)navigationBarMenuItemView; 
        } 
      } 
    } 
    return null;
  }
  
  public int getActiveIndicatorLabelPadding() {
    return this.itemActiveIndicatorLabelPadding;
  }
  
  public BadgeDrawable getBadge(int paramInt) {
    return (BadgeDrawable)this.badgeDrawables.get(paramInt);
  }
  
  SparseArray<BadgeDrawable> getBadgeDrawables() {
    return this.badgeDrawables;
  }
  
  public int getCurrentVisibleContentItemCount() {
    int i;
    if (this.expanded) {
      i = this.menu.getVisibleContentItemCount();
    } else {
      i = getCollapsedVisibleItemCount();
    } 
    return i;
  }
  
  public int getHorizontalItemTextAppearanceActive() {
    return this.horizontalItemTextAppearanceActive;
  }
  
  public int getHorizontalItemTextAppearanceInactive() {
    return this.horizontalItemTextAppearanceInactive;
  }
  
  public int getIconLabelHorizontalSpacing() {
    return this.iconLabelHorizontalSpacing;
  }
  
  public ColorStateList getIconTintList() {
    return this.itemIconTint;
  }
  
  public ColorStateList getItemActiveIndicatorColor() {
    return this.itemActiveIndicatorColor;
  }
  
  public boolean getItemActiveIndicatorEnabled() {
    return this.itemActiveIndicatorEnabled;
  }
  
  public int getItemActiveIndicatorExpandedHeight() {
    return this.itemActiveIndicatorExpandedHeight;
  }
  
  public int getItemActiveIndicatorExpandedMarginHorizontal() {
    return this.itemActiveIndicatorExpandedMarginHorizontal;
  }
  
  public int getItemActiveIndicatorExpandedWidth() {
    return this.itemActiveIndicatorExpandedWidth;
  }
  
  public int getItemActiveIndicatorHeight() {
    return this.itemActiveIndicatorHeight;
  }
  
  public int getItemActiveIndicatorMarginHorizontal() {
    return this.itemActiveIndicatorMarginHorizontal;
  }
  
  public ShapeAppearanceModel getItemActiveIndicatorShapeAppearance() {
    return this.itemActiveIndicatorShapeAppearance;
  }
  
  public int getItemActiveIndicatorWidth() {
    return this.itemActiveIndicatorWidth;
  }
  
  public Drawable getItemBackground() {
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null && arrayOfNavigationBarMenuItemView.length > 0) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          return ((NavigationBarItemView)navigationBarMenuItemView).getBackground(); 
      } 
    } 
    return this.itemBackground;
  }
  
  @Deprecated
  public int getItemBackgroundRes() {
    return this.itemBackgroundRes;
  }
  
  public int getItemGravity() {
    return this.itemGravity;
  }
  
  public int getItemIconGravity() {
    return this.itemIconGravity;
  }
  
  public int getItemIconSize() {
    return this.itemIconSize;
  }
  
  public int getItemPaddingBottom() {
    return this.itemPaddingBottom;
  }
  
  public int getItemPaddingTop() {
    return this.itemPaddingTop;
  }
  
  public ColorStateList getItemRippleColor() {
    return this.itemRippleColor;
  }
  
  public int getItemTextAppearanceActive() {
    return this.itemTextAppearanceActive;
  }
  
  public int getItemTextAppearanceInactive() {
    return this.itemTextAppearanceInactive;
  }
  
  public ColorStateList getItemTextColor() {
    return this.itemTextColorFromUser;
  }
  
  public int getLabelMaxLines() {
    return this.labelMaxLines;
  }
  
  public int getLabelVisibilityMode() {
    return this.labelVisibilityMode;
  }
  
  protected NavigationBarMenuBuilder getMenu() {
    return this.menu;
  }
  
  BadgeDrawable getOrCreateBadge(int paramInt) {
    validateMenuItemId(paramInt);
    BadgeDrawable badgeDrawable2 = (BadgeDrawable)this.badgeDrawables.get(paramInt);
    BadgeDrawable badgeDrawable1 = badgeDrawable2;
    if (badgeDrawable2 == null) {
      badgeDrawable1 = BadgeDrawable.create(getContext());
      this.badgeDrawables.put(paramInt, badgeDrawable1);
    } 
    NavigationBarItemView navigationBarItemView = findItemView(paramInt);
    if (navigationBarItemView != null)
      navigationBarItemView.setBadge(badgeDrawable1); 
    return badgeDrawable1;
  }
  
  public boolean getScaleLabelTextWithFont() {
    return this.scaleLabelWithFont;
  }
  
  public int getSelectedItemId() {
    return this.selectedItemId;
  }
  
  protected int getSelectedItemPosition() {
    return this.selectedItemPosition;
  }
  
  public int getWindowAnimations() {
    return 0;
  }
  
  public void initialize(MenuBuilder paramMenuBuilder) {
    this.menu = new NavigationBarMenuBuilder(paramMenuBuilder);
  }
  
  public boolean isExpanded() {
    return this.expanded;
  }
  
  protected boolean isItemActiveIndicatorResizeable() {
    return this.itemActiveIndicatorResizeable;
  }
  
  protected boolean isShifting(int paramInt1, int paramInt2) {
    boolean bool = true;
    if ((paramInt1 == -1) ? (paramInt2 > 3) : (paramInt1 == 0))
      bool = false; 
    return bool;
  }
  
  public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo paramAccessibilityNodeInfo) {
    super.onInitializeAccessibilityNodeInfo(paramAccessibilityNodeInfo);
    AccessibilityNodeInfoCompat.wrap(paramAccessibilityNodeInfo).setCollectionInfo(AccessibilityNodeInfoCompat.CollectionInfoCompat.obtain(1, getCurrentVisibleContentItemCount(), false, 1));
  }
  
  void removeBadge(int paramInt) {
    validateMenuItemId(paramInt);
    NavigationBarItemView navigationBarItemView = findItemView(paramInt);
    if (navigationBarItemView != null)
      navigationBarItemView.removeBadge(); 
    this.badgeDrawables.put(paramInt, null);
  }
  
  void restoreBadgeDrawables(SparseArray<BadgeDrawable> paramSparseArray) {
    boolean bool = false;
    byte b;
    for (b = 0; b < paramSparseArray.size(); b++) {
      int i = paramSparseArray.keyAt(b);
      if (this.badgeDrawables.indexOfKey(i) < 0)
        this.badgeDrawables.append(i, paramSparseArray.get(i)); 
    } 
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (b = bool; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView) {
          SparseArray<BadgeDrawable> sparseArray = this.badgeDrawables;
          navigationBarMenuItemView = navigationBarMenuItemView;
          BadgeDrawable badgeDrawable = (BadgeDrawable)sparseArray.get(navigationBarMenuItemView.getId());
          if (badgeDrawable != null)
            navigationBarMenuItemView.setBadge(badgeDrawable); 
        } 
      } 
    } 
  }
  
  public void setActiveIndicatorLabelPadding(int paramInt) {
    this.itemActiveIndicatorLabelPadding = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setActiveIndicatorLabelPadding(paramInt); 
      } 
    } 
  }
  
  public void setCheckedItem(MenuItem paramMenuItem) {
    if (this.checkedItem != paramMenuItem && paramMenuItem.isCheckable()) {
      MenuItem menuItem = this.checkedItem;
      if (menuItem != null && menuItem.isChecked())
        this.checkedItem.setChecked(false); 
      paramMenuItem.setChecked(true);
      this.checkedItem = paramMenuItem;
    } 
  }
  
  public void setCollapsedMaxItemCount(int paramInt) {
    this.collapsedMaxItemCount = paramInt;
  }
  
  public void setExpanded(boolean paramBoolean) {
    this.expanded = paramBoolean;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++)
        arrayOfNavigationBarMenuItemView[b].setExpanded(paramBoolean); 
    } 
  }
  
  public void setHorizontalItemTextAppearanceActive(int paramInt) {
    this.horizontalItemTextAppearanceActive = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setHorizontalTextAppearanceActive(paramInt); 
      } 
    } 
  }
  
  public void setHorizontalItemTextAppearanceInactive(int paramInt) {
    this.horizontalItemTextAppearanceInactive = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setHorizontalTextAppearanceInactive(paramInt); 
      } 
    } 
  }
  
  public void setIconLabelHorizontalSpacing(int paramInt) {
    this.iconLabelHorizontalSpacing = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setIconLabelHorizontalSpacing(paramInt); 
      } 
    } 
  }
  
  public void setIconTintList(ColorStateList paramColorStateList) {
    this.itemIconTint = paramColorStateList;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setIconTintList(paramColorStateList); 
      } 
    } 
  }
  
  public void setItemActiveIndicatorColor(ColorStateList paramColorStateList) {
    this.itemActiveIndicatorColor = paramColorStateList;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setActiveIndicatorDrawable(createItemActiveIndicatorDrawable()); 
      } 
    } 
  }
  
  public void setItemActiveIndicatorEnabled(boolean paramBoolean) {
    this.itemActiveIndicatorEnabled = paramBoolean;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setActiveIndicatorEnabled(paramBoolean); 
      } 
    } 
  }
  
  public void setItemActiveIndicatorExpandedHeight(int paramInt) {
    this.itemActiveIndicatorExpandedHeight = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setActiveIndicatorExpandedHeight(paramInt); 
      } 
    } 
  }
  
  public void setItemActiveIndicatorExpandedMarginHorizontal(int paramInt) {
    this.itemActiveIndicatorExpandedMarginHorizontal = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setActiveIndicatorExpandedMarginHorizontal(paramInt); 
      } 
    } 
  }
  
  public void setItemActiveIndicatorExpandedPadding(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    this.itemActiveIndicatorExpandedPadding.left = paramInt1;
    this.itemActiveIndicatorExpandedPadding.top = paramInt2;
    this.itemActiveIndicatorExpandedPadding.right = paramInt3;
    this.itemActiveIndicatorExpandedPadding.bottom = paramInt4;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      paramInt2 = arrayOfNavigationBarMenuItemView.length;
      for (paramInt1 = 0; paramInt1 < paramInt2; paramInt1++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[paramInt1];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setActiveIndicatorExpandedPadding(this.itemActiveIndicatorExpandedPadding); 
      } 
    } 
  }
  
  public void setItemActiveIndicatorExpandedWidth(int paramInt) {
    this.itemActiveIndicatorExpandedWidth = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setActiveIndicatorExpandedWidth(paramInt); 
      } 
    } 
  }
  
  public void setItemActiveIndicatorHeight(int paramInt) {
    this.itemActiveIndicatorHeight = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setActiveIndicatorHeight(paramInt); 
      } 
    } 
  }
  
  public void setItemActiveIndicatorMarginHorizontal(int paramInt) {
    this.itemActiveIndicatorMarginHorizontal = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setActiveIndicatorMarginHorizontal(paramInt); 
      } 
    } 
  }
  
  protected void setItemActiveIndicatorResizeable(boolean paramBoolean) {
    this.itemActiveIndicatorResizeable = paramBoolean;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setActiveIndicatorResizeable(paramBoolean); 
      } 
    } 
  }
  
  public void setItemActiveIndicatorShapeAppearance(ShapeAppearanceModel paramShapeAppearanceModel) {
    this.itemActiveIndicatorShapeAppearance = paramShapeAppearanceModel;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setActiveIndicatorDrawable(createItemActiveIndicatorDrawable()); 
      } 
    } 
  }
  
  public void setItemActiveIndicatorWidth(int paramInt) {
    this.itemActiveIndicatorWidth = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setActiveIndicatorWidth(paramInt); 
      } 
    } 
  }
  
  public void setItemBackground(Drawable paramDrawable) {
    this.itemBackground = paramDrawable;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setItemBackground(paramDrawable); 
      } 
    } 
  }
  
  public void setItemBackgroundRes(int paramInt) {
    this.itemBackgroundRes = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setItemBackground(paramInt); 
      } 
    } 
  }
  
  public void setItemGravity(int paramInt) {
    this.itemGravity = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setItemGravity(paramInt); 
      } 
    } 
  }
  
  public void setItemIconGravity(int paramInt) {
    this.itemIconGravity = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setItemIconGravity(paramInt); 
      } 
    } 
  }
  
  public void setItemIconSize(int paramInt) {
    this.itemIconSize = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setIconSize(paramInt); 
      } 
    } 
  }
  
  public void setItemOnTouchListener(int paramInt, View.OnTouchListener paramOnTouchListener) {
    if (paramOnTouchListener == null) {
      this.onTouchListeners.remove(paramInt);
    } else {
      this.onTouchListeners.put(paramInt, paramOnTouchListener);
    } 
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView && navigationBarMenuItemView.getItemData() != null && navigationBarMenuItemView.getItemData().getItemId() == paramInt)
          ((NavigationBarItemView)navigationBarMenuItemView).setOnTouchListener(paramOnTouchListener); 
      } 
    } 
  }
  
  public void setItemPaddingBottom(int paramInt) {
    this.itemPaddingBottom = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (paramInt = 0; paramInt < i; paramInt++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[paramInt];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setItemPaddingBottom(this.itemPaddingBottom); 
      } 
    } 
  }
  
  public void setItemPaddingTop(int paramInt) {
    this.itemPaddingTop = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setItemPaddingTop(paramInt); 
      } 
    } 
  }
  
  public void setItemRippleColor(ColorStateList paramColorStateList) {
    this.itemRippleColor = paramColorStateList;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setItemRippleColor(paramColorStateList); 
      } 
    } 
  }
  
  public void setItemTextAppearanceActive(int paramInt) {
    this.itemTextAppearanceActive = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setTextAppearanceActive(paramInt); 
      } 
    } 
  }
  
  public void setItemTextAppearanceActiveBoldEnabled(boolean paramBoolean) {
    this.itemTextAppearanceActiveBoldEnabled = paramBoolean;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setTextAppearanceActiveBoldEnabled(paramBoolean); 
      } 
    } 
  }
  
  public void setItemTextAppearanceInactive(int paramInt) {
    this.itemTextAppearanceInactive = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setTextAppearanceInactive(paramInt); 
      } 
    } 
  }
  
  public void setItemTextColor(ColorStateList paramColorStateList) {
    this.itemTextColorFromUser = paramColorStateList;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setTextColor(paramColorStateList); 
      } 
    } 
  }
  
  public void setLabelFontScalingEnabled(boolean paramBoolean) {
    this.scaleLabelWithFont = paramBoolean;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setLabelFontScalingEnabled(paramBoolean); 
      } 
    } 
  }
  
  public void setLabelMaxLines(int paramInt) {
    this.labelMaxLines = paramInt;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setLabelMaxLines(paramInt); 
      } 
    } 
  }
  
  public void setLabelVisibilityMode(int paramInt) {
    this.labelVisibilityMode = paramInt;
  }
  
  public void setMeasurePaddingFromLabelBaseline(boolean paramBoolean) {
    this.measurePaddingFromLabelBaseline = paramBoolean;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).setMeasureBottomPaddingFromLabelBaseline(paramBoolean); 
      } 
    } 
  }
  
  public void setPresenter(NavigationBarPresenter paramNavigationBarPresenter) {
    this.presenter = paramNavigationBarPresenter;
  }
  
  public void setSubmenuDividersEnabled(boolean paramBoolean) {
    if (this.dividersEnabled == paramBoolean)
      return; 
    this.dividersEnabled = paramBoolean;
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarDividerView)
          ((NavigationBarDividerView)navigationBarMenuItemView).setDividersEnabled(paramBoolean); 
      } 
    } 
  }
  
  void tryRestoreSelectedItemId(int paramInt) {
    int i = this.menu.size();
    for (byte b = 0; b < i; b++) {
      MenuItem menuItem = this.menu.getItemAt(b);
      if (paramInt == menuItem.getItemId()) {
        this.selectedItemId = paramInt;
        this.selectedItemPosition = b;
        setCheckedItem(menuItem);
        break;
      } 
    } 
  }
  
  public void updateActiveIndicator(int paramInt) {
    NavigationBarMenuItemView[] arrayOfNavigationBarMenuItemView = this.buttons;
    if (arrayOfNavigationBarMenuItemView != null) {
      int i = arrayOfNavigationBarMenuItemView.length;
      for (byte b = 0; b < i; b++) {
        NavigationBarMenuItemView navigationBarMenuItemView = arrayOfNavigationBarMenuItemView[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView)
          ((NavigationBarItemView)navigationBarMenuItemView).updateActiveIndicatorLayoutParams(paramInt); 
      } 
    } 
  }
  
  public void updateMenuView() {
    if (this.menu != null && this.buttons != null) {
      this.presenter.setUpdateSuspended(true);
      this.menu.refreshItems();
      this.presenter.setUpdateSuspended(false);
      if (!isMenuStructureSame()) {
        buildMenuView();
        return;
      } 
      int j = this.selectedItemId;
      int i = this.menu.size();
      byte b;
      for (b = 0; b < i; b++) {
        MenuItem menuItem = this.menu.getItemAt(b);
        if (menuItem.isChecked()) {
          setCheckedItem(menuItem);
          this.selectedItemId = menuItem.getItemId();
          this.selectedItemPosition = b;
        } 
      } 
      if (j != this.selectedItemId) {
        TransitionSet transitionSet = this.set;
        if (transitionSet != null)
          TransitionManager.beginDelayedTransition(this, (Transition)transitionSet); 
      } 
      boolean bool = isShifting(this.labelVisibilityMode, getCurrentVisibleContentItemCount());
      for (b = 0; b < i; b++) {
        this.presenter.setUpdateSuspended(true);
        this.buttons[b].setExpanded(this.expanded);
        NavigationBarMenuItemView navigationBarMenuItemView = this.buttons[b];
        if (navigationBarMenuItemView instanceof NavigationBarItemView) {
          navigationBarMenuItemView = navigationBarMenuItemView;
          navigationBarMenuItemView.setLabelVisibilityMode(this.labelVisibilityMode);
          navigationBarMenuItemView.setItemIconGravity(this.itemIconGravity);
          navigationBarMenuItemView.setItemGravity(this.itemGravity);
          navigationBarMenuItemView.setShifting(bool);
        } 
        if (this.menu.getItemAt(b) instanceof MenuItemImpl)
          this.buttons[b].initialize((MenuItemImpl)this.menu.getItemAt(b), 0); 
        this.presenter.setUpdateSuspended(false);
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\navigation\NavigationBarMenuView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */