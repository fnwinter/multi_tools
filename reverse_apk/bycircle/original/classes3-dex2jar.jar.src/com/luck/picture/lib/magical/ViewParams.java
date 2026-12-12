package com.luck.picture.lib.magical;

import android.os.Parcel;
import android.os.Parcelable;

public class ViewParams implements Parcelable {
  public static final Parcelable.Creator<ViewParams> CREATOR = new Parcelable.Creator<ViewParams>() {
      public ViewParams createFromParcel(Parcel param1Parcel) {
        return new ViewParams(param1Parcel);
      }
      
      public ViewParams[] newArray(int param1Int) {
        return new ViewParams[param1Int];
      }
    };
  
  public int height;
  
  public int left;
  
  public int top;
  
  public int width;
  
  public ViewParams() {}
  
  protected ViewParams(Parcel paramParcel) {
    this.left = paramParcel.readInt();
    this.top = paramParcel.readInt();
    this.width = paramParcel.readInt();
    this.height = paramParcel.readInt();
  }
  
  public int describeContents() {
    return 0;
  }
  
  public int getHeight() {
    return this.height;
  }
  
  public int getLeft() {
    return this.left;
  }
  
  public int getTop() {
    return this.top;
  }
  
  public int getWidth() {
    return this.width;
  }
  
  public void setHeight(int paramInt) {
    this.height = paramInt;
  }
  
  public void setLeft(int paramInt) {
    this.left = paramInt;
  }
  
  public void setTop(int paramInt) {
    this.top = paramInt;
  }
  
  public void setWidth(int paramInt) {
    this.width = paramInt;
  }
  
  public void writeToParcel(Parcel paramParcel, int paramInt) {
    paramParcel.writeInt(this.left);
    paramParcel.writeInt(this.top);
    paramParcel.writeInt(this.width);
    paramParcel.writeInt(this.height);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\magical\ViewParams.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */