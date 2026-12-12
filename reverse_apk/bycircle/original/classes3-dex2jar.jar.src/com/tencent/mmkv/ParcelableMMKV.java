package com.tencent.mmkv;

import android.os.Parcel;
import android.os.ParcelFileDescriptor;
import android.os.Parcelable;
import java.io.IOException;

public final class ParcelableMMKV implements Parcelable {
  public static final Parcelable.Creator<ParcelableMMKV> CREATOR = new Parcelable.Creator<ParcelableMMKV>() {
      public ParcelableMMKV createFromParcel(Parcel param1Parcel) {
        String str2 = param1Parcel.readString();
        ParcelFileDescriptor parcelFileDescriptor1 = (ParcelFileDescriptor)ParcelFileDescriptor.CREATOR.createFromParcel(param1Parcel);
        ParcelFileDescriptor parcelFileDescriptor2 = (ParcelFileDescriptor)ParcelFileDescriptor.CREATOR.createFromParcel(param1Parcel);
        String str1 = param1Parcel.readString();
        return (parcelFileDescriptor1 != null && parcelFileDescriptor2 != null) ? new ParcelableMMKV(str2, parcelFileDescriptor1.detachFd(), parcelFileDescriptor2.detachFd(), str1) : null;
      }
      
      public ParcelableMMKV[] newArray(int param1Int) {
        return new ParcelableMMKV[param1Int];
      }
    };
  
  private int ashmemFD;
  
  private int ashmemMetaFD;
  
  private String cryptKey;
  
  private final String mmapID;
  
  public ParcelableMMKV(MMKV paramMMKV) {
    this.ashmemFD = -1;
    this.ashmemMetaFD = -1;
    this.cryptKey = null;
    this.mmapID = paramMMKV.mmapID();
    this.ashmemFD = paramMMKV.ashmemFD();
    this.ashmemMetaFD = paramMMKV.ashmemMetaFD();
    this.cryptKey = paramMMKV.cryptKey();
  }
  
  private ParcelableMMKV(String paramString1, int paramInt1, int paramInt2, String paramString2) {
    this.mmapID = paramString1;
    this.ashmemFD = paramInt1;
    this.ashmemMetaFD = paramInt2;
    this.cryptKey = paramString2;
  }
  
  public int describeContents() {
    return 1;
  }
  
  public MMKV toMMKV() {
    int i = this.ashmemFD;
    if (i >= 0) {
      int j = this.ashmemMetaFD;
      if (j >= 0)
        return MMKV.mmkvWithAshmemFD(this.mmapID, i, j, this.cryptKey); 
    } 
    return null;
  }
  
  public void writeToParcel(Parcel paramParcel, int paramInt) {
    try {
      paramParcel.writeString(this.mmapID);
      ParcelFileDescriptor parcelFileDescriptor1 = ParcelFileDescriptor.fromFd(this.ashmemFD);
      ParcelFileDescriptor parcelFileDescriptor2 = ParcelFileDescriptor.fromFd(this.ashmemMetaFD);
      paramInt |= 0x1;
      parcelFileDescriptor1.writeToParcel(paramParcel, paramInt);
      parcelFileDescriptor2.writeToParcel(paramParcel, paramInt);
      String str = this.cryptKey;
      if (str != null)
        paramParcel.writeString(str); 
    } catch (IOException iOException) {
      iOException.printStackTrace();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\tencent\mmkv\ParcelableMMKV.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */