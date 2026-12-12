package com.ltwoo.estep.module.device;

import java.util.List;

public class DeviceListBean {
  public int code;
  
  public List<DataBean> data;
  
  public String msg;
  
  public static class DataBean {
    public String code;
    
    public int dbcId;
    
    public String deviceId;
    
    public int dmId;
    
    public String downUrl = "";
    
    public int id;
    
    public String img;
    
    public Boolean isCheck;
    
    public int isUpgrade;
    
    public String mac;
    
    public String model;
    
    public String name;
    
    public Boolean needUpdate;
    
    public String password;
    
    public int pid;
    
    public String remarks = "";
    
    public String snNumber;
    
    public String suffix;
    
    public int updateType;
    
    public String version;
    
    public DataBean() {
      Boolean bool = Boolean.valueOf(false);
      this.needUpdate = bool;
      this.isCheck = bool;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\DeviceListBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */