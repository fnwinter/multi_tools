package com.ltwoo.estep.module.device.detail_2601.add_device_info;

import com.contrarywind.interfaces.IPickerViewData;
import java.util.List;

public class DerailleurBrandCateBean {
  public int code;
  
  public List<DataBean> data;
  
  public String msg;
  
  public static class DataBean implements IPickerViewData {
    public int id;
    
    public String name;
    
    public String getPickerViewText() {
      return this.name;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2601\add_device_info\DerailleurBrandCateBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */