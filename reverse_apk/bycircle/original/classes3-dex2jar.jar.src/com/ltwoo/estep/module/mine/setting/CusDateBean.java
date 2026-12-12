package com.ltwoo.estep.module.mine.setting;

import com.contrarywind.interfaces.IPickerViewData;

public class CusDateBean implements IPickerViewData {
  private String data;
  
  private String title;
  
  public CusDateBean(String paramString) {
    this.title = paramString;
  }
  
  public CusDateBean(String paramString1, String paramString2) {
    this.title = paramString1;
    this.data = paramString2;
  }
  
  public String getData() {
    return this.data;
  }
  
  public String getPickerViewText() {
    return this.title;
  }
  
  public String getTitle() {
    return this.title;
  }
  
  public void setData(String paramString) {
    this.data = paramString;
  }
  
  public void setTitle(String paramString) {
    this.title = paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\setting\CusDateBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */