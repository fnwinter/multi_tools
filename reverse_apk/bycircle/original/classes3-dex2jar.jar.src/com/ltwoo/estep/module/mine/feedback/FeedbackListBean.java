package com.ltwoo.estep.module.mine.feedback;

import java.util.List;

public class FeedbackListBean {
  public int code;
  
  public List<DataBean> data;
  
  public String msg;
  
  public static class DataBean {
    public String content;
    
    public int createTime;
    
    public String feedbackContent;
    
    public int feedbackTime;
    
    public String img;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\feedback\FeedbackListBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */