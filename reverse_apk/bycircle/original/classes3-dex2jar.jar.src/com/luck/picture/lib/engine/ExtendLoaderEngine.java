package com.luck.picture.lib.engine;

import android.content.Context;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.entity.LocalMediaFolder;
import com.luck.picture.lib.interfaces.OnQueryAlbumListener;
import com.luck.picture.lib.interfaces.OnQueryAllAlbumListener;
import com.luck.picture.lib.interfaces.OnQueryDataResultListener;

@Deprecated
public interface ExtendLoaderEngine {
  void loadAllAlbumData(Context paramContext, OnQueryAllAlbumListener<LocalMediaFolder> paramOnQueryAllAlbumListener);
  
  void loadFirstPageMediaData(Context paramContext, long paramLong, int paramInt1, int paramInt2, OnQueryDataResultListener<LocalMedia> paramOnQueryDataResultListener);
  
  void loadMoreMediaData(Context paramContext, long paramLong, int paramInt1, int paramInt2, int paramInt3, OnQueryDataResultListener<LocalMedia> paramOnQueryDataResultListener);
  
  void loadOnlyInAppDirAllMediaData(Context paramContext, OnQueryAlbumListener<LocalMediaFolder> paramOnQueryAlbumListener);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\engine\ExtendLoaderEngine.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */