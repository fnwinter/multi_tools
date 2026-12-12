package com.luck.picture.lib.basic;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.view.ViewGroup;
import android.widget.ListView;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import androidx.recyclerview.widget.RecyclerView;
import com.luck.picture.lib.PictureSelectorPreviewFragment;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.SelectMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.config.SelectorProviders;
import com.luck.picture.lib.engine.ImageEngine;
import com.luck.picture.lib.engine.VideoPlayerEngine;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.interfaces.OnCustomLoadingListener;
import com.luck.picture.lib.interfaces.OnExternalPreviewEventListener;
import com.luck.picture.lib.interfaces.OnInjectActivityPreviewListener;
import com.luck.picture.lib.interfaces.OnInjectLayoutResourceListener;
import com.luck.picture.lib.magical.BuildRecycleItemViewParams;
import com.luck.picture.lib.style.PictureSelectorStyle;
import com.luck.picture.lib.utils.ActivityCompatHelper;
import com.luck.picture.lib.utils.DensityUtil;
import com.luck.picture.lib.utils.DoubleUtils;
import java.util.ArrayList;

public final class PictureSelectionPreviewModel {
  private final SelectorConfig selectionConfig;
  
  private final PictureSelector selector;
  
  public PictureSelectionPreviewModel(PictureSelector paramPictureSelector) {
    this.selector = paramPictureSelector;
    SelectorConfig selectorConfig = new SelectorConfig();
    this.selectionConfig = selectorConfig;
    SelectorProviders.getInstance().addSelectorConfigQueue(selectorConfig);
    selectorConfig.isPreviewZoomEffect = false;
  }
  
  public PictureSelectionPreviewModel isAutoVideoPlay(boolean paramBoolean) {
    this.selectionConfig.isAutoVideoPlay = paramBoolean;
    return this;
  }
  
  @Deprecated
  public PictureSelectionPreviewModel isEnableVideoSize(boolean paramBoolean) {
    this.selectionConfig.isSyncWidthAndHeight = paramBoolean;
    return this;
  }
  
  public PictureSelectionPreviewModel isHidePreviewDownload(boolean paramBoolean) {
    this.selectionConfig.isHidePreviewDownload = paramBoolean;
    return this;
  }
  
  public PictureSelectionPreviewModel isLoopAutoVideoPlay(boolean paramBoolean) {
    this.selectionConfig.isLoopAutoPlay = paramBoolean;
    return this;
  }
  
  public PictureSelectionPreviewModel isNewKeyBackMode(boolean paramBoolean) {
    this.selectionConfig.isNewKeyBackMode = paramBoolean;
    return this;
  }
  
  public PictureSelectionPreviewModel isPreviewFullScreenMode(boolean paramBoolean) {
    this.selectionConfig.isPreviewFullScreenMode = paramBoolean;
    return this;
  }
  
  public PictureSelectionPreviewModel isPreviewZoomEffect(boolean paramBoolean, ViewGroup paramViewGroup) {
    return isPreviewZoomEffect(paramBoolean, this.selectionConfig.isPreviewFullScreenMode, paramViewGroup);
  }
  
  public PictureSelectionPreviewModel isPreviewZoomEffect(boolean paramBoolean1, boolean paramBoolean2, ViewGroup paramViewGroup) {
    if (paramViewGroup instanceof RecyclerView || paramViewGroup instanceof ListView) {
      if (paramBoolean1)
        if (paramBoolean2) {
          BuildRecycleItemViewParams.generateViewParams(paramViewGroup, 0);
        } else {
          BuildRecycleItemViewParams.generateViewParams(paramViewGroup, DensityUtil.getStatusBarHeight((Context)this.selector.getActivity()));
        }  
      this.selectionConfig.isPreviewZoomEffect = paramBoolean1;
      return this;
    } 
    throw new IllegalArgumentException(paramViewGroup.getClass().getCanonicalName() + " Must be " + RecyclerView.class + " or " + ListView.class);
  }
  
  public PictureSelectionPreviewModel isSyncWidthAndHeight(boolean paramBoolean) {
    this.selectionConfig.isSyncWidthAndHeight = paramBoolean;
    return this;
  }
  
  public PictureSelectionPreviewModel isUseSystemVideoPlayer(boolean paramBoolean) {
    this.selectionConfig.isUseSystemVideoPlayer = paramBoolean;
    return this;
  }
  
  public PictureSelectionPreviewModel isVideoPauseResumePlay(boolean paramBoolean) {
    this.selectionConfig.isPauseResumePlay = paramBoolean;
    return this;
  }
  
  public PictureSelectionPreviewModel setAttachViewLifecycle(IBridgeViewLifecycle paramIBridgeViewLifecycle) {
    this.selectionConfig.viewLifecycle = paramIBridgeViewLifecycle;
    return this;
  }
  
  public PictureSelectionPreviewModel setCustomLoadingListener(OnCustomLoadingListener paramOnCustomLoadingListener) {
    this.selectionConfig.onCustomLoadingListener = paramOnCustomLoadingListener;
    return this;
  }
  
  public PictureSelectionPreviewModel setDefaultLanguage(int paramInt) {
    this.selectionConfig.defaultLanguage = paramInt;
    return this;
  }
  
  public PictureSelectionPreviewModel setExternalPreviewEventListener(OnExternalPreviewEventListener paramOnExternalPreviewEventListener) {
    this.selectionConfig.onExternalPreviewEventListener = paramOnExternalPreviewEventListener;
    return this;
  }
  
  public PictureSelectionPreviewModel setImageEngine(ImageEngine paramImageEngine) {
    this.selectionConfig.imageEngine = paramImageEngine;
    return this;
  }
  
  public PictureSelectionPreviewModel setInjectActivityPreviewFragment(OnInjectActivityPreviewListener paramOnInjectActivityPreviewListener) {
    this.selectionConfig.onInjectActivityPreviewListener = paramOnInjectActivityPreviewListener;
    return this;
  }
  
  public PictureSelectionPreviewModel setInjectLayoutResourceListener(OnInjectLayoutResourceListener paramOnInjectLayoutResourceListener) {
    boolean bool;
    SelectorConfig selectorConfig = this.selectionConfig;
    if (paramOnInjectLayoutResourceListener != null) {
      bool = true;
    } else {
      bool = false;
    } 
    selectorConfig.isInjectLayoutResource = bool;
    this.selectionConfig.onLayoutResourceListener = paramOnInjectLayoutResourceListener;
    return this;
  }
  
  public PictureSelectionPreviewModel setLanguage(int paramInt) {
    this.selectionConfig.language = paramInt;
    return this;
  }
  
  public PictureSelectionPreviewModel setSelectorUIStyle(PictureSelectorStyle paramPictureSelectorStyle) {
    if (paramPictureSelectorStyle != null)
      this.selectionConfig.selectorStyle = paramPictureSelectorStyle; 
    return this;
  }
  
  public PictureSelectionPreviewModel setVideoPlayerEngine(VideoPlayerEngine paramVideoPlayerEngine) {
    this.selectionConfig.videoPlayerEngine = paramVideoPlayerEngine;
    return this;
  }
  
  public void startActivityPreview(int paramInt, boolean paramBoolean, ArrayList<LocalMedia> paramArrayList) {
    if (!DoubleUtils.isFastDoubleClick()) {
      Activity activity = this.selector.getActivity();
      if (activity != null) {
        if (this.selectionConfig.imageEngine != null || this.selectionConfig.chooseMode == SelectMimeType.ofAudio()) {
          if (paramArrayList != null && paramArrayList.size() != 0) {
            Intent intent = new Intent((Context)activity, PictureSelectorTransparentActivity.class);
            this.selectionConfig.addSelectedPreviewResult(paramArrayList);
            intent.putExtra("com.luck.picture.lib.external_preview", true);
            intent.putExtra("com.luck.picture.lib.mode_type_source", 2);
            intent.putExtra("com.luck.picture.lib.current_preview_position", paramInt);
            intent.putExtra("com.luck.picture.lib.external_preview_display_delete", paramBoolean);
            Fragment fragment = this.selector.getFragment();
            if (fragment != null) {
              fragment.startActivity(intent);
            } else {
              activity.startActivity(intent);
            } 
            if (this.selectionConfig.isPreviewZoomEffect) {
              activity.overridePendingTransition(R.anim.ps_anim_fade_in, R.anim.ps_anim_fade_in);
            } else {
              activity.overridePendingTransition((this.selectionConfig.selectorStyle.getWindowAnimationStyle()).activityEnterAnimation, R.anim.ps_anim_fade_in);
            } 
          } else {
            throw new NullPointerException("preview data is null");
          } 
          return;
        } 
        throw new NullPointerException("imageEngine is null,Please implement ImageEngine");
      } 
      throw new NullPointerException("Activity cannot be null");
    } 
  }
  
  public void startFragmentPreview(int paramInt, boolean paramBoolean, ArrayList<LocalMedia> paramArrayList) {
    startFragmentPreview(null, paramInt, paramBoolean, paramArrayList);
  }
  
  public void startFragmentPreview(PictureSelectorPreviewFragment paramPictureSelectorPreviewFragment, int paramInt, boolean paramBoolean, ArrayList<LocalMedia> paramArrayList) {
    if (!DoubleUtils.isFastDoubleClick()) {
      Activity activity = this.selector.getActivity();
      if (activity != null) {
        if (this.selectionConfig.imageEngine != null || this.selectionConfig.chooseMode == SelectMimeType.ofAudio()) {
          if (paramArrayList != null && paramArrayList.size() != 0) {
            FragmentManager fragmentManager;
            if (activity instanceof FragmentActivity) {
              fragmentManager = ((FragmentActivity)activity).getSupportFragmentManager();
            } else {
              fragmentManager = null;
            } 
            if (fragmentManager != null) {
              String str;
              if (paramPictureSelectorPreviewFragment != null) {
                str = paramPictureSelectorPreviewFragment.getFragmentTag();
              } else {
                str = PictureSelectorPreviewFragment.TAG;
                paramPictureSelectorPreviewFragment = PictureSelectorPreviewFragment.newInstance();
              } 
              if (ActivityCompatHelper.checkFragmentNonExits((FragmentActivity)activity, str)) {
                paramArrayList = new ArrayList<>(paramArrayList);
                paramPictureSelectorPreviewFragment.setExternalPreviewData(paramInt, paramArrayList.size(), paramArrayList, paramBoolean);
                FragmentInjectManager.injectSystemRoomFragment(fragmentManager, str, (Fragment)paramPictureSelectorPreviewFragment);
              } 
            } else {
              throw new NullPointerException("FragmentManager cannot be null");
            } 
          } else {
            throw new NullPointerException("preview data is null");
          } 
          return;
        } 
        throw new NullPointerException("imageEngine is null,Please implement ImageEngine");
      } 
      throw new NullPointerException("Activity cannot be null");
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\basic\PictureSelectionPreviewModel.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */