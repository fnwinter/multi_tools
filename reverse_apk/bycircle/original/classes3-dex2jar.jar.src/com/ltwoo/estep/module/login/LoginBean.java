package com.ltwoo.estep.module.login;

import android.os.Parcel;
import android.os.Parcelable;

public class LoginBean {
  public int code;
  
  public DataBean data;
  
  public String msg;
  
  public static class DataBean implements Parcelable {
    public static final Parcelable.Creator<DataBean> CREATOR = new Parcelable.Creator<DataBean>() {
        public LoginBean.DataBean createFromParcel(Parcel param2Parcel) {
          return new LoginBean.DataBean(param2Parcel);
        }
        
        public LoginBean.DataBean[] newArray(int param2Int) {
          return new LoginBean.DataBean[param2Int];
        }
      };
    
    public int isFirst;
    
    public int isPassword;
    
    public String loginCode;
    
    public String nickName;
    
    public String token;
    
    public String userImg;
    
    protected DataBean(Parcel param1Parcel) {
      this.loginCode = param1Parcel.readString();
      this.token = param1Parcel.readString();
      this.userImg = param1Parcel.readString();
      this.nickName = param1Parcel.readString();
      this.isFirst = param1Parcel.readInt();
      this.isPassword = param1Parcel.readInt();
    }
    
    public int describeContents() {
      return 0;
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      param1Parcel.writeString(this.loginCode);
      param1Parcel.writeString(this.token);
      param1Parcel.writeString(this.userImg);
      param1Parcel.writeString(this.nickName);
      param1Parcel.writeInt(this.isFirst);
      param1Parcel.writeInt(this.isPassword);
    }
  }
  
  class null implements Parcelable.Creator<DataBean> {
    public LoginBean.DataBean createFromParcel(Parcel param1Parcel) {
      return new LoginBean.DataBean(param1Parcel);
    }
    
    public LoginBean.DataBean[] newArray(int param1Int) {
      return new LoginBean.DataBean[param1Int];
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\login\LoginBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */