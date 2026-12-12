package com.google.android.material.navigation;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.appcompat.view.menu.MenuItemImpl;
import com.google.android.material.R;

public class NavigationBarDividerView extends FrameLayout implements NavigationBarMenuItemView {
  private boolean dividersEnabled;
  
  private boolean expanded;
  
  boolean onlyShowWhenExpanded;
  
  NavigationBarDividerView(Context paramContext) {
    super(paramContext);
    LayoutInflater.from(paramContext).inflate(R.layout.m3_navigation_menu_divider, (ViewGroup)this, true);
    updateVisibility();
  }
  
  public MenuItemImpl getItemData() {
    return null;
  }
  
  public void initialize(MenuItemImpl paramMenuItemImpl, int paramInt) {
    updateVisibility();
  }
  
  public boolean isExpanded() {
    return this.expanded;
  }
  
  public boolean isOnlyVisibleWhenExpanded() {
    return this.onlyShowWhenExpanded;
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, paramInt2);
  }
  
  public boolean prefersCondensedTitle() {
    return false;
  }
  
  public void setCheckable(boolean paramBoolean) {}
  
  public void setChecked(boolean paramBoolean) {}
  
  public void setDividersEnabled(boolean paramBoolean) {
    this.dividersEnabled = paramBoolean;
    updateVisibility();
  }
  
  public void setEnabled(boolean paramBoolean) {}
  
  public void setExpanded(boolean paramBoolean) {
    this.expanded = paramBoolean;
    updateVisibility();
  }
  
  public void setIcon(Drawable paramDrawable) {}
  
  public void setOnlyShowWhenExpanded(boolean paramBoolean) {
    this.onlyShowWhenExpanded = paramBoolean;
    updateVisibility();
  }
  
  public void setShortcut(boolean paramBoolean, char paramChar) {}
  
  public void setTitle(CharSequence paramCharSequence) {}
  
  public boolean showsIcon() {
    return false;
  }
  
  public void updateVisibility() {
    byte b;
    if (this.dividersEnabled && (this.expanded || !this.onlyShowWhenExpanded)) {
      b = 0;
    } else {
      b = 8;
    } 
    setVisibility(b);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\navigation\NavigationBarDividerView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */