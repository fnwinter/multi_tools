package com.google.android.material.navigation;

import androidx.appcompat.view.menu.MenuView;

public interface NavigationBarMenuItemView extends MenuView.ItemView {
  boolean isExpanded();
  
  boolean isOnlyVisibleWhenExpanded();
  
  void setExpanded(boolean paramBoolean);
  
  void setOnlyShowWhenExpanded(boolean paramBoolean);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\navigation\NavigationBarMenuItemView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */