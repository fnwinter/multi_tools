package com.luck.picture.lib.basic;

import android.app.Activity;
import android.content.Context;
import android.text.TextUtils;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.config.SelectorProviders;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.entity.LocalMediaFolder;
import com.luck.picture.lib.interfaces.OnQueryAllAlbumListener;
import com.luck.picture.lib.interfaces.OnQueryDataResultListener;
import com.luck.picture.lib.interfaces.OnQueryDataSourceListener;
import com.luck.picture.lib.interfaces.OnQueryFilterListener;
import com.luck.picture.lib.loader.IBridgeMediaLoader;
import com.luck.picture.lib.loader.LocalMediaLoader;
import com.luck.picture.lib.loader.LocalMediaPageLoader;
import java.util.ArrayList;
import java.util.List;

public class PictureSelectionQueryModel {
  private final SelectorConfig selectionConfig;
  
  private final PictureSelector selector;
  
  public PictureSelectionQueryModel(PictureSelector paramPictureSelector, int paramInt) {
    this.selector = paramPictureSelector;
    SelectorConfig selectorConfig = new SelectorConfig();
    this.selectionConfig = selectorConfig;
    SelectorProviders.getInstance().addSelectorConfigQueue(selectorConfig);
    selectorConfig.chooseMode = paramInt;
  }
  
  public IBridgeMediaLoader buildMediaLoader() {
    Activity activity = this.selector.getActivity();
    if (activity != null) {
      LocalMediaPageLoader localMediaPageLoader;
      LocalMediaLoader localMediaLoader;
      if (this.selectionConfig.isPageStrategy) {
        localMediaPageLoader = new LocalMediaPageLoader((Context)activity, this.selectionConfig);
      } else {
        localMediaLoader = new LocalMediaLoader((Context)localMediaPageLoader, this.selectionConfig);
      } 
      return (IBridgeMediaLoader)localMediaLoader;
    } 
    throw new NullPointerException("Activity cannot be null");
  }
  
  public PictureSelectionQueryModel isBmp(boolean paramBoolean) {
    this.selectionConfig.isBmp = paramBoolean;
    return this;
  }
  
  public PictureSelectionQueryModel isGif(boolean paramBoolean) {
    this.selectionConfig.isGif = paramBoolean;
    return this;
  }
  
  public PictureSelectionQueryModel isHeic(boolean paramBoolean) {
    this.selectionConfig.isHeic = paramBoolean;
    return this;
  }
  
  public PictureSelectionQueryModel isPageStrategy(boolean paramBoolean) {
    this.selectionConfig.isPageStrategy = paramBoolean;
    return this;
  }
  
  public PictureSelectionQueryModel isPageStrategy(boolean paramBoolean, int paramInt) {
    this.selectionConfig.isPageStrategy = paramBoolean;
    SelectorConfig selectorConfig = this.selectionConfig;
    int i = paramInt;
    if (paramInt < 10)
      i = 60; 
    selectorConfig.pageSize = i;
    return this;
  }
  
  public PictureSelectionQueryModel isPageStrategy(boolean paramBoolean1, int paramInt, boolean paramBoolean2) {
    this.selectionConfig.isPageStrategy = paramBoolean1;
    SelectorConfig selectorConfig = this.selectionConfig;
    int i = paramInt;
    if (paramInt < 10)
      i = 60; 
    selectorConfig.pageSize = i;
    this.selectionConfig.isFilterInvalidFile = paramBoolean2;
    return this;
  }
  
  public PictureSelectionQueryModel isWebp(boolean paramBoolean) {
    this.selectionConfig.isWebp = paramBoolean;
    return this;
  }
  
  public void obtainAlbumData(final OnQueryDataSourceListener<LocalMediaFolder> call) {
    Activity activity = this.selector.getActivity();
    if (activity != null) {
      if (call != null) {
        LocalMediaPageLoader localMediaPageLoader;
        LocalMediaLoader localMediaLoader;
        if (this.selectionConfig.isPageStrategy) {
          localMediaPageLoader = new LocalMediaPageLoader((Context)activity, this.selectionConfig);
        } else {
          localMediaLoader = new LocalMediaLoader((Context)localMediaPageLoader, this.selectionConfig);
        } 
        localMediaLoader.loadAllAlbum(new OnQueryAllAlbumListener<LocalMediaFolder>() {
              final PictureSelectionQueryModel this$0;
              
              final OnQueryDataSourceListener val$call;
              
              public void onComplete(List<LocalMediaFolder> param1List) {
                call.onComplete(param1List);
              }
            });
        return;
      } 
      throw new NullPointerException("OnQueryDataSourceListener cannot be null");
    } 
    throw new NullPointerException("Activity cannot be null");
  }
  
  public void obtainMediaData(final OnQueryDataSourceListener<LocalMedia> call) {
    Activity activity = this.selector.getActivity();
    if (activity != null) {
      if (call != null) {
        LocalMediaPageLoader localMediaPageLoader;
        final LocalMediaLoader loader;
        if (this.selectionConfig.isPageStrategy) {
          localMediaPageLoader = new LocalMediaPageLoader((Context)activity, this.selectionConfig);
        } else {
          localMediaLoader = new LocalMediaLoader((Context)localMediaPageLoader, this.selectionConfig);
        } 
        localMediaLoader.loadAllAlbum(new OnQueryAllAlbumListener<LocalMediaFolder>() {
              final PictureSelectionQueryModel this$0;
              
              final OnQueryDataSourceListener val$call;
              
              final IBridgeMediaLoader val$loader;
              
              public void onComplete(List<LocalMediaFolder> param1List) {
                if (param1List != null && param1List.size() > 0) {
                  LocalMediaFolder localMediaFolder = param1List.get(0);
                  if (PictureSelectionQueryModel.this.selectionConfig.isPageStrategy) {
                    loader.loadPageMediaData(localMediaFolder.getBucketId(), 1, PictureSelectionQueryModel.this.selectionConfig.pageSize, new OnQueryDataResultListener<LocalMedia>() {
                          final PictureSelectionQueryModel.null this$1;
                          
                          public void onComplete(ArrayList<LocalMedia> param2ArrayList, boolean param2Boolean) {
                            call.onComplete(param2ArrayList);
                          }
                        });
                  } else {
                    ArrayList arrayList = localMediaFolder.getData();
                    call.onComplete(arrayList);
                  } 
                } 
              }
            });
        return;
      } 
      throw new NullPointerException("OnQueryDataSourceListener cannot be null");
    } 
    throw new NullPointerException("Activity cannot be null");
  }
  
  public PictureSelectionQueryModel setFilterMaxFileSize(long paramLong) {
    if (paramLong >= 1048576L) {
      this.selectionConfig.filterMaxFileSize = paramLong;
    } else {
      this.selectionConfig.filterMaxFileSize = paramLong * 1024L;
    } 
    return this;
  }
  
  public PictureSelectionQueryModel setFilterMinFileSize(long paramLong) {
    if (paramLong >= 1048576L) {
      this.selectionConfig.filterMinFileSize = paramLong;
    } else {
      this.selectionConfig.filterMinFileSize = paramLong * 1024L;
    } 
    return this;
  }
  
  public PictureSelectionQueryModel setFilterVideoMaxSecond(int paramInt) {
    this.selectionConfig.filterVideoMaxSecond = paramInt * 1000;
    return this;
  }
  
  public PictureSelectionQueryModel setFilterVideoMinSecond(int paramInt) {
    this.selectionConfig.filterVideoMinSecond = paramInt * 1000;
    return this;
  }
  
  public PictureSelectionQueryModel setQueryFilterListener(OnQueryFilterListener paramOnQueryFilterListener) {
    this.selectionConfig.onQueryFilterListener = paramOnQueryFilterListener;
    return this;
  }
  
  public PictureSelectionQueryModel setQuerySortOrder(String paramString) {
    if (!TextUtils.isEmpty(paramString))
      this.selectionConfig.sortOrder = paramString; 
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\basic\PictureSelectionQueryModel.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */