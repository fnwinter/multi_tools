package com.ltwoo.estep.module.app_update;

public class AppVersionInfoBean {
  public int code;
  
  public DataBean data;
  
  public String msg;
  
  public static class DataBean {
    public String content;
    
    public String downUrl;
    
    public int updateType;
    
    public String version;
    
    public int versionNum;
    
    public DataBean(String param1String1, int param1Int1, String param1String2, String param1String3, int param1Int2) {
      this.downUrl = param1String1;
      this.versionNum = param1Int1;
      this.version = param1String2;
      this.content = param1String3;
      this.updateType = param1Int2;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\app_update\AppVersionInfoBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */