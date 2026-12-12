package com.ltwoo.estep.module.community.post_list;

import java.util.List;

public class PostsListIndexBean {
  public int code;
  
  public List<DataBean> data;
  
  public String msg;
  
  public static class DataBean {
    public int comments;
    
    public String content;
    
    public int createTime;
    
    public int id;
    
    public int isLiked;
    
    public int isSelf;
    
    public double latitude;
    
    public double longitude;
    
    public String mediaUrl;
    
    public String model;
    
    public String nickName;
    
    public String place;
    
    public String toToken;
    
    public int type;
    
    public String userImg;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\community\post_list\PostsListIndexBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */