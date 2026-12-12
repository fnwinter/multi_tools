package com.ltwoo.estep.module.device.detail_2601.add_device_info;

import com.contrarywind.interfaces.IPickerViewData;
import java.util.List;

public class DerailleurBrandList {
  public int code;
  
  public List<DataBean> data;
  
  public String msg;
  
  public class DataBean implements IPickerViewData {
    public int id;
    
    public String name;
    
    final DerailleurBrandList this$0;
    
    public String getPickerViewText() {
      return this.name;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2601\add_device_info\DerailleurBrandList.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */