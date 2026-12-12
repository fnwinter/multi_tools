package com.ltwoo.estep.module.product;

import java.util.List;

public class ProductDetailBean {
  public int code;
  
  public DataBean data;
  
  public String msg;
  
  public static class DataBean {
    public int id;
    
    public String imageUrl;
    
    public int productCategoryId;
    
    public String productCategoryName;
    
    public String productName;
    
    public List<SpecificationListBean> specificationList;
    
    public static class SpecificationListBean {
      public String key;
      
      public String value;
    }
  }
  
  public static class SpecificationListBean {
    public String key;
    
    public String value;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\product\ProductDetailBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */