package com.ltwoo.estep.module.device.find_device;

import android.os.Parcel;
import android.os.Parcelable;

public class BoundDeviceBean implements Parcelable {
  public static final Parcelable.Creator<BoundDeviceBean> CREATOR = new Parcelable.Creator<BoundDeviceBean>() {
      public BoundDeviceBean createFromParcel(Parcel param1Parcel) {
        return new BoundDeviceBean(param1Parcel);
      }
      
      public BoundDeviceBean[] newArray(int param1Int) {
        return new BoundDeviceBean[param1Int];
      }
    };
  
  public String remarkName;
  
  public String snNumber;
  
  protected BoundDeviceBean(Parcel paramParcel) {
    this.snNumber = paramParcel.readString();
    this.remarkName = paramParcel.readString();
  }
  
  public BoundDeviceBean(String paramString1, String paramString2) {
    this.snNumber = paramString1;
    this.remarkName = paramString2;
  }
  
  public int describeContents() {
    return 0;
  }
  
  public void writeToParcel(Parcel paramParcel, int paramInt) {
    paramParcel.writeString(this.snNumber);
    paramParcel.writeString(this.remarkName);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\find_device\BoundDeviceBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */