package com.ltwoo.estep.module.mine;

public class MenuBean {
  private int rightIcon;
  
  private boolean showLine;
  
  private String title;
  
  private int titleIcon;
  
  private int type;
  
  private String value;
  
  public MenuBean(int paramInt1, int paramInt2, String paramString) {
    this.value = "";
    this.showLine = true;
    this.type = paramInt1;
    this.titleIcon = paramInt2;
    this.title = paramString;
  }
  
  public MenuBean(int paramInt1, int paramInt2, String paramString1, String paramString2) {
    this.showLine = true;
    this.type = paramInt1;
    this.titleIcon = paramInt2;
    this.title = paramString1;
    this.value = paramString2;
  }
  
  public MenuBean(int paramInt1, int paramInt2, String paramString1, String paramString2, int paramInt3) {
    this.showLine = true;
    this.type = paramInt1;
    this.titleIcon = paramInt2;
    this.title = paramString1;
    this.value = paramString2;
    this.rightIcon = paramInt3;
  }
  
  public MenuBean(int paramInt1, int paramInt2, String paramString1, String paramString2, int paramInt3, boolean paramBoolean) {
    this.type = paramInt1;
    this.titleIcon = paramInt2;
    this.title = paramString1;
    this.value = paramString2;
    this.rightIcon = paramInt3;
    this.showLine = paramBoolean;
  }
  
  public MenuBean(int paramInt1, int paramInt2, String paramString, boolean paramBoolean) {
    this.value = "";
    this.type = paramInt1;
    this.titleIcon = paramInt2;
    this.title = paramString;
    this.showLine = paramBoolean;
  }
  
  public MenuBean(String paramString, int paramInt) {
    this.value = "";
    this.showLine = true;
    this.title = paramString;
    this.type = paramInt;
  }
  
  public int getRightIcon() {
    return this.rightIcon;
  }
  
  public String getTitle() {
    return this.title;
  }
  
  public int getTitleIcon() {
    return this.titleIcon;
  }
  
  public int getType() {
    return this.type;
  }
  
  public String getValue() {
    return this.value;
  }
  
  public boolean isShowLine() {
    return this.showLine;
  }
  
  public void setRightIcon(int paramInt) {
    this.rightIcon = paramInt;
  }
  
  public void setShowLine(boolean paramBoolean) {
    this.showLine = paramBoolean;
  }
  
  public void setTitle(String paramString) {
    this.title = paramString;
  }
  
  public void setTitleIcon(int paramInt) {
    this.titleIcon = paramInt;
  }
  
  public void setType(int paramInt) {
    this.type = paramInt;
  }
  
  public void setValue(String paramString) {
    this.value = paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\MenuBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */