package com.ltwoo.estep.module.product;

import java.util.List;

public class ProductsListBean {
  public int code;
  
  public List<DataBean> data;
  
  public String msg;
  
  public static class DataBean {
    public long createdAt;
    
    public int id;
    
    public String imageUrl;
    
    public int productCategoryId;
    
    public String productCategoryName;
    
    public String productName;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\product\ProductsListBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */