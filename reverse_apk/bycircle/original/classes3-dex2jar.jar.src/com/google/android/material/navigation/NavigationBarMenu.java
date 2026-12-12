package com.google.android.material.navigation;

import android.content.Context;
import android.view.MenuItem;
import android.view.SubMenu;
import androidx.appcompat.view.menu.MenuBuilder;
import androidx.appcompat.view.menu.MenuItemImpl;

public final class NavigationBarMenu extends MenuBuilder {
  public static final int NO_MAX_ITEM_LIMIT = 2147483647;
  
  private final int maxItemCount;
  
  private final boolean subMenuSupported;
  
  private final Class<?> viewClass;
  
  public NavigationBarMenu(Context paramContext, Class<?> paramClass, int paramInt, boolean paramBoolean) {
    super(paramContext);
    this.viewClass = paramClass;
    this.maxItemCount = paramInt;
    this.subMenuSupported = paramBoolean;
  }
  
  protected MenuItem addInternal(int paramInt1, int paramInt2, int paramInt3, CharSequence paramCharSequence) {
    if (size() + 1 <= this.maxItemCount) {
      stopDispatchingItemsChanged();
      MenuItem menuItem = super.addInternal(paramInt1, paramInt2, paramInt3, paramCharSequence);
      startDispatchingItemsChanged();
      return menuItem;
    } 
    paramCharSequence = this.viewClass.getSimpleName();
    throw new IllegalArgumentException("Maximum number of items supported by " + paramCharSequence + " is " + this.maxItemCount + ". Limit can be checked with " + paramCharSequence + "#getMaxItemCount()");
  }
  
  public SubMenu addSubMenu(int paramInt1, int paramInt2, int paramInt3, CharSequence paramCharSequence) {
    if (this.subMenuSupported) {
      MenuItemImpl menuItemImpl = (MenuItemImpl)addInternal(paramInt1, paramInt2, paramInt3, paramCharSequence);
      NavigationBarSubMenu navigationBarSubMenu = new NavigationBarSubMenu(getContext(), this, menuItemImpl);
      menuItemImpl.setSubMenu(navigationBarSubMenu);
      return (SubMenu)navigationBarSubMenu;
    } 
    throw new UnsupportedOperationException(this.viewClass.getSimpleName() + " does not support submenus");
  }
  
  public int getMaxItemCount() {
    return this.maxItemCount;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\navigation\NavigationBarMenu.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */