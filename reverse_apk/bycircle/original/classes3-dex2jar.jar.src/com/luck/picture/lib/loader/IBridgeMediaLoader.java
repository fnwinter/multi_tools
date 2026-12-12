package com.luck.picture.lib.loader;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.provider.MediaStore;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.entity.LocalMediaFolder;
import com.luck.picture.lib.interfaces.OnQueryAlbumListener;
import com.luck.picture.lib.interfaces.OnQueryAllAlbumListener;
import com.luck.picture.lib.interfaces.OnQueryDataResultListener;
import java.util.List;
import java.util.Locale;

public abstract class IBridgeMediaLoader {
  protected static final String[] ALL_PROJECTION;
  
  protected static final String COLUMN_BUCKET_DISPLAY_NAME = "bucket_display_name";
  
  protected static final String COLUMN_BUCKET_ID = "bucket_id";
  
  protected static final String COLUMN_COUNT = "count";
  
  protected static final String COLUMN_DURATION = "duration";
  
  protected static final String COLUMN_ORIENTATION = "orientation";
  
  protected static final String DISTINCT_BUCKET_Id = "DISTINCT bucket_id";
  
  protected static final String GROUP_BY_BUCKET_Id = " GROUP BY (bucket_id";
  
  protected static final int MAX_SORT_SIZE = 60;
  
  protected static final String NOT_BMP = " AND (mime_type!='image/bmp')";
  
  protected static final String NOT_GIF = " AND (mime_type!='image/gif')";
  
  protected static final String NOT_HEIC = " AND (mime_type!='image/heic')";
  
  protected static final String NOT_VND_WAP_BMP = " AND (mime_type!='image/vnd.wap.wbmp')";
  
  protected static final String NOT_WEBP = " AND (mime_type!='image/webp')";
  
  protected static final String NOT_XMS_BMP = " AND (mime_type!='image/x-ms-bmp')";
  
  protected static final String ORDER_BY = "date_modified DESC";
  
  protected static final String[] PROJECTION;
  
  protected static final Uri QUERY_URI = MediaStore.Files.getContentUri("external");
  
  protected static final String TAG = "IBridgeMediaLoader";
  
  protected final SelectorConfig mConfig;
  
  private final Context mContext;
  
  static {
    PROJECTION = new String[] { 
        "_id", "_data", "mime_type", "width", "height", "duration", "_size", "bucket_display_name", "_display_name", "bucket_id", 
        "date_added", "orientation" };
    ALL_PROJECTION = new String[] { 
        "_id", "_data", "mime_type", "width", "height", "duration", "_size", "bucket_display_name", "_display_name", "bucket_id", 
        "date_added", "orientation", "COUNT(*) AS count" };
  }
  
  public IBridgeMediaLoader(Context paramContext, SelectorConfig paramSelectorConfig) {
    this.mContext = paramContext;
    this.mConfig = paramSelectorConfig;
  }
  
  public abstract String getAlbumFirstCover(long paramLong);
  
  protected String getAudioMimeTypeCondition() {
    List<String> list = (getConfig()).queryOnlyAudioList;
    StringBuilder stringBuilder = new StringBuilder();
    for (byte b = 0; b < list.size(); b++) {
      String str1;
      String str2 = list.get(b);
      if (b == 0) {
        str1 = " AND ";
      } else {
        str1 = " OR ";
      } 
      stringBuilder.append(str1).append("mime_type='").append(str2).append("'");
    } 
    return stringBuilder.toString();
  }
  
  protected SelectorConfig getConfig() {
    return this.mConfig;
  }
  
  protected Context getContext() {
    return this.mContext;
  }
  
  protected String getDurationCondition() {
    long l;
    if ((getConfig()).filterVideoMaxSecond == 0) {
      l = Long.MAX_VALUE;
    } else {
      l = (getConfig()).filterVideoMaxSecond;
    } 
    return String.format(Locale.CHINA, "%d <%s duration and duration <= %d", new Object[] { Long.valueOf(Math.max(0L, (getConfig()).filterVideoMinSecond)), "=", Long.valueOf(l) });
  }
  
  protected String getFileSizeCondition() {
    long l;
    if ((getConfig()).filterMaxFileSize == 0L) {
      l = Long.MAX_VALUE;
    } else {
      l = (getConfig()).filterMaxFileSize;
    } 
    return String.format(Locale.CHINA, "%d <%s _size and _size <= %d", new Object[] { Long.valueOf(Math.max(0L, (getConfig()).filterMinFileSize)), "=", Long.valueOf(l) });
  }
  
  protected String getImageMimeTypeCondition() {
    List<String> list = (getConfig()).queryOnlyImageList;
    StringBuilder stringBuilder = new StringBuilder();
    for (byte b = 0; b < list.size(); b++) {
      String str1;
      String str2 = list.get(b);
      if (b == 0) {
        str1 = " AND ";
      } else {
        str1 = " OR ";
      } 
      stringBuilder.append(str1).append("mime_type='").append(str2).append("'");
    } 
    if (!(getConfig()).isGif && !(getConfig()).queryOnlyImageList.contains(PictureMimeType.ofGIF()))
      stringBuilder.append(" AND (mime_type!='image/gif')"); 
    if (!(getConfig()).isWebp && !(getConfig()).queryOnlyImageList.contains(PictureMimeType.ofWEBP()))
      stringBuilder.append(" AND (mime_type!='image/webp')"); 
    if (!(getConfig()).isBmp && !(getConfig()).queryOnlyImageList.contains(PictureMimeType.ofBMP()) && !(getConfig()).queryOnlyImageList.contains(PictureMimeType.ofXmsBMP()) && !(getConfig()).queryOnlyImageList.contains(PictureMimeType.ofWapBMP()))
      stringBuilder.append(" AND (mime_type!='image/bmp') AND (mime_type!='image/x-ms-bmp') AND (mime_type!='image/vnd.wap.wbmp')"); 
    if (!(getConfig()).isHeic && !(getConfig()).queryOnlyImageList.contains(PictureMimeType.ofHeic()))
      stringBuilder.append(" AND (mime_type!='image/heic')"); 
    return stringBuilder.toString();
  }
  
  protected abstract String getSelection();
  
  protected abstract String[] getSelectionArgs();
  
  protected abstract String getSortOrder();
  
  protected String getVideoMimeTypeCondition() {
    List<String> list = (getConfig()).queryOnlyVideoList;
    StringBuilder stringBuilder = new StringBuilder();
    for (byte b = 0; b < list.size(); b++) {
      String str1;
      String str2 = list.get(b);
      if (b == 0) {
        str1 = " AND ";
      } else {
        str1 = " OR ";
      } 
      stringBuilder.append(str1).append("mime_type='").append(str2).append("'");
    } 
    return stringBuilder.toString();
  }
  
  public abstract void loadAllAlbum(OnQueryAllAlbumListener<LocalMediaFolder> paramOnQueryAllAlbumListener);
  
  public abstract void loadOnlyInAppDirAllMedia(OnQueryAlbumListener<LocalMediaFolder> paramOnQueryAlbumListener);
  
  public abstract void loadPageMediaData(long paramLong, int paramInt1, int paramInt2, OnQueryDataResultListener<LocalMedia> paramOnQueryDataResultListener);
  
  protected abstract LocalMedia parseLocalMedia(Cursor paramCursor, boolean paramBoolean);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\loader\IBridgeMediaLoader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */