package com.ltwoo.estep.module.mine.help;

import java.util.List;

public class AllProductCateListBean {
  public int code;
  
  public List<DataBean> data;
  
  public String msg;
  
  public static class DataBean {
    public String categoryName;
    
    public List<ListBean> list;
    
    public static class ListBean {
      public int productCategoryId;
      
      public String productCategoryImg;
      
      public String productCategoryName;
      
      public int productCategoryType;
    }
  }
  
  public static class ListBean {
    public int productCategoryId;
    
    public String productCategoryImg;
    
    public String productCategoryName;
    
    public int productCategoryType;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\help\AllProductCateListBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */