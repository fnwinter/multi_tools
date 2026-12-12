package com.ltwoo.estep.module.community.post_list;

import java.util.List;

public class CommentListBean {
  public int code;
  
  public List<DataBean> data;
  
  public String msg;
  
  public static class DataBean {
    public String content;
    
    public int createTime;
    
    public int id;
    
    public int isSelf;
    
    public String nickName;
    
    public List<ReplyListBean> replyList;
    
    public String toToken;
    
    public String userImg;
    
    public static class ReplyListBean {
      public String content;
      
      public int createTime;
      
      public int id;
      
      public int isSelf;
      
      public String nickName;
      
      public String rNickName;
      
      public String toToken;
      
      public String userImg;
    }
  }
  
  public static class ReplyListBean {
    public String content;
    
    public int createTime;
    
    public int id;
    
    public int isSelf;
    
    public String nickName;
    
    public String rNickName;
    
    public String toToken;
    
    public String userImg;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\community\post_list\CommentListBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */