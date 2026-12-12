package com.ltwoo.estep.module.device;

public class DeviceUpdateBean {
  private String childVersion;
  
  private String downUrl;
  
  private String newVersion;
  
  private String oldVersion;
  
  private String updateContent;
  
  private int updateType;
  
  private int upgradeCategory;
  
  public DeviceUpdateBean(String paramString1, String paramString2, int paramInt, String paramString3, String paramString4) {
    this.childVersion = "";
    this.upgradeCategory = 0;
    this.updateContent = paramString1;
    this.downUrl = paramString2;
    this.updateType = paramInt;
    this.oldVersion = paramString3;
    this.newVersion = paramString4;
  }
  
  public DeviceUpdateBean(String paramString1, String paramString2, int paramInt1, String paramString3, String paramString4, String paramString5, int paramInt2) {
    this.updateContent = paramString1;
    this.downUrl = paramString2;
    this.updateType = paramInt1;
    this.oldVersion = paramString3;
    this.newVersion = paramString4;
    this.childVersion = paramString5;
    this.upgradeCategory = paramInt2;
  }
  
  public String getChildVersion() {
    return this.childVersion;
  }
  
  public String getDownUrl() {
    return this.downUrl;
  }
  
  public String getNewVersion() {
    return this.newVersion;
  }
  
  public String getOldVersion() {
    return this.oldVersion;
  }
  
  public String getUpdateContent() {
    return this.updateContent;
  }
  
  public int getUpdateType() {
    return this.updateType;
  }
  
  public int getUpgradeCategory() {
    return this.upgradeCategory;
  }
  
  public void setChildVersion(String paramString) {
    this.childVersion = paramString;
  }
  
  public void setDownUrl(String paramString) {
    this.downUrl = paramString;
  }
  
  public void setNewVersion(String paramString) {
    this.newVersion = paramString;
  }
  
  public void setOldVersion(String paramString) {
    this.oldVersion = paramString;
  }
  
  public void setUpdateContent(String paramString) {
    this.updateContent = paramString;
  }
  
  public void setUpdateType(int paramInt) {
    this.updateType = paramInt;
  }
  
  public void setUpgradeCategory(int paramInt) {
    this.upgradeCategory = paramInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\DeviceUpdateBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */