package com.luck.picture.lib.entity;

import android.content.Context;
import android.net.Uri;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.obj.pool.ObjectPools;
import com.luck.picture.lib.utils.MediaUtils;
import com.luck.picture.lib.utils.PictureFileUtils;
import java.io.File;

public class LocalMedia implements Parcelable {
  public static final Parcelable.Creator<LocalMedia> CREATOR = new Parcelable.Creator<LocalMedia>() {
      public LocalMedia createFromParcel(Parcel param1Parcel) {
        return new LocalMedia(param1Parcel);
      }
      
      public LocalMedia[] newArray(int param1Int) {
        return new LocalMedia[param1Int];
      }
    };
  
  private static ObjectPools.SynchronizedPool<LocalMedia> sPool;
  
  private long bucketId;
  
  private int chooseModel;
  
  private LocalMedia compareLocalMedia;
  
  private String compressPath;
  
  private boolean compressed;
  
  private int cropImageHeight;
  
  private int cropImageWidth;
  
  private int cropOffsetX;
  
  private int cropOffsetY;
  
  private float cropResultAspectRatio;
  
  private String customData;
  
  private String cutPath;
  
  private long dateAddedTime;
  
  private long duration;
  
  private String fileName;
  
  private int height;
  
  private long id;
  
  private boolean isCameraSource;
  
  private boolean isChecked;
  
  private boolean isCut;
  
  private boolean isEditorImage;
  
  private boolean isGalleryEnabledMask;
  
  private boolean isMaxSelectEnabledMask;
  
  private boolean isOriginal;
  
  private String mimeType;
  
  private int num;
  
  private String originalPath;
  
  private String parentFolderName;
  
  private String path;
  
  public int position;
  
  private String realPath;
  
  private String sandboxPath;
  
  private long size;
  
  private String videoThumbnailPath;
  
  private String watermarkPath;
  
  private int width;
  
  public LocalMedia() {
    this.bucketId = -1L;
  }
  
  protected LocalMedia(Parcel paramParcel) {
    boolean bool1;
    this.bucketId = -1L;
    this.id = paramParcel.readLong();
    this.path = paramParcel.readString();
    this.realPath = paramParcel.readString();
    this.originalPath = paramParcel.readString();
    this.compressPath = paramParcel.readString();
    this.cutPath = paramParcel.readString();
    this.watermarkPath = paramParcel.readString();
    this.videoThumbnailPath = paramParcel.readString();
    this.sandboxPath = paramParcel.readString();
    this.duration = paramParcel.readLong();
    byte b = paramParcel.readByte();
    boolean bool2 = true;
    if (b != 0) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    this.isChecked = bool1;
    if (paramParcel.readByte() != 0) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    this.isCut = bool1;
    this.position = paramParcel.readInt();
    this.num = paramParcel.readInt();
    this.mimeType = paramParcel.readString();
    this.chooseModel = paramParcel.readInt();
    if (paramParcel.readByte() != 0) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    this.isCameraSource = bool1;
    if (paramParcel.readByte() != 0) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    this.compressed = bool1;
    this.width = paramParcel.readInt();
    this.height = paramParcel.readInt();
    this.cropImageWidth = paramParcel.readInt();
    this.cropImageHeight = paramParcel.readInt();
    this.cropOffsetX = paramParcel.readInt();
    this.cropOffsetY = paramParcel.readInt();
    this.cropResultAspectRatio = paramParcel.readFloat();
    this.size = paramParcel.readLong();
    if (paramParcel.readByte() != 0) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    this.isOriginal = bool1;
    this.fileName = paramParcel.readString();
    this.parentFolderName = paramParcel.readString();
    this.bucketId = paramParcel.readLong();
    this.dateAddedTime = paramParcel.readLong();
    this.customData = paramParcel.readString();
    if (paramParcel.readByte() != 0) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    this.isMaxSelectEnabledMask = bool1;
    if (paramParcel.readByte() != 0) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    this.isGalleryEnabledMask = bool1;
    if (paramParcel.readByte() != 0) {
      bool1 = bool2;
    } else {
      bool1 = false;
    } 
    this.isEditorImage = bool1;
  }
  
  public static LocalMedia create() {
    return new LocalMedia();
  }
  
  public static void destroyPool() {
    ObjectPools.SynchronizedPool<LocalMedia> synchronizedPool = sPool;
    if (synchronizedPool != null) {
      synchronizedPool.destroy();
      sPool = null;
    } 
  }
  
  public static LocalMedia generateHttpAsLocalMedia(String paramString) {
    LocalMedia localMedia = create();
    localMedia.setPath(paramString);
    localMedia.setMimeType(MediaUtils.getMimeTypeFromMediaHttpUrl(paramString));
    return localMedia;
  }
  
  public static LocalMedia generateHttpAsLocalMedia(String paramString1, String paramString2) {
    LocalMedia localMedia = create();
    localMedia.setPath(paramString1);
    localMedia.setMimeType(paramString2);
    return localMedia;
  }
  
  public static LocalMedia generateLocalMedia(Context paramContext, String paramString) {
    MediaExtraInfo mediaExtraInfo;
    File file;
    LocalMedia localMedia = create();
    if (PictureMimeType.isContent(paramString)) {
      file = new File(PictureFileUtils.getPath(paramContext, Uri.parse(paramString)));
    } else {
      file = new File(paramString);
    } 
    localMedia.setPath(paramString);
    localMedia.setRealPath(file.getAbsolutePath());
    localMedia.setFileName(file.getName());
    localMedia.setParentFolderName(MediaUtils.generateCameraFolderName(file.getAbsolutePath()));
    localMedia.setMimeType(MediaUtils.getMimeTypeFromMediaUrl(file.getAbsolutePath()));
    localMedia.setSize(file.length());
    localMedia.setDateAddedTime(file.lastModified() / 1000L);
    String str = file.getAbsolutePath();
    boolean bool = str.contains("Android/data/");
    long l = 0L;
    if (bool || str.contains("data/user/")) {
      localMedia.setId(System.currentTimeMillis());
      file = file.getParentFile();
      if (file != null)
        l = file.getName().hashCode(); 
      localMedia.setBucketId(l);
    } else {
      Long[] arrayOfLong = MediaUtils.getPathMediaBucketId(paramContext, localMedia.getRealPath());
      if (arrayOfLong[0].longValue() == 0L) {
        l = System.currentTimeMillis();
      } else {
        l = arrayOfLong[0].longValue();
      } 
      localMedia.setId(l);
      localMedia.setBucketId(arrayOfLong[1].longValue());
    } 
    if (PictureMimeType.isHasVideo(localMedia.getMimeType())) {
      mediaExtraInfo = MediaUtils.getVideoSize(paramContext, paramString);
      localMedia.setWidth(mediaExtraInfo.getWidth());
      localMedia.setHeight(mediaExtraInfo.getHeight());
      localMedia.setDuration(mediaExtraInfo.getDuration());
    } else if (PictureMimeType.isHasAudio(localMedia.getMimeType())) {
      localMedia.setDuration(MediaUtils.getAudioSize((Context)mediaExtraInfo, paramString).getDuration());
    } else {
      mediaExtraInfo = MediaUtils.getImageSize((Context)mediaExtraInfo, paramString);
      localMedia.setWidth(mediaExtraInfo.getWidth());
      localMedia.setHeight(mediaExtraInfo.getHeight());
    } 
    return localMedia;
  }
  
  @Deprecated
  public static LocalMedia generateLocalMedia(String paramString1, String paramString2) {
    LocalMedia localMedia = create();
    localMedia.setPath(paramString1);
    localMedia.setMimeType(paramString2);
    return localMedia;
  }
  
  public static LocalMedia obtain() {
    if (sPool == null)
      sPool = new ObjectPools.SynchronizedPool(); 
    LocalMedia localMedia2 = (LocalMedia)sPool.acquire();
    LocalMedia localMedia1 = localMedia2;
    if (localMedia2 == null)
      localMedia1 = create(); 
    return localMedia1;
  }
  
  public int describeContents() {
    return 0;
  }
  
  public boolean equals(Object paramObject) {
    boolean bool2 = true;
    if (this == paramObject)
      return true; 
    if (!(paramObject instanceof LocalMedia))
      return false; 
    paramObject = paramObject;
    boolean bool1 = bool2;
    if (!TextUtils.equals(getPath(), paramObject.getPath())) {
      bool1 = bool2;
      if (!TextUtils.equals(getRealPath(), paramObject.getRealPath()))
        if (getId() == paramObject.getId()) {
          bool1 = bool2;
        } else {
          bool1 = false;
        }  
    } 
    if (!bool1)
      paramObject = null; 
    this.compareLocalMedia = (LocalMedia)paramObject;
    return bool1;
  }
  
  public String getAvailablePath() {
    String str = getPath();
    if (isCut())
      str = getCutPath(); 
    if (isCompressed())
      str = getCompressPath(); 
    if (isToSandboxPath())
      str = getSandboxPath(); 
    if (isOriginal())
      str = getOriginalPath(); 
    if (isWatermarkPath())
      str = getWatermarkPath(); 
    return str;
  }
  
  public long getBucketId() {
    return this.bucketId;
  }
  
  public int getChooseModel() {
    return this.chooseModel;
  }
  
  public LocalMedia getCompareLocalMedia() {
    return this.compareLocalMedia;
  }
  
  public String getCompressPath() {
    return this.compressPath;
  }
  
  public int getCropImageHeight() {
    return this.cropImageHeight;
  }
  
  public int getCropImageWidth() {
    return this.cropImageWidth;
  }
  
  public int getCropOffsetX() {
    return this.cropOffsetX;
  }
  
  public int getCropOffsetY() {
    return this.cropOffsetY;
  }
  
  public float getCropResultAspectRatio() {
    return this.cropResultAspectRatio;
  }
  
  public String getCustomData() {
    return this.customData;
  }
  
  public String getCutPath() {
    return this.cutPath;
  }
  
  public long getDateAddedTime() {
    return this.dateAddedTime;
  }
  
  public long getDuration() {
    return this.duration;
  }
  
  public String getFileName() {
    return this.fileName;
  }
  
  public int getHeight() {
    return this.height;
  }
  
  public long getId() {
    return this.id;
  }
  
  public String getMimeType() {
    return this.mimeType;
  }
  
  public int getNum() {
    return this.num;
  }
  
  public String getOriginalPath() {
    return this.originalPath;
  }
  
  public String getParentFolderName() {
    return this.parentFolderName;
  }
  
  public String getPath() {
    return this.path;
  }
  
  public int getPosition() {
    return this.position;
  }
  
  public String getRealPath() {
    return this.realPath;
  }
  
  public String getSandboxPath() {
    return this.sandboxPath;
  }
  
  public long getSize() {
    return this.size;
  }
  
  public String getVideoThumbnailPath() {
    return this.videoThumbnailPath;
  }
  
  public String getWatermarkPath() {
    return this.watermarkPath;
  }
  
  public int getWidth() {
    return this.width;
  }
  
  public boolean isCameraSource() {
    return this.isCameraSource;
  }
  
  public boolean isChecked() {
    return this.isChecked;
  }
  
  public boolean isCompressed() {
    boolean bool;
    if (this.compressed && !TextUtils.isEmpty(getCompressPath())) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isCut() {
    boolean bool;
    if (this.isCut && !TextUtils.isEmpty(getCutPath())) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isEditorImage() {
    boolean bool;
    if (this.isEditorImage && !TextUtils.isEmpty(getCutPath())) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isGalleryEnabledMask() {
    return this.isGalleryEnabledMask;
  }
  
  public boolean isMaxSelectEnabledMask() {
    return this.isMaxSelectEnabledMask;
  }
  
  public boolean isOriginal() {
    boolean bool;
    if (this.isOriginal && !TextUtils.isEmpty(getOriginalPath())) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isToSandboxPath() {
    return TextUtils.isEmpty(getSandboxPath()) ^ true;
  }
  
  public boolean isWatermarkPath() {
    return TextUtils.isEmpty(getWatermarkPath()) ^ true;
  }
  
  public void recycle() {
    ObjectPools.SynchronizedPool<LocalMedia> synchronizedPool = sPool;
    if (synchronizedPool != null)
      synchronizedPool.release(this); 
  }
  
  public void setBucketId(long paramLong) {
    this.bucketId = paramLong;
  }
  
  public void setCameraSource(boolean paramBoolean) {
    this.isCameraSource = paramBoolean;
  }
  
  public void setChecked(boolean paramBoolean) {
    this.isChecked = paramBoolean;
  }
  
  public void setChooseModel(int paramInt) {
    this.chooseModel = paramInt;
  }
  
  public void setCompressPath(String paramString) {
    this.compressPath = paramString;
  }
  
  public void setCompressed(boolean paramBoolean) {
    this.compressed = paramBoolean;
  }
  
  public void setCropImageHeight(int paramInt) {
    this.cropImageHeight = paramInt;
  }
  
  public void setCropImageWidth(int paramInt) {
    this.cropImageWidth = paramInt;
  }
  
  public void setCropOffsetX(int paramInt) {
    this.cropOffsetX = paramInt;
  }
  
  public void setCropOffsetY(int paramInt) {
    this.cropOffsetY = paramInt;
  }
  
  public void setCropResultAspectRatio(float paramFloat) {
    this.cropResultAspectRatio = paramFloat;
  }
  
  public void setCustomData(String paramString) {
    this.customData = paramString;
  }
  
  public void setCut(boolean paramBoolean) {
    this.isCut = paramBoolean;
  }
  
  public void setCutPath(String paramString) {
    this.cutPath = paramString;
  }
  
  public void setDateAddedTime(long paramLong) {
    this.dateAddedTime = paramLong;
  }
  
  public void setDuration(long paramLong) {
    this.duration = paramLong;
  }
  
  public void setEditorImage(boolean paramBoolean) {
    this.isEditorImage = paramBoolean;
  }
  
  public void setFileName(String paramString) {
    this.fileName = paramString;
  }
  
  public void setGalleryEnabledMask(boolean paramBoolean) {
    this.isGalleryEnabledMask = paramBoolean;
  }
  
  public void setHeight(int paramInt) {
    this.height = paramInt;
  }
  
  public void setId(long paramLong) {
    this.id = paramLong;
  }
  
  public void setMaxSelectEnabledMask(boolean paramBoolean) {
    this.isMaxSelectEnabledMask = paramBoolean;
  }
  
  public void setMimeType(String paramString) {
    this.mimeType = paramString;
  }
  
  public void setNum(int paramInt) {
    this.num = paramInt;
  }
  
  public void setOriginal(boolean paramBoolean) {
    this.isOriginal = paramBoolean;
  }
  
  public void setOriginalPath(String paramString) {
    this.originalPath = paramString;
  }
  
  public void setParentFolderName(String paramString) {
    this.parentFolderName = paramString;
  }
  
  public void setPath(String paramString) {
    this.path = paramString;
  }
  
  public void setPosition(int paramInt) {
    this.position = paramInt;
  }
  
  public void setRealPath(String paramString) {
    this.realPath = paramString;
  }
  
  public void setSandboxPath(String paramString) {
    this.sandboxPath = paramString;
  }
  
  public void setSize(long paramLong) {
    this.size = paramLong;
  }
  
  public void setVideoThumbnailPath(String paramString) {
    this.videoThumbnailPath = paramString;
  }
  
  public void setWatermarkPath(String paramString) {
    this.watermarkPath = paramString;
  }
  
  public void setWidth(int paramInt) {
    this.width = paramInt;
  }
  
  public void writeToParcel(Parcel paramParcel, int paramInt) {
    paramParcel.writeLong(this.id);
    paramParcel.writeString(this.path);
    paramParcel.writeString(this.realPath);
    paramParcel.writeString(this.originalPath);
    paramParcel.writeString(this.compressPath);
    paramParcel.writeString(this.cutPath);
    paramParcel.writeString(this.watermarkPath);
    paramParcel.writeString(this.videoThumbnailPath);
    paramParcel.writeString(this.sandboxPath);
    paramParcel.writeLong(this.duration);
    paramParcel.writeByte((byte)this.isChecked);
    paramParcel.writeByte((byte)this.isCut);
    paramParcel.writeInt(this.position);
    paramParcel.writeInt(this.num);
    paramParcel.writeString(this.mimeType);
    paramParcel.writeInt(this.chooseModel);
    paramParcel.writeByte((byte)this.isCameraSource);
    paramParcel.writeByte((byte)this.compressed);
    paramParcel.writeInt(this.width);
    paramParcel.writeInt(this.height);
    paramParcel.writeInt(this.cropImageWidth);
    paramParcel.writeInt(this.cropImageHeight);
    paramParcel.writeInt(this.cropOffsetX);
    paramParcel.writeInt(this.cropOffsetY);
    paramParcel.writeFloat(this.cropResultAspectRatio);
    paramParcel.writeLong(this.size);
    paramParcel.writeByte((byte)this.isOriginal);
    paramParcel.writeString(this.fileName);
    paramParcel.writeString(this.parentFolderName);
    paramParcel.writeLong(this.bucketId);
    paramParcel.writeLong(this.dateAddedTime);
    paramParcel.writeString(this.customData);
    paramParcel.writeByte((byte)this.isMaxSelectEnabledMask);
    paramParcel.writeByte((byte)this.isGalleryEnabledMask);
    paramParcel.writeByte((byte)this.isEditorImage);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\entity\LocalMedia.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */