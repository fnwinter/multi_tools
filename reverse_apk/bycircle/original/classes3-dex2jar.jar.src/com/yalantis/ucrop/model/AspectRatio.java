package com.yalantis.ucrop.model;

import android.os.Parcel;
import android.os.Parcelable;

public class AspectRatio implements Parcelable {
  public static final Parcelable.Creator<AspectRatio> CREATOR = new Parcelable.Creator<AspectRatio>() {
      public AspectRatio createFromParcel(Parcel param1Parcel) {
        return new AspectRatio(param1Parcel);
      }
      
      public AspectRatio[] newArray(int param1Int) {
        return new AspectRatio[param1Int];
      }
    };
  
  private final String mAspectRatioTitle;
  
  private final float mAspectRatioX;
  
  private final float mAspectRatioY;
  
  protected AspectRatio(Parcel paramParcel) {
    this.mAspectRatioTitle = paramParcel.readString();
    this.mAspectRatioX = paramParcel.readFloat();
    this.mAspectRatioY = paramParcel.readFloat();
  }
  
  public AspectRatio(String paramString, float paramFloat1, float paramFloat2) {
    this.mAspectRatioTitle = paramString;
    this.mAspectRatioX = paramFloat1;
    this.mAspectRatioY = paramFloat2;
  }
  
  public int describeContents() {
    return 0;
  }
  
  public String getAspectRatioTitle() {
    return this.mAspectRatioTitle;
  }
  
  public float getAspectRatioX() {
    return this.mAspectRatioX;
  }
  
  public float getAspectRatioY() {
    return this.mAspectRatioY;
  }
  
  public void writeToParcel(Parcel paramParcel, int paramInt) {
    paramParcel.writeString(this.mAspectRatioTitle);
    paramParcel.writeFloat(this.mAspectRatioX);
    paramParcel.writeFloat(this.mAspectRatioY);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\model\AspectRatio.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */