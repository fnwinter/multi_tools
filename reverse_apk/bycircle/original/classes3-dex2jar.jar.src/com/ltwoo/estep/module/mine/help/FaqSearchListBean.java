package com.ltwoo.estep.module.mine.help;

import java.util.List;

public class FaqSearchListBean {
  public int code;
  
  public List<DataBean> data;
  
  public String msg;
  
  public static class DataBean {
    public String answer;
    
    public boolean isShow = false;
    
    public String question;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\help\FaqSearchListBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */