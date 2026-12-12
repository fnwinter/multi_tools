package com.google.android.material.navigation;

import android.view.MenuItem;
import android.view.SubMenu;
import androidx.appcompat.view.menu.MenuBuilder;
import androidx.appcompat.view.menu.MenuPresenter;
import java.util.ArrayList;
import java.util.List;

public class NavigationBarMenuBuilder {
  private int contentItemCount = 0;
  
  private final List<MenuItem> items;
  
  private final MenuBuilder menuBuilder;
  
  private int visibleContentItemCount = 0;
  
  private int visibleMainItemCount = 0;
  
  NavigationBarMenuBuilder(MenuBuilder paramMenuBuilder) {
    this.menuBuilder = paramMenuBuilder;
    this.items = new ArrayList<>();
    refreshItems();
  }
  
  public int getContentItemCount() {
    return this.contentItemCount;
  }
  
  public MenuItem getItemAt(int paramInt) {
    return this.items.get(paramInt);
  }
  
  public int getVisibleContentItemCount() {
    return this.visibleContentItemCount;
  }
  
  public int getVisibleMainContentItemCount() {
    return this.visibleMainItemCount;
  }
  
  public boolean performItemAction(MenuItem paramMenuItem, MenuPresenter paramMenuPresenter, int paramInt) {
    return this.menuBuilder.performItemAction(paramMenuItem, paramMenuPresenter, paramInt);
  }
  
  public void refreshItems() {
    this.items.clear();
    this.contentItemCount = 0;
    this.visibleContentItemCount = 0;
    this.visibleMainItemCount = 0;
    for (byte b = 0; b < this.menuBuilder.size(); b++) {
      MenuItem menuItem = this.menuBuilder.getItem(b);
      if (menuItem.hasSubMenu()) {
        if (!this.items.isEmpty()) {
          List<MenuItem> list = this.items;
          if (!(list.get(list.size() - 1) instanceof DividerMenuItem) && menuItem.isVisible())
            this.items.add(new DividerMenuItem()); 
        } 
        this.items.add(menuItem);
        SubMenu subMenu = menuItem.getSubMenu();
        for (byte b1 = 0; b1 < subMenu.size(); b1++) {
          MenuItem menuItem1 = subMenu.getItem(b1);
          if (!menuItem.isVisible())
            menuItem1.setVisible(false); 
          this.items.add(menuItem1);
          this.contentItemCount++;
          if (menuItem1.isVisible())
            this.visibleContentItemCount++; 
        } 
        this.items.add(new DividerMenuItem());
      } else {
        this.items.add(menuItem);
        this.contentItemCount++;
        if (menuItem.isVisible()) {
          this.visibleContentItemCount++;
          this.visibleMainItemCount++;
        } 
      } 
    } 
    if (!this.items.isEmpty()) {
      List<MenuItem> list = this.items;
      if (list.get(list.size() - 1) instanceof DividerMenuItem) {
        list = this.items;
        list.remove(list.size() - 1);
      } 
    } 
  }
  
  public int size() {
    return this.items.size();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\navigation\NavigationBarMenuBuilder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */