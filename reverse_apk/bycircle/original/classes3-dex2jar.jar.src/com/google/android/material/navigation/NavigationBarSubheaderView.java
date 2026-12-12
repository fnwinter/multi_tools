package com.google.android.material.navigation;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.appcompat.view.menu.MenuItemImpl;
import androidx.core.widget.TextViewCompat;
import com.google.android.material.R;

public class NavigationBarSubheaderView extends FrameLayout implements NavigationBarMenuItemView {
  private boolean expanded;
  
  private MenuItemImpl itemData;
  
  boolean onlyShowWhenExpanded;
  
  private final TextView subheaderLabel;
  
  private ColorStateList textColor;
  
  NavigationBarSubheaderView(Context paramContext) {
    super(paramContext);
    LayoutInflater.from(paramContext).inflate(R.layout.m3_navigation_menu_subheader, (ViewGroup)this, true);
    this.subheaderLabel = (TextView)findViewById(R.id.navigation_menu_subheader_label);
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
  
  public MenuItemImpl getItemData() {
    return this.itemData;
  }
  
  public void initialize(MenuItemImpl paramMenuItemImpl, int paramInt) {
    this.itemData = paramMenuItemImpl;
    paramMenuItemImpl.setCheckable(false);
    this.subheaderLabel.setText(paramMenuItemImpl.getTitle());
    updateVisibility();
  }
  
  public boolean isExpanded() {
    return this.expanded;
  }
  
  public boolean isOnlyVisibleWhenExpanded() {
    return this.onlyShowWhenExpanded;
  }
  
  public boolean prefersCondensedTitle() {
    return false;
  }
  
  public void setCheckable(boolean paramBoolean) {}
  
  public void setChecked(boolean paramBoolean) {}
  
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
  
  public void setTextAppearance(int paramInt) {
    TextViewCompat.setTextAppearance(this.subheaderLabel, paramInt);
    ColorStateList colorStateList = this.textColor;
    if (colorStateList != null)
      this.subheaderLabel.setTextColor(colorStateList); 
  }
  
  public void setTextColor(ColorStateList paramColorStateList) {
    this.textColor = paramColorStateList;
    if (paramColorStateList != null)
      this.subheaderLabel.setTextColor(paramColorStateList); 
  }
  
  public void setTitle(CharSequence paramCharSequence) {}
  
  public boolean showsIcon() {
    return false;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\navigation\NavigationBarSubheaderView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */