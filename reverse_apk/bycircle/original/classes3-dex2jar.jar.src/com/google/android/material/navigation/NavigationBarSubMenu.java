package com.google.android.material.navigation;

import android.content.Context;
import androidx.appcompat.view.menu.MenuBuilder;
import androidx.appcompat.view.menu.MenuItemImpl;
import androidx.appcompat.view.menu.SubMenuBuilder;

public class NavigationBarSubMenu extends SubMenuBuilder {
  public NavigationBarSubMenu(Context paramContext, NavigationBarMenu paramNavigationBarMenu, MenuItemImpl paramMenuItemImpl) {
    super(paramContext, paramNavigationBarMenu, paramMenuItemImpl);
  }
  
  public void onItemsChanged(boolean paramBoolean) {
    super.onItemsChanged(paramBoolean);
    ((MenuBuilder)getParentMenu()).onItemsChanged(paramBoolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\navigation\NavigationBarSubMenu.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */