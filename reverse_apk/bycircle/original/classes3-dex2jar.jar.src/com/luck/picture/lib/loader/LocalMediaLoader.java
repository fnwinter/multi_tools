package com.luck.picture.lib.loader;

import android.content.Context;
import android.database.Cursor;
import android.text.TextUtils;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.config.SelectMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.entity.LocalMediaFolder;
import com.luck.picture.lib.interfaces.OnQueryAlbumListener;
import com.luck.picture.lib.interfaces.OnQueryAllAlbumListener;
import com.luck.picture.lib.interfaces.OnQueryDataResultListener;
import com.luck.picture.lib.thread.PictureThreadUtils;
import com.luck.picture.lib.utils.MediaUtils;
import com.luck.picture.lib.utils.SdkVersionUtils;
import com.luck.picture.lib.utils.SortUtils;
import java.util.ArrayList;
import java.util.List;

public final class LocalMediaLoader extends IBridgeMediaLoader {
  public LocalMediaLoader(Context paramContext, SelectorConfig paramSelectorConfig) {
    super(paramContext, paramSelectorConfig);
  }
  
  private LocalMediaFolder getImageFolder(String paramString1, String paramString2, String paramString3, List<LocalMediaFolder> paramList) {
    for (LocalMediaFolder localMediaFolder1 : paramList) {
      String str = localMediaFolder1.getFolderName();
      if (!TextUtils.isEmpty(str) && TextUtils.equals(str, paramString3))
        return localMediaFolder1; 
    } 
    LocalMediaFolder localMediaFolder = new LocalMediaFolder();
    localMediaFolder.setFolderName(paramString3);
    localMediaFolder.setFirstImagePath(paramString1);
    localMediaFolder.setFirstMimeType(paramString2);
    paramList.add(localMediaFolder);
    return localMediaFolder;
  }
  
  private static String getSelectionArgsForAllMediaCondition(String paramString1, String paramString2, String paramString3, String paramString4) {
    return "(media_type=?" + paramString3 + " OR media_type=?" + paramString4 + " AND " + paramString1 + ") AND " + paramString2;
  }
  
  private static String getSelectionArgsForAudioMediaCondition(String paramString1, String paramString2) {
    return "media_type=?" + paramString2 + " AND " + paramString1;
  }
  
  private static String getSelectionArgsForImageMediaCondition(String paramString1, String paramString2) {
    return "media_type=?" + paramString2 + " AND " + paramString1;
  }
  
  private static String getSelectionArgsForVideoMediaCondition(String paramString1, String paramString2) {
    return "media_type=?" + paramString2 + " AND " + paramString1;
  }
  
  public String getAlbumFirstCover(long paramLong) {
    return null;
  }
  
  protected String getSelection() {
    String str1 = getDurationCondition();
    String str2 = getFileSizeCondition();
    int i = (getConfig()).chooseMode;
    return (i != 0) ? ((i != 1) ? ((i != 2) ? ((i != 3) ? null : getSelectionArgsForAudioMediaCondition(str1, getAudioMimeTypeCondition())) : getSelectionArgsForVideoMediaCondition(str1, getVideoMimeTypeCondition())) : getSelectionArgsForImageMediaCondition(str2, getImageMimeTypeCondition())) : getSelectionArgsForAllMediaCondition(str1, str2, getImageMimeTypeCondition(), getVideoMimeTypeCondition());
  }
  
  protected String[] getSelectionArgs() {
    int i = (getConfig()).chooseMode;
    return (i != 0) ? ((i != 1) ? ((i != 2) ? ((i != 3) ? null : new String[] { String.valueOf(2) }) : new String[] { String.valueOf(3) }) : new String[] { String.valueOf(1) }) : new String[] { String.valueOf(1), String.valueOf(3) };
  }
  
  protected String getSortOrder() {
    String str;
    if (TextUtils.isEmpty((getConfig()).sortOrder)) {
      str = "date_modified DESC";
    } else {
      str = (getConfig()).sortOrder;
    } 
    return str;
  }
  
  public void loadAllAlbum(final OnQueryAllAlbumListener<LocalMediaFolder> query) {
    PictureThreadUtils.executeByIo((PictureThreadUtils.Task)new PictureThreadUtils.SimpleTask<List<LocalMediaFolder>>() {
          final LocalMediaLoader this$0;
          
          final OnQueryAllAlbumListener val$query;
          
          public List<LocalMediaFolder> doInBackground() {
            ArrayList<LocalMediaFolder> arrayList = new ArrayList();
            Cursor cursor = LocalMediaLoader.this.getContext().getContentResolver().query(IBridgeMediaLoader.QUERY_URI, IBridgeMediaLoader.PROJECTION, LocalMediaLoader.this.getSelection(), LocalMediaLoader.this.getSelectionArgs(), LocalMediaLoader.this.getSortOrder());
            if (cursor != null)
              try {
                LocalMediaFolder localMediaFolder = new LocalMediaFolder();
                this();
                ArrayList<LocalMedia> arrayList1 = new ArrayList();
                this();
                if (cursor.getCount() > 0) {
                  cursor.moveToFirst();
                  while (true) {
                    LocalMedia localMedia = LocalMediaLoader.this.parseLocalMedia(cursor, false);
                    if (localMedia != null) {
                      LocalMediaFolder localMediaFolder1 = LocalMediaLoader.this.getImageFolder(localMedia.getPath(), localMedia.getMimeType(), localMedia.getParentFolderName(), arrayList);
                      localMediaFolder1.setBucketId(localMedia.getBucketId());
                      localMediaFolder1.getData().add(localMedia);
                      localMediaFolder1.setFolderTotalNum(localMediaFolder1.getFolderTotalNum() + 1);
                      localMediaFolder1.setBucketId(localMedia.getBucketId());
                      arrayList1.add(localMedia);
                      localMediaFolder.setFolderTotalNum(localMediaFolder.getFolderTotalNum() + 1);
                    } 
                    if (!cursor.moveToNext()) {
                      LocalMediaFolder localMediaFolder1 = SandboxFileLoader.loadInAppSandboxFolderFile(LocalMediaLoader.this.getContext(), (LocalMediaLoader.this.getConfig()).sandboxDir);
                      if (localMediaFolder1 != null) {
                        arrayList.add(localMediaFolder1);
                        localMediaFolder.setFolderTotalNum(localMediaFolder.getFolderTotalNum() + localMediaFolder1.getFolderTotalNum());
                        localMediaFolder.setData(localMediaFolder1.getData());
                        arrayList1.addAll(0, localMediaFolder1.getData());
                        if (60 > localMediaFolder1.getFolderTotalNum())
                          if (arrayList1.size() > 60) {
                            SortUtils.sortLocalMediaAddedTime(arrayList1.subList(0, 60));
                          } else {
                            SortUtils.sortLocalMediaAddedTime(arrayList1);
                          }  
                      } 
                      if (arrayList1.size() > 0) {
                        String str;
                        SortUtils.sortFolder(arrayList);
                        arrayList.add(0, localMediaFolder);
                        localMediaFolder.setFirstImagePath(((LocalMedia)arrayList1.get(0)).getPath());
                        localMediaFolder.setFirstMimeType(((LocalMedia)arrayList1.get(0)).getMimeType());
                        if (TextUtils.isEmpty((LocalMediaLoader.this.getConfig()).defaultAlbumName)) {
                          int i;
                          Context context;
                          if ((LocalMediaLoader.this.getConfig()).chooseMode == SelectMimeType.ofAudio()) {
                            context = LocalMediaLoader.this.getContext();
                            i = R.string.ps_all_audio;
                          } else {
                            context = LocalMediaLoader.this.getContext();
                            i = R.string.ps_camera_roll;
                          } 
                          str = context.getString(i);
                        } else {
                          str = (LocalMediaLoader.this.getConfig()).defaultAlbumName;
                        } 
                        localMediaFolder.setFolderName(str);
                        localMediaFolder.setBucketId(-1L);
                        localMediaFolder.setData(arrayList1);
                      } 
                      break;
                    } 
                  } 
                } 
              } catch (Exception exception) {
                exception.printStackTrace();
                if (cursor != null && !cursor.isClosed()) {
                  cursor.close();
                  return arrayList;
                } 
              } finally {
                Exception exception;
              }  
            if (cursor != null && !cursor.isClosed()) {
              cursor.close();
              return arrayList;
            } 
            return arrayList;
          }
          
          public void onSuccess(List<LocalMediaFolder> param1List) {
            PictureThreadUtils.cancel((PictureThreadUtils.Task)this);
            OnQueryAllAlbumListener onQueryAllAlbumListener = query;
            if (onQueryAllAlbumListener != null)
              onQueryAllAlbumListener.onComplete(param1List); 
          }
        });
  }
  
  public void loadOnlyInAppDirAllMedia(final OnQueryAlbumListener<LocalMediaFolder> listener) {
    PictureThreadUtils.executeByIo((PictureThreadUtils.Task)new PictureThreadUtils.SimpleTask<LocalMediaFolder>() {
          final LocalMediaLoader this$0;
          
          final OnQueryAlbumListener val$listener;
          
          public LocalMediaFolder doInBackground() {
            return SandboxFileLoader.loadInAppSandboxFolderFile(LocalMediaLoader.this.getContext(), (LocalMediaLoader.this.getConfig()).sandboxDir);
          }
          
          public void onSuccess(LocalMediaFolder param1LocalMediaFolder) {
            PictureThreadUtils.cancel((PictureThreadUtils.Task)this);
            OnQueryAlbumListener onQueryAlbumListener = listener;
            if (onQueryAlbumListener != null)
              onQueryAlbumListener.onComplete(param1LocalMediaFolder); 
          }
        });
  }
  
  public void loadPageMediaData(long paramLong, int paramInt1, int paramInt2, OnQueryDataResultListener<LocalMedia> paramOnQueryDataResultListener) {}
  
  protected LocalMedia parseLocalMedia(Cursor paramCursor, boolean paramBoolean) {
    String str3;
    int i6 = paramCursor.getColumnIndexOrThrow(PROJECTION[0]);
    int j = paramCursor.getColumnIndexOrThrow(PROJECTION[1]);
    int i = paramCursor.getColumnIndexOrThrow(PROJECTION[2]);
    int i3 = paramCursor.getColumnIndexOrThrow(PROJECTION[3]);
    int i4 = paramCursor.getColumnIndexOrThrow(PROJECTION[4]);
    int k = paramCursor.getColumnIndexOrThrow(PROJECTION[5]);
    int n = paramCursor.getColumnIndexOrThrow(PROJECTION[6]);
    int i1 = paramCursor.getColumnIndexOrThrow(PROJECTION[7]);
    int m = paramCursor.getColumnIndexOrThrow(PROJECTION[8]);
    int i2 = paramCursor.getColumnIndexOrThrow(PROJECTION[9]);
    int i7 = paramCursor.getColumnIndexOrThrow(PROJECTION[10]);
    int i5 = paramCursor.getColumnIndexOrThrow(PROJECTION[11]);
    long l4 = paramCursor.getLong(i6);
    long l5 = paramCursor.getLong(i7);
    String str5 = paramCursor.getString(i);
    String str4 = paramCursor.getString(j);
    if (SdkVersionUtils.isQ()) {
      str3 = MediaUtils.getRealPathUri(l4, str5);
    } else {
      str3 = str4;
    } 
    String str2 = str5;
    if (TextUtils.isEmpty(str5))
      str2 = PictureMimeType.ofJPEG(); 
    if (str2.endsWith("image/*")) {
      str5 = MediaUtils.getMimeTypeFromMediaUrl(str4);
      str2 = str5;
      if (!(getConfig()).isGif) {
        str2 = str5;
        if (PictureMimeType.isHasGif(str5))
          return null; 
      } 
    } 
    if (str2.endsWith("image/*"))
      return null; 
    if (!(getConfig()).isWebp && str2.startsWith(PictureMimeType.ofWEBP()))
      return null; 
    if (!(getConfig()).isBmp && PictureMimeType.isHasBmp(str2))
      return null; 
    if (!(getConfig()).isHeic && PictureMimeType.isHasHeic(str2))
      return null; 
    i = paramCursor.getInt(i3);
    j = paramCursor.getInt(i4);
    i5 = paramCursor.getInt(i5);
    if (i5 == 90 || i5 == 270) {
      i = paramCursor.getInt(i4);
      j = paramCursor.getInt(i3);
    } 
    long l3 = paramCursor.getLong(k);
    long l2 = paramCursor.getLong(n);
    String str6 = paramCursor.getString(i1);
    str5 = paramCursor.getString(m);
    long l1 = paramCursor.getLong(i2);
    String str1 = str5;
    if (TextUtils.isEmpty(str5))
      str1 = PictureMimeType.getUrlToFileName(str4); 
    if ((getConfig()).isFilterSizeDuration && l2 > 0L && l2 < 1024L)
      return null; 
    if (PictureMimeType.isHasVideo(str2) || PictureMimeType.isHasAudio(str2)) {
      if ((getConfig()).filterVideoMinSecond > 0 && l3 < (getConfig()).filterVideoMinSecond)
        return null; 
      if ((getConfig()).filterVideoMaxSecond > 0 && l3 > (getConfig()).filterVideoMaxSecond)
        return null; 
      if ((getConfig()).isFilterSizeDuration && l3 <= 0L)
        return null; 
    } 
    LocalMedia localMedia = LocalMedia.create();
    localMedia.setId(l4);
    localMedia.setBucketId(l1);
    localMedia.setPath(str3);
    localMedia.setRealPath(str4);
    localMedia.setFileName(str1);
    localMedia.setParentFolderName(str6);
    localMedia.setDuration(l3);
    localMedia.setChooseModel((getConfig()).chooseMode);
    localMedia.setMimeType(str2);
    localMedia.setWidth(i);
    localMedia.setHeight(j);
    localMedia.setSize(l2);
    localMedia.setDateAddedTime(l5);
    return (this.mConfig.onQueryFilterListener != null && this.mConfig.onQueryFilterListener.onFilter(localMedia)) ? null : localMedia;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\loader\LocalMediaLoader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */