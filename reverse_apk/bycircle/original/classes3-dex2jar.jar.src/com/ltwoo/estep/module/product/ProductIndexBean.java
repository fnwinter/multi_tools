package com.ltwoo.estep.module.product;

import java.util.List;

public class ProductIndexBean {
  public int code;
  
  public DataBean data;
  
  public String msg;
  
  public static class DataBean {
    public List<CategoryListBean> categoryList;
    
    public List<BannerListBean> firstBannerList;
    
    public List<BannerListBean> secondBannerList;
    
    public static class CategoryListBean {
      public String categoryName;
      
      public int id;
      
      public String imageUrl;
    }
  }
  
  public static class CategoryListBean {
    public String categoryName;
    
    public int id;
    
    public String imageUrl;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\product\ProductIndexBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */