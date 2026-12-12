package com.google.android.material.internal;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.SubMenu;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.view.menu.MenuBuilder;
import androidx.appcompat.view.menu.MenuItemImpl;
import androidx.appcompat.view.menu.MenuPresenter;
import androidx.appcompat.view.menu.MenuView;
import androidx.appcompat.view.menu.SubMenuBuilder;
import androidx.core.view.AccessibilityDelegateCompat;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import androidx.core.widget.TextViewCompat;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.RecyclerViewAccessibilityDelegate;
import com.google.android.material.R;
import java.util.ArrayList;

public class NavigationMenuPresenter implements MenuPresenter {
  public static final int NO_TEXT_APPEARANCE_SET = 0;
  
  private static final String STATE_ADAPTER = "android:menu:adapter";
  
  private static final String STATE_HEADER = "android:menu:header";
  
  private static final String STATE_HIERARCHY = "android:menu:list";
  
  NavigationMenuAdapter adapter;
  
  private MenuPresenter.Callback callback;
  
  int dividerInsetEnd;
  
  int dividerInsetStart;
  
  boolean hasCustomItemIconSize;
  
  LinearLayout headerLayout;
  
  ColorStateList iconTintList;
  
  private int id;
  
  boolean isBehindStatusBar = true;
  
  Drawable itemBackground;
  
  RippleDrawable itemForeground;
  
  int itemHorizontalPadding;
  
  int itemIconPadding;
  
  int itemIconSize;
  
  private int itemMaxLines;
  
  int itemVerticalPadding;
  
  LayoutInflater layoutInflater;
  
  MenuBuilder menu;
  
  private NavigationMenuView menuView;
  
  final View.OnClickListener onClickListener = new View.OnClickListener() {
      final NavigationMenuPresenter this$0;
      
      public void onClick(View param1View) {
        NavigationMenuItemView navigationMenuItemView = (NavigationMenuItemView)param1View;
        NavigationMenuPresenter navigationMenuPresenter = NavigationMenuPresenter.this;
        boolean bool = true;
        navigationMenuPresenter.setUpdateSuspended(true);
        MenuItemImpl menuItemImpl = navigationMenuItemView.getItemData();
        boolean bool1 = NavigationMenuPresenter.this.menu.performItemAction((MenuItem)menuItemImpl, NavigationMenuPresenter.this, 0);
        if (menuItemImpl != null && menuItemImpl.isCheckable() && bool1) {
          NavigationMenuPresenter.this.adapter.setCheckedItem(menuItemImpl);
        } else {
          bool = false;
        } 
        NavigationMenuPresenter.this.setUpdateSuspended(false);
        if (bool)
          NavigationMenuPresenter.this.updateMenuView(false); 
      }
    };
  
  private int overScrollMode = -1;
  
  int paddingSeparator;
  
  private int paddingTopDefault;
  
  ColorStateList subheaderColor;
  
  int subheaderInsetEnd;
  
  int subheaderInsetStart;
  
  int subheaderTextAppearance = 0;
  
  int textAppearance = 0;
  
  boolean textAppearanceActiveBoldEnabled = true;
  
  ColorStateList textColor;
  
  private boolean hasHeader() {
    boolean bool;
    if (getHeaderCount() > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void updateAllDividerMenuItems() {
    NavigationMenuAdapter navigationMenuAdapter = this.adapter;
    if (navigationMenuAdapter != null)
      navigationMenuAdapter.updateAllDividerMenuItems(); 
  }
  
  private void updateAllSubHeaderMenuItems() {
    NavigationMenuAdapter navigationMenuAdapter = this.adapter;
    if (navigationMenuAdapter != null)
      navigationMenuAdapter.updateAllSubHeaderMenuItems(); 
  }
  
  private void updateAllTextMenuItems() {
    NavigationMenuAdapter navigationMenuAdapter = this.adapter;
    if (navigationMenuAdapter != null)
      navigationMenuAdapter.updateAllTextMenuItems(); 
  }
  
  private void updateTopPadding() {
    boolean bool;
    if (!hasHeader() && this.isBehindStatusBar) {
      bool = this.paddingTopDefault;
    } else {
      bool = false;
    } 
    NavigationMenuView navigationMenuView = this.menuView;
    navigationMenuView.setPadding(0, bool, 0, navigationMenuView.getPaddingBottom());
  }
  
  public void addHeaderView(View paramView) {
    this.headerLayout.addView(paramView);
    NavigationMenuView navigationMenuView = this.menuView;
    navigationMenuView.setPadding(0, 0, 0, navigationMenuView.getPaddingBottom());
  }
  
  public boolean collapseItemActionView(MenuBuilder paramMenuBuilder, MenuItemImpl paramMenuItemImpl) {
    return false;
  }
  
  public void dispatchApplyWindowInsets(WindowInsetsCompat paramWindowInsetsCompat) {
    int i = paramWindowInsetsCompat.getSystemWindowInsetTop();
    if (this.paddingTopDefault != i) {
      this.paddingTopDefault = i;
      updateTopPadding();
    } 
    NavigationMenuView navigationMenuView = this.menuView;
    navigationMenuView.setPadding(0, navigationMenuView.getPaddingTop(), 0, paramWindowInsetsCompat.getSystemWindowInsetBottom());
    ViewCompat.dispatchApplyWindowInsets((View)this.headerLayout, paramWindowInsetsCompat);
  }
  
  public boolean expandItemActionView(MenuBuilder paramMenuBuilder, MenuItemImpl paramMenuItemImpl) {
    return false;
  }
  
  public boolean flagActionItems() {
    return false;
  }
  
  public MenuItemImpl getCheckedItem() {
    return this.adapter.getCheckedItem();
  }
  
  public int getDividerInsetEnd() {
    return this.dividerInsetEnd;
  }
  
  public int getDividerInsetStart() {
    return this.dividerInsetStart;
  }
  
  public int getHeaderCount() {
    return this.headerLayout.getChildCount();
  }
  
  public View getHeaderView(int paramInt) {
    return this.headerLayout.getChildAt(paramInt);
  }
  
  public int getId() {
    return this.id;
  }
  
  public Drawable getItemBackground() {
    return this.itemBackground;
  }
  
  public int getItemHorizontalPadding() {
    return this.itemHorizontalPadding;
  }
  
  public int getItemIconPadding() {
    return this.itemIconPadding;
  }
  
  public int getItemMaxLines() {
    return this.itemMaxLines;
  }
  
  public ColorStateList getItemTextColor() {
    return this.textColor;
  }
  
  public ColorStateList getItemTintList() {
    return this.iconTintList;
  }
  
  public int getItemVerticalPadding() {
    return this.itemVerticalPadding;
  }
  
  public MenuView getMenuView(ViewGroup paramViewGroup) {
    if (this.menuView == null) {
      NavigationMenuView navigationMenuView = (NavigationMenuView)this.layoutInflater.inflate(R.layout.design_navigation_menu, paramViewGroup, false);
      this.menuView = navigationMenuView;
      navigationMenuView.setAccessibilityDelegateCompat(new NavigationMenuViewAccessibilityDelegate(this.menuView));
      if (this.adapter == null) {
        NavigationMenuAdapter navigationMenuAdapter = new NavigationMenuAdapter();
        this.adapter = navigationMenuAdapter;
        navigationMenuAdapter.setHasStableIds(true);
      } 
      int i = this.overScrollMode;
      if (i != -1)
        this.menuView.setOverScrollMode(i); 
      LinearLayout linearLayout = (LinearLayout)this.layoutInflater.inflate(R.layout.design_navigation_item_header, (ViewGroup)this.menuView, false);
      this.headerLayout = linearLayout;
      linearLayout.setImportantForAccessibility(2);
      this.menuView.setAdapter(this.adapter);
    } 
    return this.menuView;
  }
  
  public int getSubheaderInsetEnd() {
    return this.subheaderInsetEnd;
  }
  
  public int getSubheaderInsetStart() {
    return this.subheaderInsetStart;
  }
  
  public View inflateHeaderView(int paramInt) {
    View view = this.layoutInflater.inflate(paramInt, (ViewGroup)this.headerLayout, false);
    addHeaderView(view);
    return view;
  }
  
  public void initForMenu(Context paramContext, MenuBuilder paramMenuBuilder) {
    this.layoutInflater = LayoutInflater.from(paramContext);
    this.menu = paramMenuBuilder;
    this.paddingSeparator = paramContext.getResources().getDimensionPixelOffset(R.dimen.design_navigation_separator_vertical_padding);
  }
  
  public boolean isBehindStatusBar() {
    return this.isBehindStatusBar;
  }
  
  public void onCloseMenu(MenuBuilder paramMenuBuilder, boolean paramBoolean) {
    MenuPresenter.Callback callback = this.callback;
    if (callback != null)
      callback.onCloseMenu(paramMenuBuilder, paramBoolean); 
  }
  
  public void onRestoreInstanceState(Parcelable paramParcelable) {
    if (paramParcelable instanceof Bundle) {
      Bundle bundle1 = (Bundle)paramParcelable;
      SparseArray sparseArray2 = bundle1.getSparseParcelableArray("android:menu:list");
      if (sparseArray2 != null)
        this.menuView.restoreHierarchyState(sparseArray2); 
      Bundle bundle2 = bundle1.getBundle("android:menu:adapter");
      if (bundle2 != null)
        this.adapter.restoreInstanceState(bundle2); 
      SparseArray sparseArray1 = bundle1.getSparseParcelableArray("android:menu:header");
      if (sparseArray1 != null)
        this.headerLayout.restoreHierarchyState(sparseArray1); 
    } 
  }
  
  public Parcelable onSaveInstanceState() {
    Bundle bundle = new Bundle();
    if (this.menuView != null) {
      SparseArray sparseArray = new SparseArray();
      this.menuView.saveHierarchyState(sparseArray);
      bundle.putSparseParcelableArray("android:menu:list", sparseArray);
    } 
    NavigationMenuAdapter navigationMenuAdapter = this.adapter;
    if (navigationMenuAdapter != null)
      bundle.putBundle("android:menu:adapter", navigationMenuAdapter.createInstanceState()); 
    if (this.headerLayout != null) {
      SparseArray sparseArray = new SparseArray();
      this.headerLayout.saveHierarchyState(sparseArray);
      bundle.putSparseParcelableArray("android:menu:header", sparseArray);
    } 
    return (Parcelable)bundle;
  }
  
  public boolean onSubMenuSelected(SubMenuBuilder paramSubMenuBuilder) {
    return false;
  }
  
  public void removeHeaderView(View paramView) {
    this.headerLayout.removeView(paramView);
    if (!hasHeader()) {
      NavigationMenuView navigationMenuView = this.menuView;
      navigationMenuView.setPadding(0, this.paddingTopDefault, 0, navigationMenuView.getPaddingBottom());
    } 
  }
  
  public void setBehindStatusBar(boolean paramBoolean) {
    if (this.isBehindStatusBar != paramBoolean) {
      this.isBehindStatusBar = paramBoolean;
      updateTopPadding();
    } 
  }
  
  public void setCallback(MenuPresenter.Callback paramCallback) {
    this.callback = paramCallback;
  }
  
  public void setCheckedItem(MenuItemImpl paramMenuItemImpl) {
    this.adapter.setCheckedItem(paramMenuItemImpl);
  }
  
  public void setDividerInsetEnd(int paramInt) {
    this.dividerInsetEnd = paramInt;
    updateAllDividerMenuItems();
  }
  
  public void setDividerInsetStart(int paramInt) {
    this.dividerInsetStart = paramInt;
    updateAllDividerMenuItems();
  }
  
  public void setId(int paramInt) {
    this.id = paramInt;
  }
  
  public void setItemBackground(Drawable paramDrawable) {
    this.itemBackground = paramDrawable;
    updateAllTextMenuItems();
  }
  
  public void setItemForeground(RippleDrawable paramRippleDrawable) {
    this.itemForeground = paramRippleDrawable;
    updateAllTextMenuItems();
  }
  
  public void setItemHorizontalPadding(int paramInt) {
    this.itemHorizontalPadding = paramInt;
    updateAllTextMenuItems();
  }
  
  public void setItemIconPadding(int paramInt) {
    this.itemIconPadding = paramInt;
    updateAllTextMenuItems();
  }
  
  public void setItemIconSize(int paramInt) {
    if (this.itemIconSize != paramInt) {
      this.itemIconSize = paramInt;
      this.hasCustomItemIconSize = true;
      updateAllTextMenuItems();
    } 
  }
  
  public void setItemIconTintList(ColorStateList paramColorStateList) {
    this.iconTintList = paramColorStateList;
    updateAllTextMenuItems();
  }
  
  public void setItemMaxLines(int paramInt) {
    this.itemMaxLines = paramInt;
    updateAllTextMenuItems();
  }
  
  public void setItemTextAppearance(int paramInt) {
    this.textAppearance = paramInt;
    updateAllTextMenuItems();
  }
  
  public void setItemTextAppearanceActiveBoldEnabled(boolean paramBoolean) {
    this.textAppearanceActiveBoldEnabled = paramBoolean;
    updateAllTextMenuItems();
  }
  
  public void setItemTextColor(ColorStateList paramColorStateList) {
    this.textColor = paramColorStateList;
    updateAllTextMenuItems();
  }
  
  public void setItemVerticalPadding(int paramInt) {
    this.itemVerticalPadding = paramInt;
    updateAllTextMenuItems();
  }
  
  public void setOverScrollMode(int paramInt) {
    this.overScrollMode = paramInt;
    NavigationMenuView navigationMenuView = this.menuView;
    if (navigationMenuView != null)
      navigationMenuView.setOverScrollMode(paramInt); 
  }
  
  public void setSubheaderColor(ColorStateList paramColorStateList) {
    this.subheaderColor = paramColorStateList;
    updateAllSubHeaderMenuItems();
  }
  
  public void setSubheaderInsetEnd(int paramInt) {
    this.subheaderInsetEnd = paramInt;
    updateAllSubHeaderMenuItems();
  }
  
  public void setSubheaderInsetStart(int paramInt) {
    this.subheaderInsetStart = paramInt;
    updateAllSubHeaderMenuItems();
  }
  
  public void setSubheaderTextAppearance(int paramInt) {
    this.subheaderTextAppearance = paramInt;
    updateAllSubHeaderMenuItems();
  }
  
  public void setUpdateSuspended(boolean paramBoolean) {
    NavigationMenuAdapter navigationMenuAdapter = this.adapter;
    if (navigationMenuAdapter != null)
      navigationMenuAdapter.setUpdateSuspended(paramBoolean); 
  }
  
  public void updateMenuView(boolean paramBoolean) {
    NavigationMenuAdapter navigationMenuAdapter = this.adapter;
    if (navigationMenuAdapter != null)
      navigationMenuAdapter.update(); 
  }
  
  private static class HeaderViewHolder extends ViewHolder {
    public HeaderViewHolder(View param1View) {
      super(param1View);
    }
  }
  
  private class NavigationMenuAdapter extends RecyclerView.Adapter<ViewHolder> {
    private static final String STATE_ACTION_VIEWS = "android:menu:action_views";
    
    private static final String STATE_CHECKED_ITEM = "android:menu:checked";
    
    private static final int VIEW_TYPE_HEADER = 3;
    
    private static final int VIEW_TYPE_NORMAL = 0;
    
    private static final int VIEW_TYPE_SEPARATOR = 2;
    
    private static final int VIEW_TYPE_SUBHEADER = 1;
    
    private MenuItemImpl checkedItem;
    
    private final ArrayList<NavigationMenuPresenter.NavigationMenuItem> items = new ArrayList<>();
    
    final NavigationMenuPresenter this$0;
    
    private boolean updateSuspended;
    
    NavigationMenuAdapter() {
      prepareMenuItems();
    }
    
    private int adjustItemPositionForA11yDelegate(int param1Int) {
      // Byte code:
      //   0: iconst_0
      //   1: istore_2
      //   2: iload_1
      //   3: istore_3
      //   4: iload_2
      //   5: iload_1
      //   6: if_icmpge -> 56
      //   9: aload_0
      //   10: getfield this$0 : Lcom/google/android/material/internal/NavigationMenuPresenter;
      //   13: getfield adapter : Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;
      //   16: iload_2
      //   17: invokevirtual getItemViewType : (I)I
      //   20: iconst_2
      //   21: if_icmpeq -> 42
      //   24: iload_3
      //   25: istore #4
      //   27: aload_0
      //   28: getfield this$0 : Lcom/google/android/material/internal/NavigationMenuPresenter;
      //   31: getfield adapter : Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;
      //   34: iload_2
      //   35: invokevirtual getItemViewType : (I)I
      //   38: iconst_3
      //   39: if_icmpne -> 47
      //   42: iload_3
      //   43: iconst_1
      //   44: isub
      //   45: istore #4
      //   47: iinc #2, 1
      //   50: iload #4
      //   52: istore_3
      //   53: goto -> 4
      //   56: iload_3
      //   57: ireturn
    }
    
    private void appendTransparentIconIfMissing(int param1Int1, int param1Int2) {
      while (param1Int1 < param1Int2) {
        ((NavigationMenuPresenter.NavigationMenuTextItem)this.items.get(param1Int1)).needsEmptyIcon = true;
        param1Int1++;
      } 
    }
    
    private void prepareMenuItems() {
      if (this.updateSuspended)
        return; 
      this.updateSuspended = true;
      this.items.clear();
      this.items.add(new NavigationMenuPresenter.NavigationMenuHeaderItem());
      int m = NavigationMenuPresenter.this.menu.getVisibleItems().size();
      int k = -1;
      byte b = 0;
      int j = 0;
      for (int i = j; b < m; i = n) {
        int n;
        int i1;
        int i2;
        MenuItemImpl menuItemImpl = NavigationMenuPresenter.this.menu.getVisibleItems().get(b);
        if (menuItemImpl.isChecked())
          setCheckedItem(menuItemImpl); 
        if (menuItemImpl.isCheckable())
          menuItemImpl.setExclusiveCheckable(false); 
        if (menuItemImpl.hasSubMenu()) {
          SubMenu subMenu = menuItemImpl.getSubMenu();
          i2 = k;
          i1 = j;
          n = i;
          if (subMenu.hasVisibleItems()) {
            if (b != 0)
              this.items.add(new NavigationMenuPresenter.NavigationMenuSeparatorItem(NavigationMenuPresenter.this.paddingSeparator, 0)); 
            this.items.add(new NavigationMenuPresenter.NavigationMenuTextItem(menuItemImpl));
            int i4 = this.items.size();
            i2 = subMenu.size();
            i1 = 0;
            int i3;
            for (i3 = 0; i1 < i2; i3 = n) {
              menuItemImpl = (MenuItemImpl)subMenu.getItem(i1);
              n = i3;
              if (menuItemImpl.isVisible()) {
                n = i3;
                if (!i3) {
                  n = i3;
                  if (menuItemImpl.getIcon() != null)
                    n = 1; 
                } 
                if (menuItemImpl.isCheckable())
                  menuItemImpl.setExclusiveCheckable(false); 
                if (menuItemImpl.isChecked())
                  setCheckedItem(menuItemImpl); 
                this.items.add(new NavigationMenuPresenter.NavigationMenuTextItem(menuItemImpl));
              } 
              i1++;
            } 
            i2 = k;
            i1 = j;
            n = i;
            if (i3 != 0) {
              appendTransparentIconIfMissing(i4, this.items.size());
              i2 = k;
              i1 = j;
              n = i;
            } 
          } 
        } else {
          int i3;
          i2 = menuItemImpl.getGroupId();
          if (i2 != k) {
            j = this.items.size();
            if (menuItemImpl.getIcon() != null) {
              i = 1;
            } else {
              i = 0;
            } 
            i3 = i;
            n = j;
            if (b != 0) {
              n = j + 1;
              this.items.add(new NavigationMenuPresenter.NavigationMenuSeparatorItem(NavigationMenuPresenter.this.paddingSeparator, NavigationMenuPresenter.this.paddingSeparator));
              i3 = i;
            } 
          } else {
            i3 = j;
            n = i;
            if (j == 0) {
              i3 = j;
              n = i;
              if (menuItemImpl.getIcon() != null) {
                appendTransparentIconIfMissing(i, this.items.size());
                i3 = 1;
                n = i;
              } 
            } 
          } 
          NavigationMenuPresenter.NavigationMenuTextItem navigationMenuTextItem = new NavigationMenuPresenter.NavigationMenuTextItem(menuItemImpl);
          navigationMenuTextItem.needsEmptyIcon = i3;
          this.items.add(navigationMenuTextItem);
          i1 = i3;
        } 
        b++;
        k = i2;
        j = i1;
      } 
      this.updateSuspended = false;
    }
    
    private void setAccessibilityDelegate(View param1View, final int position, final boolean isHeader) {
      ViewCompat.setAccessibilityDelegate(param1View, new AccessibilityDelegateCompat() {
            final NavigationMenuPresenter.NavigationMenuAdapter this$1;
            
            final boolean val$isHeader;
            
            final int val$position;
            
            public void onInitializeAccessibilityNodeInfo(View param2View, AccessibilityNodeInfoCompat param2AccessibilityNodeInfoCompat) {
              super.onInitializeAccessibilityNodeInfo(param2View, param2AccessibilityNodeInfoCompat);
              param2AccessibilityNodeInfoCompat.setCollectionItemInfo(AccessibilityNodeInfoCompat.CollectionItemInfoCompat.obtain(NavigationMenuPresenter.NavigationMenuAdapter.this.adjustItemPositionForA11yDelegate(position), 1, 1, 1, isHeader, param2View.isSelected()));
            }
          });
    }
    
    private void updateAllDividerMenuItems() {
      for (byte b = 0; b < this.items.size(); b++) {
        if (this.items.get(b) instanceof NavigationMenuPresenter.NavigationMenuSeparatorItem)
          notifyItemChanged(b); 
      } 
    }
    
    private void updateAllSubHeaderMenuItems() {
      for (byte b = 0; b < this.items.size(); b++) {
        if (this.items.get(b) instanceof NavigationMenuPresenter.NavigationMenuTextItem && getItemViewType(b) == 1)
          notifyItemChanged(b); 
      } 
    }
    
    private void updateAllTextMenuItems() {
      for (byte b = 0; b < this.items.size(); b++) {
        if (this.items.get(b) instanceof NavigationMenuPresenter.NavigationMenuTextItem && getItemViewType(b) == 0)
          notifyItemChanged(b); 
      } 
    }
    
    public Bundle createInstanceState() {
      Bundle bundle = new Bundle();
      MenuItemImpl menuItemImpl = this.checkedItem;
      if (menuItemImpl != null)
        bundle.putInt("android:menu:checked", menuItemImpl.getItemId()); 
      SparseArray sparseArray = new SparseArray();
      int i = this.items.size();
      for (byte b = 0; b < i; b++) {
        NavigationMenuPresenter.NavigationMenuItem navigationMenuItem = this.items.get(b);
        if (navigationMenuItem instanceof NavigationMenuPresenter.NavigationMenuTextItem) {
          MenuItemImpl menuItemImpl1 = ((NavigationMenuPresenter.NavigationMenuTextItem)navigationMenuItem).getMenuItem();
          if (menuItemImpl1 != null) {
            View view = menuItemImpl1.getActionView();
          } else {
            navigationMenuItem = null;
          } 
          if (navigationMenuItem != null) {
            ParcelableSparseArray parcelableSparseArray = new ParcelableSparseArray();
            navigationMenuItem.saveHierarchyState(parcelableSparseArray);
            sparseArray.put(menuItemImpl1.getItemId(), parcelableSparseArray);
          } 
        } 
      } 
      bundle.putSparseParcelableArray("android:menu:action_views", sparseArray);
      return bundle;
    }
    
    public MenuItemImpl getCheckedItem() {
      return this.checkedItem;
    }
    
    public int getItemCount() {
      return this.items.size();
    }
    
    public long getItemId(int param1Int) {
      return param1Int;
    }
    
    public int getItemViewType(int param1Int) {
      NavigationMenuPresenter.NavigationMenuItem navigationMenuItem = this.items.get(param1Int);
      if (navigationMenuItem instanceof NavigationMenuPresenter.NavigationMenuSeparatorItem)
        return 2; 
      if (navigationMenuItem instanceof NavigationMenuPresenter.NavigationMenuHeaderItem)
        return 3; 
      if (navigationMenuItem instanceof NavigationMenuPresenter.NavigationMenuTextItem)
        return ((NavigationMenuPresenter.NavigationMenuTextItem)navigationMenuItem).getMenuItem().hasSubMenu() ? 1 : 0; 
      throw new RuntimeException("Unknown item type.");
    }
    
    int getRowCount() {
      // Byte code:
      //   0: iconst_0
      //   1: istore_1
      //   2: iconst_0
      //   3: istore_2
      //   4: iload_1
      //   5: aload_0
      //   6: getfield this$0 : Lcom/google/android/material/internal/NavigationMenuPresenter;
      //   9: getfield adapter : Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;
      //   12: invokevirtual getItemCount : ()I
      //   15: if_icmpge -> 56
      //   18: aload_0
      //   19: getfield this$0 : Lcom/google/android/material/internal/NavigationMenuPresenter;
      //   22: getfield adapter : Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;
      //   25: iload_1
      //   26: invokevirtual getItemViewType : (I)I
      //   29: istore #4
      //   31: iload #4
      //   33: ifeq -> 44
      //   36: iload_2
      //   37: istore_3
      //   38: iload #4
      //   40: iconst_1
      //   41: if_icmpne -> 48
      //   44: iload_2
      //   45: iconst_1
      //   46: iadd
      //   47: istore_3
      //   48: iinc #1, 1
      //   51: iload_3
      //   52: istore_2
      //   53: goto -> 4
      //   56: iload_2
      //   57: ireturn
    }
    
    public void onBindViewHolder(NavigationMenuPresenter.ViewHolder param1ViewHolder, int param1Int) {
      TextView textView;
      int i = getItemViewType(param1Int);
      if (i != 0) {
        if (i != 1) {
          if (i == 2) {
            NavigationMenuPresenter.NavigationMenuSeparatorItem navigationMenuSeparatorItem = (NavigationMenuPresenter.NavigationMenuSeparatorItem)this.items.get(param1Int);
            param1ViewHolder.itemView.setPaddingRelative(NavigationMenuPresenter.this.dividerInsetStart, navigationMenuSeparatorItem.getPaddingTop(), NavigationMenuPresenter.this.dividerInsetEnd, navigationMenuSeparatorItem.getPaddingBottom());
          } 
        } else {
          textView = (TextView)param1ViewHolder.itemView;
          textView.setText(((NavigationMenuPresenter.NavigationMenuTextItem)this.items.get(param1Int)).getMenuItem().getTitle());
          TextViewCompat.setTextAppearance(textView, NavigationMenuPresenter.this.subheaderTextAppearance);
          textView.setPaddingRelative(NavigationMenuPresenter.this.subheaderInsetStart, textView.getPaddingTop(), NavigationMenuPresenter.this.subheaderInsetEnd, textView.getPaddingBottom());
          if (NavigationMenuPresenter.this.subheaderColor != null)
            textView.setTextColor(NavigationMenuPresenter.this.subheaderColor); 
          setAccessibilityDelegate((View)textView, param1Int, true);
        } 
      } else {
        NavigationMenuItemView navigationMenuItemView = (NavigationMenuItemView)((NavigationMenuPresenter.ViewHolder)textView).itemView;
        navigationMenuItemView.setIconTintList(NavigationMenuPresenter.this.iconTintList);
        navigationMenuItemView.setTextAppearance(NavigationMenuPresenter.this.textAppearance);
        if (NavigationMenuPresenter.this.textColor != null)
          navigationMenuItemView.setTextColor(NavigationMenuPresenter.this.textColor); 
        if (NavigationMenuPresenter.this.itemBackground != null) {
          Drawable drawable = NavigationMenuPresenter.this.itemBackground.getConstantState().newDrawable();
        } else {
          textView = null;
        } 
        navigationMenuItemView.setBackground((Drawable)textView);
        if (NavigationMenuPresenter.this.itemForeground != null)
          navigationMenuItemView.setForeground(NavigationMenuPresenter.this.itemForeground.getConstantState().newDrawable()); 
        NavigationMenuPresenter.NavigationMenuTextItem navigationMenuTextItem = (NavigationMenuPresenter.NavigationMenuTextItem)this.items.get(param1Int);
        navigationMenuItemView.setNeedsEmptyIcon(navigationMenuTextItem.needsEmptyIcon);
        navigationMenuItemView.setPadding(NavigationMenuPresenter.this.itemHorizontalPadding, NavigationMenuPresenter.this.itemVerticalPadding, NavigationMenuPresenter.this.itemHorizontalPadding, NavigationMenuPresenter.this.itemVerticalPadding);
        navigationMenuItemView.setIconPadding(NavigationMenuPresenter.this.itemIconPadding);
        if (NavigationMenuPresenter.this.hasCustomItemIconSize)
          navigationMenuItemView.setIconSize(NavigationMenuPresenter.this.itemIconSize); 
        navigationMenuItemView.setMaxLines(NavigationMenuPresenter.this.itemMaxLines);
        navigationMenuItemView.initialize(navigationMenuTextItem.getMenuItem(), NavigationMenuPresenter.this.textAppearanceActiveBoldEnabled);
        setAccessibilityDelegate((View)navigationMenuItemView, param1Int, false);
      } 
    }
    
    public NavigationMenuPresenter.ViewHolder onCreateViewHolder(ViewGroup param1ViewGroup, int param1Int) {
      return (NavigationMenuPresenter.ViewHolder)((param1Int != 0) ? ((param1Int != 1) ? ((param1Int != 2) ? ((param1Int != 3) ? null : new NavigationMenuPresenter.HeaderViewHolder((View)NavigationMenuPresenter.this.headerLayout)) : new NavigationMenuPresenter.SeparatorViewHolder(NavigationMenuPresenter.this.layoutInflater, param1ViewGroup)) : new NavigationMenuPresenter.SubheaderViewHolder(NavigationMenuPresenter.this.layoutInflater, param1ViewGroup)) : new NavigationMenuPresenter.NormalViewHolder(NavigationMenuPresenter.this.layoutInflater, param1ViewGroup, NavigationMenuPresenter.this.onClickListener));
    }
    
    public void onViewRecycled(NavigationMenuPresenter.ViewHolder param1ViewHolder) {
      if (param1ViewHolder instanceof NavigationMenuPresenter.NormalViewHolder)
        ((NavigationMenuItemView)param1ViewHolder.itemView).recycle(); 
    }
    
    public void restoreInstanceState(Bundle param1Bundle) {
      byte b = 0;
      int i = param1Bundle.getInt("android:menu:checked", 0);
      if (i != 0) {
        this.updateSuspended = true;
        int j = this.items.size();
        for (byte b1 = 0; b1 < j; b1++) {
          NavigationMenuPresenter.NavigationMenuItem navigationMenuItem = this.items.get(b1);
          if (navigationMenuItem instanceof NavigationMenuPresenter.NavigationMenuTextItem) {
            MenuItemImpl menuItemImpl = ((NavigationMenuPresenter.NavigationMenuTextItem)navigationMenuItem).getMenuItem();
            if (menuItemImpl != null && menuItemImpl.getItemId() == i) {
              setCheckedItem(menuItemImpl);
              break;
            } 
          } 
        } 
        this.updateSuspended = false;
        prepareMenuItems();
      } 
      SparseArray sparseArray = param1Bundle.getSparseParcelableArray("android:menu:action_views");
      if (sparseArray != null) {
        i = this.items.size();
        for (byte b1 = b; b1 < i; b1++) {
          NavigationMenuPresenter.NavigationMenuItem navigationMenuItem = this.items.get(b1);
          if (navigationMenuItem instanceof NavigationMenuPresenter.NavigationMenuTextItem) {
            MenuItemImpl menuItemImpl = ((NavigationMenuPresenter.NavigationMenuTextItem)navigationMenuItem).getMenuItem();
            if (menuItemImpl != null) {
              View view = menuItemImpl.getActionView();
              if (view != null) {
                ParcelableSparseArray parcelableSparseArray = (ParcelableSparseArray)sparseArray.get(menuItemImpl.getItemId());
                if (parcelableSparseArray != null)
                  view.restoreHierarchyState(parcelableSparseArray); 
              } 
            } 
          } 
        } 
      } 
    }
    
    public void setCheckedItem(MenuItemImpl param1MenuItemImpl) {
      if (this.checkedItem != param1MenuItemImpl && param1MenuItemImpl.isCheckable()) {
        MenuItemImpl menuItemImpl = this.checkedItem;
        if (menuItemImpl != null)
          menuItemImpl.setChecked(false); 
        this.checkedItem = param1MenuItemImpl;
        param1MenuItemImpl.setChecked(true);
      } 
    }
    
    public void setUpdateSuspended(boolean param1Boolean) {
      this.updateSuspended = param1Boolean;
    }
    
    public void update() {
      int i = this.items.size();
      prepareMenuItems();
      notifyDataSetChanged();
      if (i == this.items.size())
        notifyItemRangeChanged(0, this.items.size()); 
    }
  }
  
  class null extends AccessibilityDelegateCompat {
    final NavigationMenuPresenter.NavigationMenuAdapter this$1;
    
    final boolean val$isHeader;
    
    final int val$position;
    
    public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
      super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
      param1AccessibilityNodeInfoCompat.setCollectionItemInfo(AccessibilityNodeInfoCompat.CollectionItemInfoCompat.obtain(this.this$1.adjustItemPositionForA11yDelegate(position), 1, 1, 1, isHeader, param1View.isSelected()));
    }
  }
  
  private static class NavigationMenuHeaderItem implements NavigationMenuItem {}
  
  private static interface NavigationMenuItem {}
  
  private static class NavigationMenuSeparatorItem implements NavigationMenuItem {
    private final int paddingBottom;
    
    private final int paddingTop;
    
    public NavigationMenuSeparatorItem(int param1Int1, int param1Int2) {
      this.paddingTop = param1Int1;
      this.paddingBottom = param1Int2;
    }
    
    public int getPaddingBottom() {
      return this.paddingBottom;
    }
    
    public int getPaddingTop() {
      return this.paddingTop;
    }
  }
  
  private static class NavigationMenuTextItem implements NavigationMenuItem {
    private final MenuItemImpl menuItem;
    
    boolean needsEmptyIcon;
    
    NavigationMenuTextItem(MenuItemImpl param1MenuItemImpl) {
      this.menuItem = param1MenuItemImpl;
    }
    
    public MenuItemImpl getMenuItem() {
      return this.menuItem;
    }
  }
  
  private class NavigationMenuViewAccessibilityDelegate extends RecyclerViewAccessibilityDelegate {
    final NavigationMenuPresenter this$0;
    
    NavigationMenuViewAccessibilityDelegate(RecyclerView param1RecyclerView) {
      super(param1RecyclerView);
    }
    
    public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
      super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
      param1AccessibilityNodeInfoCompat.setCollectionInfo(AccessibilityNodeInfoCompat.CollectionInfoCompat.obtain(NavigationMenuPresenter.this.adapter.getRowCount(), 1, false));
    }
  }
  
  private static class NormalViewHolder extends ViewHolder {
    public NormalViewHolder(LayoutInflater param1LayoutInflater, ViewGroup param1ViewGroup, View.OnClickListener param1OnClickListener) {
      super(param1LayoutInflater.inflate(R.layout.design_navigation_item, param1ViewGroup, false));
      this.itemView.setOnClickListener(param1OnClickListener);
    }
  }
  
  private static class SeparatorViewHolder extends ViewHolder {
    public SeparatorViewHolder(LayoutInflater param1LayoutInflater, ViewGroup param1ViewGroup) {
      super(param1LayoutInflater.inflate(R.layout.design_navigation_item_separator, param1ViewGroup, false));
    }
  }
  
  private static class SubheaderViewHolder extends ViewHolder {
    public SubheaderViewHolder(LayoutInflater param1LayoutInflater, ViewGroup param1ViewGroup) {
      super(param1LayoutInflater.inflate(R.layout.design_navigation_item_subheader, param1ViewGroup, false));
    }
  }
  
  private static abstract class ViewHolder extends RecyclerView.ViewHolder {
    public ViewHolder(View param1View) {
      super(param1View);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\NavigationMenuPresenter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */