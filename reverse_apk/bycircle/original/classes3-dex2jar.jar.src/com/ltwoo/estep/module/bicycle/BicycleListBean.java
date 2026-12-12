package com.ltwoo.estep.module.bicycle;

import java.util.List;

public class BicycleListBean {
  public int code;
  
  public List<DataBean> data;
  
  public String msg;
  
  public static class DataBean {
    public String bicycleImg;
    
    public int id;
    
    public int isUpgrade;
    
    public String name;
    
    public int updateType;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\bicycle\BicycleListBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */