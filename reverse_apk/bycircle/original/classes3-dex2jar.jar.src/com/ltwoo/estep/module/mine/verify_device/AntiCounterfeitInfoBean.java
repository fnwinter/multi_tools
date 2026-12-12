package com.ltwoo.estep.module.mine.verify_device;

public class AntiCounterfeitInfoBean {
  public int code;
  
  public DataBean data;
  
  public String msg;
  
  public static class DataBean {
    public int activateState;
    
    public int activateTime;
    
    public String region;
    
    public String sellChannelName;
    
    public String sellType;
    
    public String serialNumber;
    
    public String snNumber;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\verify_device\AntiCounterfeitInfoBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */