package com.luck.picture.lib.entity;

import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import java.util.ArrayList;

public class LocalMediaFolder implements Parcelable {
  public static final Parcelable.Creator<LocalMediaFolder> CREATOR = new Parcelable.Creator<LocalMediaFolder>() {
      public LocalMediaFolder createFromParcel(Parcel param1Parcel) {
        return new LocalMediaFolder(param1Parcel);
      }
      
      public LocalMediaFolder[] newArray(int param1Int) {
        return new LocalMediaFolder[param1Int];
      }
    };
  
  private long bucketId;
  
  private int currentDataPage;
  
  private ArrayList<LocalMedia> data;
  
  private String firstImagePath;
  
  private String firstMimeType;
  
  private String folderName;
  
  private int folderTotalNum;
  
  private boolean isHasMore;
  
  private boolean isSelectTag;
  
  public LocalMediaFolder() {
    this.bucketId = -1L;
    this.data = new ArrayList<>();
    this.currentDataPage = 1;
  }
  
  protected LocalMediaFolder(Parcel paramParcel) {
    boolean bool1;
    this.bucketId = -1L;
    this.data = new ArrayList<>();
    boolean bool2 = true;
    this.currentDataPage = 1;
    this.bucketId = paramParcel.readLong();
    this.folderName = paramParcel.readString();
    this.firstImagePath = paramParcel.readString();
    this.firstMimeType = paramParcel.readString();
    this.folderTotalNum = paramParcel.readInt();
    if (paramParcel.readByte() != 0) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    this.isSelectTag = bool1;
    this.data = paramParcel.createTypedArrayList(LocalMedia.CREATOR);
    this.currentDataPage = paramParcel.readInt();
    if (paramParcel.readByte() != 0) {
      bool1 = bool2;
    } else {
      bool1 = false;
    } 
    this.isHasMore = bool1;
  }
  
  public int describeContents() {
    return 0;
  }
  
  public long getBucketId() {
    return this.bucketId;
  }
  
  public int getCurrentDataPage() {
    return this.currentDataPage;
  }
  
  public ArrayList<LocalMedia> getData() {
    ArrayList<LocalMedia> arrayList = this.data;
    if (arrayList == null)
      arrayList = new ArrayList<>(); 
    return arrayList;
  }
  
  public String getFirstImagePath() {
    return this.firstImagePath;
  }
  
  public String getFirstMimeType() {
    return this.firstMimeType;
  }
  
  public String getFolderName() {
    String str;
    if (TextUtils.isEmpty(this.folderName)) {
      str = "unknown";
    } else {
      str = this.folderName;
    } 
    return str;
  }
  
  public int getFolderTotalNum() {
    return this.folderTotalNum;
  }
  
  public boolean isHasMore() {
    return this.isHasMore;
  }
  
  public boolean isSelectTag() {
    return this.isSelectTag;
  }
  
  public void setBucketId(long paramLong) {
    this.bucketId = paramLong;
  }
  
  public void setCurrentDataPage(int paramInt) {
    this.currentDataPage = paramInt;
  }
  
  public void setData(ArrayList<LocalMedia> paramArrayList) {
    this.data = paramArrayList;
  }
  
  public void setFirstImagePath(String paramString) {
    this.firstImagePath = paramString;
  }
  
  public void setFirstMimeType(String paramString) {
    this.firstMimeType = paramString;
  }
  
  public void setFolderName(String paramString) {
    this.folderName = paramString;
  }
  
  public void setFolderTotalNum(int paramInt) {
    this.folderTotalNum = paramInt;
  }
  
  public void setHasMore(boolean paramBoolean) {
    this.isHasMore = paramBoolean;
  }
  
  public void setSelectTag(boolean paramBoolean) {
    this.isSelectTag = paramBoolean;
  }
  
  public void writeToParcel(Parcel paramParcel, int paramInt) {
    paramParcel.writeLong(this.bucketId);
    paramParcel.writeString(this.folderName);
    paramParcel.writeString(this.firstImagePath);
    paramParcel.writeString(this.firstMimeType);
    paramParcel.writeInt(this.folderTotalNum);
    paramParcel.writeByte((byte)this.isSelectTag);
    paramParcel.writeTypedList(this.data);
    paramParcel.writeInt(this.currentDataPage);
    paramParcel.writeByte((byte)this.isHasMore);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\entity\LocalMediaFolder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */