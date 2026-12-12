package com.ashokvarma.bottomnavigation;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import androidx.core.content.ContextCompat;

public class BottomNavigationItem {
  private boolean inActiveIconAvailable = false;
  
  private int mActiveColor;
  
  private String mActiveColorCode;
  
  private int mActiveColorResource;
  
  private BadgeItem mBadgeItem;
  
  private Drawable mIcon;
  
  private int mIconResource;
  
  private int mInActiveColor;
  
  private String mInActiveColorCode;
  
  private int mInActiveColorResource;
  
  private Drawable mInactiveIcon;
  
  private int mInactiveIconResource;
  
  private String mTitle;
  
  private int mTitleResource;
  
  public BottomNavigationItem(int paramInt1, int paramInt2) {
    this.mIconResource = paramInt1;
    this.mTitleResource = paramInt2;
  }
  
  public BottomNavigationItem(int paramInt, String paramString) {
    this.mIconResource = paramInt;
    this.mTitle = paramString;
  }
  
  public BottomNavigationItem(Drawable paramDrawable, int paramInt) {
    this.mIcon = paramDrawable;
    this.mTitleResource = paramInt;
  }
  
  public BottomNavigationItem(Drawable paramDrawable, String paramString) {
    this.mIcon = paramDrawable;
    this.mTitle = paramString;
  }
  
  int getActiveColor(Context paramContext) {
    int i = this.mActiveColorResource;
    if (i != 0)
      return ContextCompat.getColor(paramContext, i); 
    if (!TextUtils.isEmpty(this.mActiveColorCode))
      return Color.parseColor(this.mActiveColorCode); 
    i = this.mActiveColor;
    return (i != 0) ? i : 0;
  }
  
  BadgeItem getBadgeItem() {
    return this.mBadgeItem;
  }
  
  Drawable getIcon(Context paramContext) {
    int i = this.mIconResource;
    return (i != 0) ? ContextCompat.getDrawable(paramContext, i) : this.mIcon;
  }
  
  int getInActiveColor(Context paramContext) {
    int i = this.mInActiveColorResource;
    if (i != 0)
      return ContextCompat.getColor(paramContext, i); 
    if (!TextUtils.isEmpty(this.mInActiveColorCode))
      return Color.parseColor(this.mInActiveColorCode); 
    i = this.mInActiveColor;
    return (i != 0) ? i : 0;
  }
  
  Drawable getInactiveIcon(Context paramContext) {
    int i = this.mInactiveIconResource;
    return (i != 0) ? ContextCompat.getDrawable(paramContext, i) : this.mInactiveIcon;
  }
  
  String getTitle(Context paramContext) {
    int i = this.mTitleResource;
    return (i != 0) ? paramContext.getString(i) : this.mTitle;
  }
  
  boolean isInActiveIconAvailable() {
    return this.inActiveIconAvailable;
  }
  
  public BottomNavigationItem setActiveColor(int paramInt) {
    this.mActiveColor = paramInt;
    return this;
  }
  
  public BottomNavigationItem setActiveColor(String paramString) {
    this.mActiveColorCode = paramString;
    return this;
  }
  
  public BottomNavigationItem setActiveColorResource(int paramInt) {
    this.mActiveColorResource = paramInt;
    return this;
  }
  
  public BottomNavigationItem setBadgeItem(ShapeBadgeItem paramShapeBadgeItem) {
    this.mBadgeItem = paramShapeBadgeItem;
    return this;
  }
  
  public BottomNavigationItem setBadgeItem(TextBadgeItem paramTextBadgeItem) {
    this.mBadgeItem = paramTextBadgeItem;
    return this;
  }
  
  public BottomNavigationItem setInActiveColor(int paramInt) {
    this.mInActiveColor = paramInt;
    return this;
  }
  
  public BottomNavigationItem setInActiveColor(String paramString) {
    this.mInActiveColorCode = paramString;
    return this;
  }
  
  public BottomNavigationItem setInActiveColorResource(int paramInt) {
    this.mInActiveColorResource = paramInt;
    return this;
  }
  
  public BottomNavigationItem setInactiveIcon(Drawable paramDrawable) {
    if (paramDrawable != null) {
      this.mInactiveIcon = paramDrawable;
      this.inActiveIconAvailable = true;
    } 
    return this;
  }
  
  public BottomNavigationItem setInactiveIconResource(int paramInt) {
    this.mInactiveIconResource = paramInt;
    this.inActiveIconAvailable = true;
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ashokvarma\bottomnavigation\BottomNavigationItem.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */