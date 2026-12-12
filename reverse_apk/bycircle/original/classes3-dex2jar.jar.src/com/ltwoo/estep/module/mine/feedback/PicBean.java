package com.ltwoo.estep.module.mine.feedback;

import android.graphics.Rect;
import android.os.Parcel;
import android.os.Parcelable;
import com.previewlibrary.enitity.IThumbViewInfo;

public class PicBean implements IThumbViewInfo {
  public static final Parcelable.Creator<PicBean> CREATOR = new Parcelable.Creator<PicBean>() {
      public PicBean createFromParcel(Parcel param1Parcel) {
        return new PicBean(param1Parcel);
      }
      
      public PicBean[] newArray(int param1Int) {
        return new PicBean[param1Int];
      }
    };
  
  private String url;
  
  protected PicBean(Parcel paramParcel) {
    this.url = paramParcel.readString();
  }
  
  public PicBean(String paramString) {
    this.url = paramString;
  }
  
  public int describeContents() {
    return 0;
  }
  
  public Rect getBounds() {
    return null;
  }
  
  public String getUrl() {
    return this.url;
  }
  
  public String getVideoUrl() {
    return null;
  }
  
  public void writeToParcel(Parcel paramParcel, int paramInt) {
    paramParcel.writeString(this.url);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\feedback\PicBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */