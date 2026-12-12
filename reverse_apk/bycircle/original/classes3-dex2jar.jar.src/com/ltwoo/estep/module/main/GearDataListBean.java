package com.ltwoo.estep.module.main;

import java.util.List;
import kotlin.Metadata;

@Metadata(d1 = {"\000(\n\002\030\002\n\002\020\000\n\002\b\003\n\002\020\016\n\002\b\005\n\002\020\b\n\002\b\005\n\002\020 \n\002\030\002\n\002\b\006\030\0002\0020\001:\001\027B\007¢\006\004\b\002\020\003R\034\020\004\032\004\030\0010\005X\016¢\006\016\n\000\032\004\b\006\020\007\"\004\b\b\020\tR\032\020\n\032\0020\013X\016¢\006\016\n\000\032\004\b\f\020\r\"\004\b\016\020\017R\"\020\020\032\n\022\004\022\0020\022\030\0010\021X\016¢\006\016\n\000\032\004\b\023\020\024\"\004\b\025\020\026¨\006\030"}, d2 = {"Lcom/ltwoo/estep/module/main/GearDataListBean;", "", "<init>", "()V", "msg", "", "getMsg", "()Ljava/lang/String;", "setMsg", "(Ljava/lang/String;)V", "code", "", "getCode", "()I", "setCode", "(I)V", "data", "", "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;", "getData", "()Ljava/util/List;", "setData", "(Ljava/util/List;)V", "DataBean", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class GearDataListBean {
  private int code;
  
  private List<DataBean> data;
  
  private String msg;
  
  public final int getCode() {
    return this.code;
  }
  
  public final List<DataBean> getData() {
    return this.data;
  }
  
  public final String getMsg() {
    return this.msg;
  }
  
  public final void setCode(int paramInt) {
    this.code = paramInt;
  }
  
  public final void setData(List<DataBean> paramList) {
    this.data = paramList;
  }
  
  public final void setMsg(String paramString) {
    this.msg = paramString;
  }
  
  @Metadata(d1 = {"\000\034\n\002\030\002\n\002\020\000\n\002\b\003\n\002\020\b\n\002\b\003\n\002\020\016\n\002\b\002\b\007\030\0002\0020\001B\007¢\006\004\b\002\020\003J\b\020\n\032\0020\tH\027R\022\020\004\032\0020\0058\006@\006X\016¢\006\002\n\000R\022\020\006\032\0020\0058\006@\006X\016¢\006\002\n\000R\022\020\007\032\0020\0058\006@\006X\016¢\006\002\n\000R\024\020\b\032\004\030\0010\t8\006@\006X\016¢\006\002\n\000¨\006\013"}, d2 = {"Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;", "", "<init>", "()V", "id", "", "dmId", "gear", "value", "", "toString", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DataBean {
    public int dmId;
    
    public int gear;
    
    public int id;
    
    public String value;
    
    public String toString() {
      int j = this.id;
      int k = this.dmId;
      int i = this.gear;
      String str = this.value;
      return "{id='" + j + "', dmId='" + k + "', gear='" + i + "', value='" + str + "'}";
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\main\GearDataListBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */