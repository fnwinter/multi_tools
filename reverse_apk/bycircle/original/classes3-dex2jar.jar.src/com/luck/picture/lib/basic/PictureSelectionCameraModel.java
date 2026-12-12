package com.luck.picture.lib.basic;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import androidx.activity.result.ActivityResultLauncher;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import com.luck.picture.lib.PictureOnlyCameraFragment;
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
import com.luck.picture.lib.interfaces.OnCameraInterceptListener;
import com.luck.picture.lib.interfaces.OnCustomLoadingListener;
import com.luck.picture.lib.interfaces.OnPermissionDeniedListener;
import com.luck.picture.lib.interfaces.OnPermissionDescriptionListener;
import com.luck.picture.lib.interfaces.OnPermissionsInterceptListener;
import com.luck.picture.lib.interfaces.OnRecordAudioInterceptListener;
import com.luck.picture.lib.interfaces.OnResultCallbackListener;
import com.luck.picture.lib.interfaces.OnSelectLimitTipsListener;
import com.luck.picture.lib.interfaces.OnVideoThumbnailEventListener;
import com.luck.picture.lib.utils.DoubleUtils;
import com.luck.picture.lib.utils.SdkVersionUtils;
import java.util.ArrayList;
import java.util.List;

public final class PictureSelectionCameraModel {
  private final SelectorConfig selectionConfig;
  
  private final PictureSelector selector;
  
  public PictureSelectionCameraModel(PictureSelector paramPictureSelector, int paramInt) {
    this.selector = paramPictureSelector;
    SelectorConfig selectorConfig = new SelectorConfig();
    this.selectionConfig = selectorConfig;
    SelectorProviders.getInstance().addSelectorConfigQueue(selectorConfig);
    selectorConfig.chooseMode = paramInt;
    selectorConfig.isOnlyCamera = true;
    selectorConfig.isDisplayTimeAxis = false;
    selectorConfig.isPreviewFullScreenMode = false;
    selectorConfig.isPreviewZoomEffect = false;
    selectorConfig.isOpenClickSound = false;
  }
  
  private PictureSelectionCameraModel setMaxSelectNum(int paramInt) {
    SelectorConfig selectorConfig = this.selectionConfig;
    if (selectorConfig.selectionMode == 1)
      paramInt = 1; 
    selectorConfig.maxSelectNum = paramInt;
    return this;
  }
  
  public PictureOnlyCameraFragment build() {
    Activity activity = this.selector.getActivity();
    if (activity != null) {
      if (activity instanceof IBridgePictureBehavior) {
        this.selectionConfig.isResultListenerBack = false;
        this.selectionConfig.isActivityResultBack = true;
        this.selectionConfig.onResultCallListener = null;
        return new PictureOnlyCameraFragment();
      } 
      throw new NullPointerException("Use only build PictureOnlyCameraFragment,Activity or Fragment interface needs to be implemented " + IBridgePictureBehavior.class);
    } 
    throw new NullPointerException("Activity cannot be null");
  }
  
  public PictureOnlyCameraFragment buildLaunch(int paramInt, OnResultCallbackListener<LocalMedia> paramOnResultCallbackListener) {
    Activity activity = this.selector.getActivity();
    if (activity != null) {
      if (paramOnResultCallbackListener != null) {
        this.selectionConfig.isResultListenerBack = true;
        this.selectionConfig.isActivityResultBack = false;
        this.selectionConfig.onResultCallListener = paramOnResultCallbackListener;
        if (activity instanceof FragmentActivity) {
          FragmentManager fragmentManager = ((FragmentActivity)activity).getSupportFragmentManager();
        } else {
          paramOnResultCallbackListener = null;
        } 
        if (paramOnResultCallbackListener != null) {
          PictureOnlyCameraFragment pictureOnlyCameraFragment = new PictureOnlyCameraFragment();
          Fragment fragment = paramOnResultCallbackListener.findFragmentByTag(pictureOnlyCameraFragment.getFragmentTag());
          if (fragment != null)
            paramOnResultCallbackListener.beginTransaction().remove(fragment).commitAllowingStateLoss(); 
          paramOnResultCallbackListener.beginTransaction().add(paramInt, (Fragment)pictureOnlyCameraFragment, pictureOnlyCameraFragment.getFragmentTag()).addToBackStack(pictureOnlyCameraFragment.getFragmentTag()).commitAllowingStateLoss();
          return pictureOnlyCameraFragment;
        } 
        throw new NullPointerException("FragmentManager cannot be null");
      } 
      throw new NullPointerException("OnResultCallbackListener cannot be null");
    } 
    throw new NullPointerException("Activity cannot be null");
  }
  
  public void forResult() {
    if (!DoubleUtils.isFastDoubleClick()) {
      Activity activity = this.selector.getActivity();
      if (activity != null) {
        FragmentManager fragmentManager;
        this.selectionConfig.isResultListenerBack = false;
        this.selectionConfig.isActivityResultBack = true;
        if (activity instanceof FragmentActivity) {
          fragmentManager = ((FragmentActivity)activity).getSupportFragmentManager();
        } else {
          fragmentManager = null;
        } 
        if (fragmentManager != null) {
          if (activity instanceof IBridgePictureBehavior) {
            Fragment fragment = fragmentManager.findFragmentByTag(PictureOnlyCameraFragment.TAG);
            if (fragment != null)
              fragmentManager.beginTransaction().remove(fragment).commitAllowingStateLoss(); 
            FragmentInjectManager.injectSystemRoomFragment(fragmentManager, PictureOnlyCameraFragment.TAG, (Fragment)PictureOnlyCameraFragment.newInstance());
          } else {
            throw new NullPointerException("Use only camera openCamera mode,Activity or Fragment interface needs to be implemented " + IBridgePictureBehavior.class);
          } 
        } else {
          throw new NullPointerException("FragmentManager cannot be null");
        } 
      } else {
        throw new NullPointerException("Activity cannot be null");
      } 
    } 
  }
  
  public void forResult(OnResultCallbackListener<LocalMedia> paramOnResultCallbackListener) {
    if (!DoubleUtils.isFastDoubleClick()) {
      Activity activity = this.selector.getActivity();
      if (activity != null) {
        if (paramOnResultCallbackListener != null) {
          this.selectionConfig.isResultListenerBack = true;
          this.selectionConfig.isActivityResultBack = false;
          this.selectionConfig.onResultCallListener = paramOnResultCallbackListener;
          if (activity instanceof FragmentActivity) {
            FragmentManager fragmentManager = ((FragmentActivity)activity).getSupportFragmentManager();
          } else {
            paramOnResultCallbackListener = null;
          } 
          if (paramOnResultCallbackListener != null) {
            Fragment fragment = paramOnResultCallbackListener.findFragmentByTag(PictureOnlyCameraFragment.TAG);
            if (fragment != null)
              paramOnResultCallbackListener.beginTransaction().remove(fragment).commitAllowingStateLoss(); 
            FragmentInjectManager.injectSystemRoomFragment((FragmentManager)paramOnResultCallbackListener, PictureOnlyCameraFragment.TAG, (Fragment)PictureOnlyCameraFragment.newInstance());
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
  
  public void forResultActivity(int paramInt) {
    if (!DoubleUtils.isFastDoubleClick()) {
      Activity activity = this.selector.getActivity();
      if (activity != null) {
        this.selectionConfig.isResultListenerBack = false;
        this.selectionConfig.isActivityResultBack = true;
        Intent intent = new Intent((Context)activity, PictureSelectorTransparentActivity.class);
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
  
  public void forResultActivity(ActivityResultLauncher<Intent> paramActivityResultLauncher) {
    if (!DoubleUtils.isFastDoubleClick()) {
      Activity activity = this.selector.getActivity();
      if (activity != null) {
        if (paramActivityResultLauncher != null) {
          this.selectionConfig.isResultListenerBack = false;
          this.selectionConfig.isActivityResultBack = true;
          paramActivityResultLauncher.launch(new Intent((Context)activity, PictureSelectorTransparentActivity.class));
          activity.overridePendingTransition(R.anim.ps_anim_fade_in, 0);
        } else {
          throw new NullPointerException("ActivityResultLauncher cannot be null");
        } 
      } else {
        throw new NullPointerException("Activity cannot be null");
      } 
    } 
  }
  
  public void forResultActivity(OnResultCallbackListener<LocalMedia> paramOnResultCallbackListener) {
    if (!DoubleUtils.isFastDoubleClick()) {
      Activity activity = this.selector.getActivity();
      if (activity != null) {
        if (paramOnResultCallbackListener != null) {
          this.selectionConfig.isResultListenerBack = true;
          this.selectionConfig.isActivityResultBack = false;
          this.selectionConfig.onResultCallListener = paramOnResultCallbackListener;
          activity.startActivity(new Intent((Context)activity, PictureSelectorTransparentActivity.class));
          activity.overridePendingTransition(R.anim.ps_anim_fade_in, 0);
        } else {
          throw new NullPointerException("OnResultCallbackListener cannot be null");
        } 
      } else {
        throw new NullPointerException("Activity cannot be null");
      } 
    } 
  }
  
  public PictureSelectionCameraModel isCameraAroundState(boolean paramBoolean) {
    this.selectionConfig.isCameraAroundState = paramBoolean;
    return this;
  }
  
  public PictureSelectionCameraModel isCameraForegroundService(boolean paramBoolean) {
    this.selectionConfig.isCameraForegroundService = paramBoolean;
    return this;
  }
  
  public PictureSelectionCameraModel isCameraRotateImage(boolean paramBoolean) {
    this.selectionConfig.isCameraRotateImage = paramBoolean;
    return this;
  }
  
  public PictureSelectionCameraModel isNewKeyBackMode(boolean paramBoolean) {
    this.selectionConfig.isNewKeyBackMode = paramBoolean;
    return this;
  }
  
  public PictureSelectionCameraModel isOriginalControl(boolean paramBoolean) {
    this.selectionConfig.isOriginalControl = paramBoolean;
    this.selectionConfig.isCheckOriginalImage = paramBoolean;
    return this;
  }
  
  public PictureSelectionCameraModel isOriginalSkipCompress(boolean paramBoolean) {
    this.selectionConfig.isOriginalSkipCompress = paramBoolean;
    return this;
  }
  
  public PictureSelectionCameraModel isQuickCapture(boolean paramBoolean) {
    this.selectionConfig.isQuickCapture = paramBoolean;
    return this;
  }
  
  public PictureSelectionCameraModel setAddBitmapWatermarkListener(OnBitmapWatermarkEventListener paramOnBitmapWatermarkEventListener) {
    if (this.selectionConfig.chooseMode != SelectMimeType.ofAudio())
      this.selectionConfig.onBitmapWatermarkListener = paramOnBitmapWatermarkEventListener; 
    return this;
  }
  
  public PictureSelectionCameraModel setCameraImageFormat(String paramString) {
    this.selectionConfig.cameraImageFormat = paramString;
    return this;
  }
  
  public PictureSelectionCameraModel setCameraImageFormatForQ(String paramString) {
    this.selectionConfig.cameraImageFormatForQ = paramString;
    return this;
  }
  
  public PictureSelectionCameraModel setCameraInterceptListener(OnCameraInterceptListener paramOnCameraInterceptListener) {
    this.selectionConfig.onCameraInterceptListener = paramOnCameraInterceptListener;
    return this;
  }
  
  public PictureSelectionCameraModel setCameraVideoFormat(String paramString) {
    this.selectionConfig.cameraVideoFormat = paramString;
    return this;
  }
  
  public PictureSelectionCameraModel setCameraVideoFormatForQ(String paramString) {
    this.selectionConfig.cameraVideoFormatForQ = paramString;
    return this;
  }
  
  @Deprecated
  public PictureSelectionCameraModel setCompressEngine(CompressEngine paramCompressEngine) {
    this.selectionConfig.compressEngine = paramCompressEngine;
    this.selectionConfig.isCompressEngine = true;
    return this;
  }
  
  public PictureSelectionCameraModel setCompressEngine(CompressFileEngine paramCompressFileEngine) {
    this.selectionConfig.compressFileEngine = paramCompressFileEngine;
    this.selectionConfig.isCompressEngine = true;
    return this;
  }
  
  @Deprecated
  public PictureSelectionCameraModel setCropEngine(CropEngine paramCropEngine) {
    this.selectionConfig.cropEngine = paramCropEngine;
    return this;
  }
  
  public PictureSelectionCameraModel setCropEngine(CropFileEngine paramCropFileEngine) {
    this.selectionConfig.cropFileEngine = paramCropFileEngine;
    return this;
  }
  
  public PictureSelectionCameraModel setCustomLoadingListener(OnCustomLoadingListener paramOnCustomLoadingListener) {
    this.selectionConfig.onCustomLoadingListener = paramOnCustomLoadingListener;
    return this;
  }
  
  public PictureSelectionCameraModel setDefaultLanguage(int paramInt) {
    this.selectionConfig.defaultLanguage = paramInt;
    return this;
  }
  
  public PictureSelectionCameraModel setLanguage(int paramInt) {
    this.selectionConfig.language = paramInt;
    return this;
  }
  
  public PictureSelectionCameraModel setMaxVideoSelectNum(int paramInt) {
    SelectorConfig selectorConfig = this.selectionConfig;
    if (selectorConfig.chooseMode == SelectMimeType.ofVideo())
      paramInt = 0; 
    selectorConfig.maxVideoSelectNum = paramInt;
    return this;
  }
  
  public PictureSelectionCameraModel setOfAllCameraType(int paramInt) {
    this.selectionConfig.ofAllCameraType = paramInt;
    return this;
  }
  
  public PictureSelectionCameraModel setOutputAudioDir(String paramString) {
    this.selectionConfig.outPutAudioDir = paramString;
    return this;
  }
  
  public PictureSelectionCameraModel setOutputAudioFileName(String paramString) {
    this.selectionConfig.outPutAudioFileName = paramString;
    return this;
  }
  
  public PictureSelectionCameraModel setOutputCameraDir(String paramString) {
    this.selectionConfig.outPutCameraDir = paramString;
    return this;
  }
  
  public PictureSelectionCameraModel setOutputCameraImageFileName(String paramString) {
    this.selectionConfig.outPutCameraImageFileName = paramString;
    return this;
  }
  
  public PictureSelectionCameraModel setOutputCameraVideoFileName(String paramString) {
    this.selectionConfig.outPutCameraVideoFileName = paramString;
    return this;
  }
  
  public PictureSelectionCameraModel setPermissionDeniedListener(OnPermissionDeniedListener paramOnPermissionDeniedListener) {
    this.selectionConfig.onPermissionDeniedListener = paramOnPermissionDeniedListener;
    return this;
  }
  
  public PictureSelectionCameraModel setPermissionDescriptionListener(OnPermissionDescriptionListener paramOnPermissionDescriptionListener) {
    this.selectionConfig.onPermissionDescriptionListener = paramOnPermissionDescriptionListener;
    return this;
  }
  
  public PictureSelectionCameraModel setPermissionsInterceptListener(OnPermissionsInterceptListener paramOnPermissionsInterceptListener) {
    this.selectionConfig.onPermissionsEventListener = paramOnPermissionsInterceptListener;
    return this;
  }
  
  public PictureSelectionCameraModel setRecordAudioInterceptListener(OnRecordAudioInterceptListener paramOnRecordAudioInterceptListener) {
    this.selectionConfig.onRecordAudioListener = paramOnRecordAudioInterceptListener;
    return this;
  }
  
  public PictureSelectionCameraModel setRecordVideoMaxSecond(int paramInt) {
    this.selectionConfig.recordVideoMaxSecond = paramInt;
    return this;
  }
  
  public PictureSelectionCameraModel setRecordVideoMinSecond(int paramInt) {
    this.selectionConfig.recordVideoMinSecond = paramInt;
    return this;
  }
  
  public PictureSelectionCameraModel setRequestedOrientation(int paramInt) {
    this.selectionConfig.requestedOrientation = paramInt;
    return this;
  }
  
  @Deprecated
  public PictureSelectionCameraModel setSandboxFileEngine(SandboxFileEngine paramSandboxFileEngine) {
    if (SdkVersionUtils.isQ()) {
      this.selectionConfig.sandboxFileEngine = paramSandboxFileEngine;
      this.selectionConfig.isSandboxFileEngine = true;
    } else {
      this.selectionConfig.isSandboxFileEngine = false;
    } 
    return this;
  }
  
  public PictureSelectionCameraModel setSandboxFileEngine(UriToFileTransformEngine paramUriToFileTransformEngine) {
    if (SdkVersionUtils.isQ()) {
      this.selectionConfig.uriToFileTransformEngine = paramUriToFileTransformEngine;
      this.selectionConfig.isSandboxFileEngine = true;
    } else {
      this.selectionConfig.isSandboxFileEngine = false;
    } 
    return this;
  }
  
  public PictureSelectionCameraModel setSelectLimitTipsListener(OnSelectLimitTipsListener paramOnSelectLimitTipsListener) {
    this.selectionConfig.onSelectLimitTipsListener = paramOnSelectLimitTipsListener;
    return this;
  }
  
  public PictureSelectionCameraModel setSelectMaxDurationSecond(int paramInt) {
    this.selectionConfig.selectMaxDurationSecond = paramInt * 1000;
    return this;
  }
  
  public PictureSelectionCameraModel setSelectMaxFileSize(long paramLong) {
    if (paramLong >= 1048576L) {
      this.selectionConfig.selectMaxFileSize = paramLong;
    } else {
      this.selectionConfig.selectMaxFileSize = paramLong * 1024L;
    } 
    return this;
  }
  
  public PictureSelectionCameraModel setSelectMinDurationSecond(int paramInt) {
    this.selectionConfig.selectMinDurationSecond = paramInt * 1000;
    return this;
  }
  
  public PictureSelectionCameraModel setSelectMinFileSize(long paramLong) {
    if (paramLong >= 1048576L) {
      this.selectionConfig.selectMinFileSize = paramLong;
    } else {
      this.selectionConfig.selectMinFileSize = paramLong * 1024L;
    } 
    return this;
  }
  
  public PictureSelectionCameraModel setSelectedData(List<LocalMedia> paramList) {
    if (paramList == null)
      return this; 
    setMaxSelectNum(paramList.size() + 1);
    setMaxVideoSelectNum(paramList.size() + 1);
    if (this.selectionConfig.selectionMode == 1 && this.selectionConfig.isDirectReturnSingle) {
      this.selectionConfig.selectedResult.clear();
    } else {
      this.selectionConfig.addAllSelectResult(new ArrayList<>(paramList));
    } 
    return this;
  }
  
  @Deprecated
  public PictureSelectionCameraModel setVideoQuality(int paramInt) {
    this.selectionConfig.videoQuality = paramInt;
    return this;
  }
  
  public PictureSelectionCameraModel setVideoThumbnailListener(OnVideoThumbnailEventListener paramOnVideoThumbnailEventListener) {
    if (this.selectionConfig.chooseMode != SelectMimeType.ofAudio())
      this.selectionConfig.onVideoThumbnailEventListener = paramOnVideoThumbnailEventListener; 
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\basic\PictureSelectionCameraModel.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */