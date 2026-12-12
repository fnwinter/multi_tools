package com.luck.picture.lib.style;

public class PictureSelectorStyle {
  private AlbumWindowStyle albumWindowStyle;
  
  private BottomNavBarStyle bottomBarStyle;
  
  private SelectMainStyle selectMainStyle;
  
  private TitleBarStyle titleBarStyle;
  
  private PictureWindowAnimationStyle windowAnimationStyle;
  
  public AlbumWindowStyle getAlbumWindowStyle() {
    AlbumWindowStyle albumWindowStyle2 = this.albumWindowStyle;
    AlbumWindowStyle albumWindowStyle1 = albumWindowStyle2;
    if (albumWindowStyle2 == null)
      albumWindowStyle1 = new AlbumWindowStyle(); 
    return albumWindowStyle1;
  }
  
  public BottomNavBarStyle getBottomBarStyle() {
    BottomNavBarStyle bottomNavBarStyle2 = this.bottomBarStyle;
    BottomNavBarStyle bottomNavBarStyle1 = bottomNavBarStyle2;
    if (bottomNavBarStyle2 == null)
      bottomNavBarStyle1 = new BottomNavBarStyle(); 
    return bottomNavBarStyle1;
  }
  
  public SelectMainStyle getSelectMainStyle() {
    SelectMainStyle selectMainStyle2 = this.selectMainStyle;
    SelectMainStyle selectMainStyle1 = selectMainStyle2;
    if (selectMainStyle2 == null)
      selectMainStyle1 = new SelectMainStyle(); 
    return selectMainStyle1;
  }
  
  public TitleBarStyle getTitleBarStyle() {
    TitleBarStyle titleBarStyle2 = this.titleBarStyle;
    TitleBarStyle titleBarStyle1 = titleBarStyle2;
    if (titleBarStyle2 == null)
      titleBarStyle1 = new TitleBarStyle(); 
    return titleBarStyle1;
  }
  
  public PictureWindowAnimationStyle getWindowAnimationStyle() {
    if (this.windowAnimationStyle == null)
      this.windowAnimationStyle = PictureWindowAnimationStyle.ofDefaultWindowAnimationStyle(); 
    return this.windowAnimationStyle;
  }
  
  public void setAlbumWindowStyle(AlbumWindowStyle paramAlbumWindowStyle) {
    this.albumWindowStyle = paramAlbumWindowStyle;
  }
  
  public void setBottomBarStyle(BottomNavBarStyle paramBottomNavBarStyle) {
    this.bottomBarStyle = paramBottomNavBarStyle;
  }
  
  public void setSelectMainStyle(SelectMainStyle paramSelectMainStyle) {
    this.selectMainStyle = paramSelectMainStyle;
  }
  
  public void setTitleBarStyle(TitleBarStyle paramTitleBarStyle) {
    this.titleBarStyle = paramTitleBarStyle;
  }
  
  public void setWindowAnimationStyle(PictureWindowAnimationStyle paramPictureWindowAnimationStyle) {
    this.windowAnimationStyle = paramPictureWindowAnimationStyle;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\style\PictureSelectorStyle.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */