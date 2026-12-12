package com.luck.picture.lib.basic;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import androidx.activity.result.ActivityResultLauncher;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import com.luck.picture.lib.PictureSelectorSystemFragment;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.SelectMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.config.SelectorProviders;
import com.luck.picture.lib.engine.CompressEngine;
import com.luck.picture.lib.engine.CompressFileEngine;
import com.luck.picture.lib.engine.CropEngine;
import com.luck.picture.lib.engine.CropFileEngine;
import com.luck.picture.lib.engine.SandboxFileEngine;
import com.luck.picture.lib.engine.UriToFileTransformEngine;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.interfaces.OnBitmapWatermarkEventListener;
import com.luck.picture.lib.interfaces.OnCustomLoadingListener;
import com.luck.picture.lib.interfaces.OnPermissionDeniedListener;
import com.luck.picture.lib.interfaces.OnPermissionDescriptionListener;
import com.luck.picture.lib.interfaces.OnPermissionsInterceptListener;
import com.luck.picture.lib.interfaces.OnResultCallbackListener;
import com.luck.picture.lib.interfaces.OnSelectFilterListener;
import com.luck.picture.lib.interfaces.OnSelectLimitTipsListener;
import com.luck.picture.lib.interfaces.OnVideoThumbnailEventListener;
import com.luck.picture.lib.utils.DoubleUtils;
import com.luck.picture.lib.utils.SdkVersionUtils;
import java.util.Arrays;

public final class PictureSelectionSystemModel {
  private final SelectorConfig selectionConfig;
  
  private final PictureSelector selector;
  
  public PictureSelectionSystemModel(PictureSelector paramPictureSelector, int paramInt) {
    this.selector = paramPictureSelector;
    SelectorConfig selectorConfig = new SelectorConfig();
    this.selectionConfig = selectorConfig;
    SelectorProviders.getInstance().addSelectorConfigQueue(selectorConfig);
    selectorConfig.chooseMode = paramInt;
    selectorConfig.isPreviewFullScreenMode = false;
    selectorConfig.isPreviewZoomEffect = false;
  }
  
  public void forSystemResult() {
    if (!DoubleUtils.isFastDoubleClick()) {
      Activity activity = this.selector.getActivity();
      if (activity != null) {
        if (activity instanceof IBridgePictureBehavior) {
          this.selectionConfig.isActivityResultBack = true;
          SelectorConfig selectorConfig = this.selectionConfig;
          FragmentManager fragmentManager = null;
          selectorConfig.onResultCallListener = null;
          this.selectionConfig.isResultListenerBack = false;
          if (activity instanceof FragmentActivity)
            fragmentManager = ((FragmentActivity)activity).getSupportFragmentManager(); 
          if (fragmentManager != null) {
            Fragment fragment = fragmentManager.findFragmentByTag(PictureSelectorSystemFragment.TAG);
            if (fragment != null)
              fragmentManager.beginTransaction().remove(fragment).commitAllowingStateLoss(); 
            FragmentInjectManager.injectSystemRoomFragment(fragmentManager, PictureSelectorSystemFragment.TAG, (Fragment)PictureSelectorSystemFragment.newInstance());
          } else {
            throw new NullPointerException("FragmentManager cannot be null");
          } 
        } else {
          throw new NullPointerException("Use only forSystemResult();,Activity or Fragment interface needs to be implemented " + IBridgePictureBehavior.class);
        } 
      } else {
        throw new NullPointerException("Activity cannot be null");
      } 
    } 
  }
  
  public void forSystemResult(OnResultCallbackListener<LocalMedia> paramOnResultCallbackListener) {
    if (!DoubleUtils.isFastDoubleClick()) {
      Activity activity = this.selector.getActivity();
      if (activity != null) {
        if (paramOnResultCallbackListener != null) {
          this.selectionConfig.onResultCallListener = paramOnResultCallbackListener;
          this.selectionConfig.isResultListenerBack = true;
          this.selectionConfig.isActivityResultBack = false;
          if (activity instanceof FragmentActivity) {
            FragmentManager fragmentManager = ((FragmentActivity)activity).getSupportFragmentManager();
          } else {
            paramOnResultCallbackListener = null;
          } 
          if (paramOnResultCallbackListener != null) {
            Fragment fragment = paramOnResultCallbackListener.findFragmentByTag(PictureSelectorSystemFragment.TAG);
            if (fragment != null)
              paramOnResultCallbackListener.beginTransaction().remove(fragment).commitAllowingStateLoss(); 
            FragmentInjectManager.injectSystemRoomFragment((FragmentManager)paramOnResultCallbackListener, PictureSelectorSystemFragment.TAG, (Fragment)PictureSelectorSystemFragment.newInstance());
          } else {
            throw new NullPointerException("FragmentManager cannot be null");
          } 
        } else {
          throw new NullPointerException("OnResultCallbackListener cannot be null");
        } 
      } else {
        throw new NullPointerException("Activity cannot be null");
      } 
    } 
  }
  
  public void forSystemResultActivity(int paramInt) {
    if (!DoubleUtils.isFastDoubleClick()) {
      Activity activity = this.selector.getActivity();
      if (activity != null) {
        this.selectionConfig.isResultListenerBack = false;
        this.selectionConfig.isActivityResultBack = true;
        Intent intent = new Intent((Context)activity, PictureSelectorTransparentActivity.class);
        intent.putExtra("com.luck.picture.lib.mode_type_source", 1);
        Fragment fragment = this.selector.getFragment();
        if (fragment != null) {
          fragment.startActivityForResult(intent, paramInt);
        } else {
          activity.startActivityForResult(intent, paramInt);
        } 
        activity.overridePendingTransition(R.anim.ps_anim_fade_in, 0);
      } else {
        throw new NullPointerException("Activity cannot be null");
      } 
    } 
  }
  
  public void forSystemResultActivity(ActivityResultLauncher<Intent> paramActivityResultLauncher) {
    if (!DoubleUtils.isFastDoubleClick()) {
      Activity activity = this.selector.getActivity();
      if (activity != null) {
        if (paramActivityResultLauncher != null) {
          this.selectionConfig.isResultListenerBack = false;
          this.selectionConfig.isActivityResultBack = true;
          Intent intent = new Intent((Context)activity, PictureSelectorTransparentActivity.class);
          intent.putExtra("com.luck.picture.lib.mode_type_source", 1);
          paramActivityResultLauncher.launch(intent);
          activity.overridePendingTransition(R.anim.ps_anim_fade_in, 0);
        } else {
          throw new NullPointerException("ActivityResultLauncher cannot be null");
        } 
      } else {
        throw new NullPointerException("Activity cannot be null");
      } 
    } 
  }
  
  public void forSystemResultActivity(OnResultCallbackListener<LocalMedia> paramOnResultCallbackListener) {
    if (!DoubleUtils.isFastDoubleClick()) {
      Activity activity = this.selector.getActivity();
      if (activity != null) {
        if (paramOnResultCallbackListener != null) {
          this.selectionConfig.isResultListenerBack = true;
          this.selectionConfig.isActivityResultBack = false;
          this.selectionConfig.onResultCallListener = paramOnResultCallbackListener;
          Intent intent = new Intent((Context)activity, PictureSelectorTransparentActivity.class);
          intent.putExtra("com.luck.picture.lib.mode_type_source", 1);
          activity.startActivity(intent);
          activity.overridePendingTransition(R.anim.ps_anim_fade_in, 0);
        } else {
          throw new NullPointerException("OnResultCallbackListener cannot be null");
        } 
      } else {
        throw new NullPointerException("Activity cannot be null");
      } 
    } 
  }
  
  public PictureSelectionSystemModel isNewKeyBackMode(boolean paramBoolean) {
    this.selectionConfig.isNewKeyBackMode = paramBoolean;
    return this;
  }
  
  public PictureSelectionSystemModel isOriginalControl(boolean paramBoolean) {
    this.selectionConfig.isCheckOriginalImage = paramBoolean;
    return this;
  }
  
  public PictureSelectionSystemModel isOriginalSkipCompress(boolean paramBoolean) {
    this.selectionConfig.isOriginalSkipCompress = paramBoolean;
    return this;
  }
  
  public PictureSelectionSystemModel setAddBitmapWatermarkListener(OnBitmapWatermarkEventListener paramOnBitmapWatermarkEventListener) {
    if (this.selectionConfig.chooseMode != SelectMimeType.ofAudio())
      this.selectionConfig.onBitmapWatermarkListener = paramOnBitmapWatermarkEventListener; 
    return this;
  }
  
  @Deprecated
  public PictureSelectionSystemModel setCompressEngine(CompressEngine paramCompressEngine) {
    this.selectionConfig.compressEngine = paramCompressEngine;
    this.selectionConfig.isCompressEngine = true;
    return this;
  }
  
  public PictureSelectionSystemModel setCompressEngine(CompressFileEngine paramCompressFileEngine) {
    this.selectionConfig.compressFileEngine = paramCompressFileEngine;
    this.selectionConfig.isCompressEngine = true;
    return this;
  }
  
  @Deprecated
  public PictureSelectionSystemModel setCropEngine(CropEngine paramCropEngine) {
    this.selectionConfig.cropEngine = paramCropEngine;
    return this;
  }
  
  public PictureSelectionSystemModel setCropEngine(CropFileEngine paramCropFileEngine) {
    this.selectionConfig.cropFileEngine = paramCropFileEngine;
    return this;
  }
  
  public PictureSelectionSystemModel setCustomLoadingListener(OnCustomLoadingListener paramOnCustomLoadingListener) {
    this.selectionConfig.onCustomLoadingListener = paramOnCustomLoadingListener;
    return this;
  }
  
  public PictureSelectionSystemModel setPermissionDeniedListener(OnPermissionDeniedListener paramOnPermissionDeniedListener) {
    this.selectionConfig.onPermissionDeniedListener = paramOnPermissionDeniedListener;
    return this;
  }
  
  public PictureSelectionSystemModel setPermissionDescriptionListener(OnPermissionDescriptionListener paramOnPermissionDescriptionListener) {
    this.selectionConfig.onPermissionDescriptionListener = paramOnPermissionDescriptionListener;
    return this;
  }
  
  public PictureSelectionSystemModel setPermissionsInterceptListener(OnPermissionsInterceptListener paramOnPermissionsInterceptListener) {
    this.selectionConfig.onPermissionsEventListener = paramOnPermissionsInterceptListener;
    return this;
  }
  
  @Deprecated
  public PictureSelectionSystemModel setSandboxFileEngine(SandboxFileEngine paramSandboxFileEngine) {
    if (SdkVersionUtils.isQ()) {
      this.selectionConfig.sandboxFileEngine = paramSandboxFileEngine;
      this.selectionConfig.isSandboxFileEngine = true;
    } else {
      this.selectionConfig.isSandboxFileEngine = false;
    } 
    return this;
  }
  
  public PictureSelectionSystemModel setSandboxFileEngine(UriToFileTransformEngine paramUriToFileTransformEngine) {
    if (SdkVersionUtils.isQ()) {
      this.selectionConfig.uriToFileTransformEngine = paramUriToFileTransformEngine;
      this.selectionConfig.isSandboxFileEngine = true;
    } else {
      this.selectionConfig.isSandboxFileEngine = false;
    } 
    return this;
  }
  
  public PictureSelectionSystemModel setSelectFilterListener(OnSelectFilterListener paramOnSelectFilterListener) {
    this.selectionConfig.onSelectFilterListener = paramOnSelectFilterListener;
    return this;
  }
  
  public PictureSelectionSystemModel setSelectLimitTipsListener(OnSelectLimitTipsListener paramOnSelectLimitTipsListener) {
    this.selectionConfig.onSelectLimitTipsListener = paramOnSelectLimitTipsListener;
    return this;
  }
  
  public PictureSelectionSystemModel setSelectMaxDurationSecond(int paramInt) {
    this.selectionConfig.selectMaxDurationSecond = paramInt * 1000;
    return this;
  }
  
  public PictureSelectionSystemModel setSelectMaxFileSize(long paramLong) {
    if (paramLong >= 1048576L) {
      this.selectionConfig.selectMaxFileSize = paramLong;
    } else {
      this.selectionConfig.selectMaxFileSize = paramLong * 1024L;
    } 
    return this;
  }
  
  public PictureSelectionSystemModel setSelectMinDurationSecond(int paramInt) {
    this.selectionConfig.selectMinDurationSecond = paramInt * 1000;
    return this;
  }
  
  public PictureSelectionSystemModel setSelectMinFileSize(long paramLong) {
    if (paramLong >= 1048576L) {
      this.selectionConfig.selectMinFileSize = paramLong;
    } else {
      this.selectionConfig.selectMinFileSize = paramLong * 1024L;
    } 
    return this;
  }
  
  public PictureSelectionSystemModel setSelectionMode(int paramInt) {
    this.selectionConfig.selectionMode = paramInt;
    return this;
  }
  
  public PictureSelectionSystemModel setSkipCropMimeType(String... paramVarArgs) {
    if (paramVarArgs != null && paramVarArgs.length > 0)
      this.selectionConfig.skipCropList.addAll(Arrays.asList(paramVarArgs)); 
    return this;
  }
  
  public PictureSelectionSystemModel setVideoThumbnailListener(OnVideoThumbnailEventListener paramOnVideoThumbnailEventListener) {
    if (this.selectionConfig.chooseMode != SelectMimeType.ofAudio())
      this.selectionConfig.onVideoThumbnailEventListener = paramOnVideoThumbnailEventListener; 
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\basic\PictureSelectionSystemModel.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */