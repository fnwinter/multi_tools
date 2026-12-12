package com.ltwoo.estep.module.product;

import java.util.List;

public class CategoriesByConditionBean {
  public int code;
  
  public List<DataBean> data;
  
  public String msg;
  
  public static class DataBean {
    public String categoryName;
    
    public int id;
    
    public String speedClass;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\product\CategoriesByConditionBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */