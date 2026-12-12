package com.ltwoo.estep.module.bicycle;

import com.ltwoo.estep.module.device.DeviceListBean;
import java.util.List;

public class BicycleDetailBean {
  public int code;
  
  public DataBean data;
  
  public String msg;
  
  public static class DataBean {
    public String bicycleImg;
    
    public List<DeviceListBean.DataBean> equipmentViewList;
    
    public int id;
    
    public String name;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\bicycle\BicycleDetailBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */