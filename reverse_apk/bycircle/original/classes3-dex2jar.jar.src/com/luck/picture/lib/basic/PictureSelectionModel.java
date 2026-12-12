package com.luck.picture.lib.basic;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import androidx.activity.result.ActivityResultLauncher;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import com.luck.picture.lib.PictureSelectorFragment;
import com.luck.picture.lib.R;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.config.SelectMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.config.SelectorProviders;
import com.luck.picture.lib.engine.CompressEngine;
import com.luck.picture.lib.engine.CompressFileEngine;
import com.luck.picture.lib.engine.CropEngine;
import com.luck.picture.lib.engine.CropFileEngine;
import com.luck.picture.lib.engine.ExtendLoaderEngine;
import com.luck.picture.lib.engine.ImageEngine;
import com.luck.picture.lib.engine.SandboxFileEngine;
import com.luck.picture.lib.engine.UriToFileTransformEngine;
import com.luck.picture.lib.engine.VideoPlayerEngine;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.interfaces.OnBitmapWatermarkEventListener;
import com.luck.picture.lib.interfaces.OnCameraInterceptListener;
import com.luck.picture.lib.interfaces.OnCustomLoadingListener;
import com.luck.picture.lib.interfaces.OnGridItemSelectAnimListener;
import com.luck.picture.lib.interfaces.OnInjectLayoutResourceListener;
import com.luck.picture.lib.interfaces.OnMediaEditInterceptListener;
import com.luck.picture.lib.interfaces.OnPermissionDeniedListener;
import com.luck.picture.lib.interfaces.OnPermissionDescriptionListener;
import com.luck.picture.lib.interfaces.OnPermissionsInterceptListener;
import com.luck.picture.lib.interfaces.OnPreviewInterceptListener;
import com.luck.picture.lib.interfaces.OnQueryFilterListener;
import com.luck.picture.lib.interfaces.OnRecordAudioInterceptListener;
import com.luck.picture.lib.interfaces.OnResultCallbackListener;
import com.luck.picture.lib.interfaces.OnSelectAnimListener;
import com.luck.picture.lib.interfaces.OnSelectFilterListener;
import com.luck.picture.lib.interfaces.OnSelectLimitTipsListener;
import com.luck.picture.lib.interfaces.OnVideoThumbnailEventListener;
import com.luck.picture.lib.style.PictureSelectorStyle;
import com.luck.picture.lib.utils.DoubleUtils;
import com.luck.picture.lib.utils.SdkVersionUtils;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

public final class PictureSelectionModel {
  private final SelectorConfig selectionConfig;
  
  private final PictureSelector selector;
  
  public PictureSelectionModel(PictureSelector paramPictureSelector, int paramInt) {
    this.selector = paramPictureSelector;
    SelectorConfig selectorConfig = new SelectorConfig();
    this.selectionConfig = selectorConfig;
    SelectorProviders.getInstance().addSelectorConfigQueue(selectorConfig);
    selectorConfig.chooseMode = paramInt;
    setMaxVideoSelectNum(selectorConfig.maxVideoSelectNum);
  }
  
  public PictureSelectorFragment build() {
    Activity activity = this.selector.getActivity();
    if (activity != null) {
      if (activity instanceof IBridgePictureBehavior) {
        this.selectionConfig.isResultListenerBack = false;
        this.selectionConfig.isActivityResultBack = true;
        this.selectionConfig.onResultCallListener = null;
        return new PictureSelectorFragment();
      } 
      throw new NullPointerException("Use only build PictureSelectorFragment,Activity or Fragment interface needs to be implemented " + IBridgePictureBehavior.class);
    } 
    throw new NullPointerException("Activity cannot be null");
  }
  
  public PictureSelectorFragment buildLaunch(int paramInt, OnResultCallbackListener<LocalMedia> paramOnResultCallbackListener) {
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
          PictureSelectorFragment pictureSelectorFragment = new PictureSelectorFragment();
          Fragment fragment = paramOnResultCallbackListener.findFragmentByTag(pictureSelectorFragment.getFragmentTag());
          if (fragment != null)
            paramOnResultCallbackListener.beginTransaction().remove(fragment).commitAllowingStateLoss(); 
          paramOnResultCallbackListener.beginTransaction().add(paramInt, (Fragment)pictureSelectorFragment, pictureSelectorFragment.getFragmentTag()).addToBackStack(pictureSelectorFragment.getFragmentTag()).commitAllowingStateLoss();
          return pictureSelectorFragment;
        } 
        throw new NullPointerException("FragmentManager cannot be null");
      } 
      throw new NullPointerException("OnResultCallbackListener cannot be null");
    } 
    throw new NullPointerException("Activity cannot be null");
  }
  
  public void forResult(int paramInt) {
    if (!DoubleUtils.isFastDoubleClick()) {
      Activity activity = this.selector.getActivity();
      if (activity != null) {
        this.selectionConfig.isResultListenerBack = false;
        this.selectionConfig.isActivityResultBack = true;
        if (this.selectionConfig.imageEngine != null || this.selectionConfig.chooseMode == SelectMimeType.ofAudio()) {
          Intent intent = new Intent((Context)activity, PictureSelectorSupporterActivity.class);
          Fragment fragment = this.selector.getFragment();
          if (fragment != null) {
            fragment.startActivityForResult(intent, paramInt);
          } else {
            activity.startActivityForResult(intent, paramInt);
          } 
          activity.overridePendingTransition((this.selectionConfig.selectorStyle.getWindowAnimationStyle()).activityEnterAnimation, R.anim.ps_anim_fade_in);
          return;
        } 
        throw new NullPointerException("imageEngine is null,Please implement ImageEngine");
      } 
      throw new NullPointerException("Activity cannot be null");
    } 
  }
  
  public void forResult(ActivityResultLauncher<Intent> paramActivityResultLauncher) {
    if (!DoubleUtils.isFastDoubleClick()) {
      Activity activity = this.selector.getActivity();
      if (activity != null) {
        if (paramActivityResultLauncher != null) {
          this.selectionConfig.isResultListenerBack = false;
          this.selectionConfig.isActivityResultBack = true;
          if (this.selectionConfig.imageEngine != null || this.selectionConfig.chooseMode == SelectMimeType.ofAudio()) {
            paramActivityResultLauncher.launch(new Intent((Context)activity, PictureSelectorSupporterActivity.class));
            activity.overridePendingTransition((this.selectionConfig.selectorStyle.getWindowAnimationStyle()).activityEnterAnimation, R.anim.ps_anim_fade_in);
            return;
          } 
          throw new NullPointerException("imageEngine is null,Please implement ImageEngine");
        } 
        throw new NullPointerException("ActivityResultLauncher cannot be null");
      } 
      throw new NullPointerException("Activity cannot be null");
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
          if (this.selectionConfig.imageEngine != null || this.selectionConfig.chooseMode == SelectMimeType.ofAudio()) {
            activity.startActivity(new Intent((Context)activity, PictureSelectorSupporterActivity.class));
            activity.overridePendingTransition((this.selectionConfig.selectorStyle.getWindowAnimationStyle()).activityEnterAnimation, R.anim.ps_anim_fade_in);
            return;
          } 
          throw new NullPointerException("imageEngine is null,Please implement ImageEngine");
        } 
        throw new NullPointerException("OnResultCallbackListener cannot be null");
      } 
      throw new NullPointerException("Activity cannot be null");
    } 
  }
  
  public PictureSelectionModel isAutoVideoPlay(boolean paramBoolean) {
    this.selectionConfig.isAutoVideoPlay = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isAutomaticTitleRecyclerTop(boolean paramBoolean) {
    this.selectionConfig.isAutomaticTitleRecyclerTop = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isBmp(boolean paramBoolean) {
    this.selectionConfig.isBmp = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isCameraAroundState(boolean paramBoolean) {
    this.selectionConfig.isCameraAroundState = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isCameraForegroundService(boolean paramBoolean) {
    this.selectionConfig.isCameraForegroundService = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isCameraRotateImage(boolean paramBoolean) {
    this.selectionConfig.isCameraRotateImage = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isDirectReturnSingle(boolean paramBoolean) {
    boolean bool2 = false;
    if (paramBoolean)
      this.selectionConfig.isFastSlidingSelect = false; 
    SelectorConfig selectorConfig = this.selectionConfig;
    boolean bool1 = bool2;
    if (selectorConfig.selectionMode == 1) {
      bool1 = bool2;
      if (paramBoolean)
        bool1 = true; 
    } 
    selectorConfig.isDirectReturnSingle = bool1;
    return this;
  }
  
  public PictureSelectionModel isDisplayCamera(boolean paramBoolean) {
    this.selectionConfig.isDisplayCamera = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isDisplayTimeAxis(boolean paramBoolean) {
    this.selectionConfig.isDisplayTimeAxis = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isEmptyResultReturn(boolean paramBoolean) {
    this.selectionConfig.isEmptyResultReturn = paramBoolean;
    return this;
  }
  
  @Deprecated
  public PictureSelectionModel isEnableVideoSize(boolean paramBoolean) {
    this.selectionConfig.isSyncWidthAndHeight = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isFastSlidingSelect(boolean paramBoolean) {
    if (this.selectionConfig.isDirectReturnSingle) {
      this.selectionConfig.isFastSlidingSelect = false;
    } else {
      this.selectionConfig.isFastSlidingSelect = paramBoolean;
    } 
    return this;
  }
  
  public PictureSelectionModel isFilterSizeDuration(boolean paramBoolean) {
    this.selectionConfig.isFilterSizeDuration = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isGif(boolean paramBoolean) {
    this.selectionConfig.isGif = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isHeic(boolean paramBoolean) {
    this.selectionConfig.isHeic = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isLoopAutoVideoPlay(boolean paramBoolean) {
    this.selectionConfig.isLoopAutoPlay = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isMaxSelectEnabledMask(boolean paramBoolean) {
    this.selectionConfig.isMaxSelectEnabledMask = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isNewKeyBackMode(boolean paramBoolean) {
    this.selectionConfig.isNewKeyBackMode = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isOnlyObtainSandboxDir(boolean paramBoolean) {
    this.selectionConfig.isOnlySandboxDir = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isOpenClickSound(boolean paramBoolean) {
    this.selectionConfig.isOpenClickSound = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isOriginalControl(boolean paramBoolean) {
    this.selectionConfig.isOriginalControl = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isOriginalSkipCompress(boolean paramBoolean) {
    this.selectionConfig.isOriginalSkipCompress = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isPageStrategy(boolean paramBoolean) {
    this.selectionConfig.isPageStrategy = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isPageStrategy(boolean paramBoolean, int paramInt) {
    this.selectionConfig.isPageStrategy = paramBoolean;
    SelectorConfig selectorConfig = this.selectionConfig;
    int i = paramInt;
    if (paramInt < 10)
      i = 60; 
    selectorConfig.pageSize = i;
    return this;
  }
  
  @Deprecated
  public PictureSelectionModel isPageStrategy(boolean paramBoolean1, int paramInt, boolean paramBoolean2) {
    this.selectionConfig.isPageStrategy = paramBoolean1;
    SelectorConfig selectorConfig = this.selectionConfig;
    int i = paramInt;
    if (paramInt < 10)
      i = 60; 
    selectorConfig.pageSize = i;
    this.selectionConfig.isFilterInvalidFile = paramBoolean2;
    return this;
  }
  
  @Deprecated
  public PictureSelectionModel isPageStrategy(boolean paramBoolean1, boolean paramBoolean2) {
    this.selectionConfig.isPageStrategy = paramBoolean1;
    this.selectionConfig.isFilterInvalidFile = paramBoolean2;
    return this;
  }
  
  public PictureSelectionModel isPageSyncAlbumCount(boolean paramBoolean) {
    this.selectionConfig.isPageSyncAsCount = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isPreloadFirst(boolean paramBoolean) {
    this.selectionConfig.isPreloadFirst = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isPreviewAudio(boolean paramBoolean) {
    this.selectionConfig.isEnablePreviewAudio = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isPreviewFullScreenMode(boolean paramBoolean) {
    this.selectionConfig.isPreviewFullScreenMode = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isPreviewImage(boolean paramBoolean) {
    this.selectionConfig.isEnablePreviewImage = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isPreviewVideo(boolean paramBoolean) {
    this.selectionConfig.isEnablePreviewVideo = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isPreviewZoomEffect(boolean paramBoolean) {
    if (this.selectionConfig.chooseMode == SelectMimeType.ofAudio()) {
      this.selectionConfig.isPreviewZoomEffect = false;
    } else {
      this.selectionConfig.isPreviewZoomEffect = paramBoolean;
    } 
    return this;
  }
  
  public PictureSelectionModel isQuickCapture(boolean paramBoolean) {
    this.selectionConfig.isQuickCapture = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isSelectZoomAnim(boolean paramBoolean) {
    this.selectionConfig.isSelectZoomAnim = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isSyncCover(boolean paramBoolean) {
    this.selectionConfig.isSyncCover = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isSyncWidthAndHeight(boolean paramBoolean) {
    this.selectionConfig.isSyncWidthAndHeight = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isUseSystemVideoPlayer(boolean paramBoolean) {
    this.selectionConfig.isUseSystemVideoPlayer = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isVideoPauseResumePlay(boolean paramBoolean) {
    this.selectionConfig.isPauseResumePlay = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isWebp(boolean paramBoolean) {
    this.selectionConfig.isWebp = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel isWithSelectVideoImage(boolean paramBoolean) {
    SelectorConfig selectorConfig = this.selectionConfig;
    if (selectorConfig.chooseMode == SelectMimeType.ofAll() && paramBoolean) {
      paramBoolean = true;
    } else {
      paramBoolean = false;
    } 
    selectorConfig.isWithVideoImage = paramBoolean;
    return this;
  }
  
  public PictureSelectionModel setAddBitmapWatermarkListener(OnBitmapWatermarkEventListener paramOnBitmapWatermarkEventListener) {
    if (this.selectionConfig.chooseMode != SelectMimeType.ofAudio())
      this.selectionConfig.onBitmapWatermarkListener = paramOnBitmapWatermarkEventListener; 
    return this;
  }
  
  public PictureSelectionModel setAttachViewLifecycle(IBridgeViewLifecycle paramIBridgeViewLifecycle) {
    this.selectionConfig.viewLifecycle = paramIBridgeViewLifecycle;
    return this;
  }
  
  public PictureSelectionModel setCameraImageFormat(String paramString) {
    this.selectionConfig.cameraImageFormat = paramString;
    return this;
  }
  
  public PictureSelectionModel setCameraImageFormatForQ(String paramString) {
    this.selectionConfig.cameraImageFormatForQ = paramString;
    return this;
  }
  
  public PictureSelectionModel setCameraInterceptListener(OnCameraInterceptListener paramOnCameraInterceptListener) {
    this.selectionConfig.onCameraInterceptListener = paramOnCameraInterceptListener;
    return this;
  }
  
  public PictureSelectionModel setCameraVideoFormat(String paramString) {
    this.selectionConfig.cameraVideoFormat = paramString;
    return this;
  }
  
  public PictureSelectionModel setCameraVideoFormatForQ(String paramString) {
    this.selectionConfig.cameraVideoFormatForQ = paramString;
    return this;
  }
  
  @Deprecated
  public PictureSelectionModel setCompressEngine(CompressEngine paramCompressEngine) {
    this.selectionConfig.compressEngine = paramCompressEngine;
    this.selectionConfig.isCompressEngine = true;
    return this;
  }
  
  public PictureSelectionModel setCompressEngine(CompressFileEngine paramCompressFileEngine) {
    this.selectionConfig.compressFileEngine = paramCompressFileEngine;
    this.selectionConfig.isCompressEngine = true;
    return this;
  }
  
  @Deprecated
  public PictureSelectionModel setCropEngine(CropEngine paramCropEngine) {
    this.selectionConfig.cropEngine = paramCropEngine;
    return this;
  }
  
  public PictureSelectionModel setCropEngine(CropFileEngine paramCropFileEngine) {
    this.selectionConfig.cropFileEngine = paramCropFileEngine;
    return this;
  }
  
  public PictureSelectionModel setCustomLoadingListener(OnCustomLoadingListener paramOnCustomLoadingListener) {
    this.selectionConfig.onCustomLoadingListener = paramOnCustomLoadingListener;
    return this;
  }
  
  public PictureSelectionModel setDefaultAlbumName(String paramString) {
    this.selectionConfig.defaultAlbumName = paramString;
    return this;
  }
  
  public PictureSelectionModel setDefaultLanguage(int paramInt) {
    this.selectionConfig.defaultLanguage = paramInt;
    return this;
  }
  
  public PictureSelectionModel setEditMediaInterceptListener(OnMediaEditInterceptListener paramOnMediaEditInterceptListener) {
    this.selectionConfig.onEditMediaEventListener = paramOnMediaEditInterceptListener;
    return this;
  }
  
  @Deprecated
  public PictureSelectionModel setExtendLoaderEngine(ExtendLoaderEngine paramExtendLoaderEngine) {
    this.selectionConfig.loaderDataEngine = paramExtendLoaderEngine;
    this.selectionConfig.isLoaderDataEngine = true;
    return this;
  }
  
  public PictureSelectionModel setFilterMaxFileSize(long paramLong) {
    if (paramLong >= 1048576L) {
      this.selectionConfig.filterMaxFileSize = paramLong;
    } else {
      this.selectionConfig.filterMaxFileSize = paramLong * 1024L;
    } 
    return this;
  }
  
  public PictureSelectionModel setFilterMinFileSize(long paramLong) {
    if (paramLong >= 1048576L) {
      this.selectionConfig.filterMinFileSize = paramLong;
    } else {
      this.selectionConfig.filterMinFileSize = paramLong * 1024L;
    } 
    return this;
  }
  
  public PictureSelectionModel setFilterVideoMaxSecond(int paramInt) {
    this.selectionConfig.filterVideoMaxSecond = paramInt * 1000;
    return this;
  }
  
  public PictureSelectionModel setFilterVideoMinSecond(int paramInt) {
    this.selectionConfig.filterVideoMinSecond = paramInt * 1000;
    return this;
  }
  
  public PictureSelectionModel setGridItemSelectAnimListener(OnGridItemSelectAnimListener paramOnGridItemSelectAnimListener) {
    this.selectionConfig.onItemSelectAnimListener = paramOnGridItemSelectAnimListener;
    return this;
  }
  
  public PictureSelectionModel setImageEngine(ImageEngine paramImageEngine) {
    this.selectionConfig.imageEngine = paramImageEngine;
    return this;
  }
  
  public PictureSelectionModel setImageSpanCount(int paramInt) {
    this.selectionConfig.imageSpanCount = paramInt;
    return this;
  }
  
  public PictureSelectionModel setInjectLayoutResourceListener(OnInjectLayoutResourceListener paramOnInjectLayoutResourceListener) {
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
  
  public PictureSelectionModel setLanguage(int paramInt) {
    this.selectionConfig.language = paramInt;
    return this;
  }
  
  public PictureSelectionModel setLoaderFactoryEngine(IBridgeLoaderFactory paramIBridgeLoaderFactory) {
    this.selectionConfig.loaderFactory = paramIBridgeLoaderFactory;
    this.selectionConfig.isLoaderFactoryEngine = true;
    return this;
  }
  
  public PictureSelectionModel setMagicalEffectInterpolator(InterpolatorFactory paramInterpolatorFactory) {
    this.selectionConfig.interpolatorFactory = paramInterpolatorFactory;
    return this;
  }
  
  public PictureSelectionModel setMaxSelectNum(int paramInt) {
    SelectorConfig selectorConfig = this.selectionConfig;
    if (selectorConfig.selectionMode == 1)
      paramInt = 1; 
    selectorConfig.maxSelectNum = paramInt;
    return this;
  }
  
  public PictureSelectionModel setMaxVideoSelectNum(int paramInt) {
    SelectorConfig selectorConfig = this.selectionConfig;
    if (selectorConfig.chooseMode == SelectMimeType.ofVideo())
      paramInt = 0; 
    selectorConfig.maxVideoSelectNum = paramInt;
    return this;
  }
  
  public PictureSelectionModel setMinAudioSelectNum(int paramInt) {
    this.selectionConfig.minAudioSelectNum = paramInt;
    return this;
  }
  
  public PictureSelectionModel setMinSelectNum(int paramInt) {
    this.selectionConfig.minSelectNum = paramInt;
    return this;
  }
  
  public PictureSelectionModel setMinVideoSelectNum(int paramInt) {
    this.selectionConfig.minVideoSelectNum = paramInt;
    return this;
  }
  
  public PictureSelectionModel setOfAllCameraType(int paramInt) {
    this.selectionConfig.ofAllCameraType = paramInt;
    return this;
  }
  
  public PictureSelectionModel setOutputAudioDir(String paramString) {
    this.selectionConfig.outPutAudioDir = paramString;
    return this;
  }
  
  public PictureSelectionModel setOutputAudioFileName(String paramString) {
    this.selectionConfig.outPutAudioFileName = paramString;
    return this;
  }
  
  public PictureSelectionModel setOutputCameraDir(String paramString) {
    this.selectionConfig.outPutCameraDir = paramString;
    return this;
  }
  
  public PictureSelectionModel setOutputCameraImageFileName(String paramString) {
    this.selectionConfig.outPutCameraImageFileName = paramString;
    return this;
  }
  
  public PictureSelectionModel setOutputCameraVideoFileName(String paramString) {
    this.selectionConfig.outPutCameraVideoFileName = paramString;
    return this;
  }
  
  public PictureSelectionModel setPermissionDeniedListener(OnPermissionDeniedListener paramOnPermissionDeniedListener) {
    this.selectionConfig.onPermissionDeniedListener = paramOnPermissionDeniedListener;
    return this;
  }
  
  public PictureSelectionModel setPermissionDescriptionListener(OnPermissionDescriptionListener paramOnPermissionDescriptionListener) {
    this.selectionConfig.onPermissionDescriptionListener = paramOnPermissionDescriptionListener;
    return this;
  }
  
  public PictureSelectionModel setPermissionsInterceptListener(OnPermissionsInterceptListener paramOnPermissionsInterceptListener) {
    this.selectionConfig.onPermissionsEventListener = paramOnPermissionsInterceptListener;
    return this;
  }
  
  public PictureSelectionModel setPreviewInterceptListener(OnPreviewInterceptListener paramOnPreviewInterceptListener) {
    this.selectionConfig.onPreviewInterceptListener = paramOnPreviewInterceptListener;
    return this;
  }
  
  public PictureSelectionModel setQueryFilterListener(OnQueryFilterListener paramOnQueryFilterListener) {
    this.selectionConfig.onQueryFilterListener = paramOnQueryFilterListener;
    return this;
  }
  
  public PictureSelectionModel setQueryOnlyMimeType(String... paramVarArgs) {
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++) {
      String str = paramVarArgs[b];
      if (PictureMimeType.isHasImage(str)) {
        if (!this.selectionConfig.queryOnlyImageList.contains(str))
          this.selectionConfig.queryOnlyImageList.add(str); 
      } else if (PictureMimeType.isHasVideo(str)) {
        if (!this.selectionConfig.queryOnlyVideoList.contains(str))
          this.selectionConfig.queryOnlyVideoList.add(str); 
      } else if (PictureMimeType.isHasAudio(str) && !this.selectionConfig.queryOnlyAudioList.contains(str)) {
        this.selectionConfig.queryOnlyAudioList.add(str);
      } 
    } 
    return this;
  }
  
  public PictureSelectionModel setQuerySandboxDir(String paramString) {
    this.selectionConfig.sandboxDir = paramString;
    return this;
  }
  
  public PictureSelectionModel setQuerySortOrder(String paramString) {
    if (!TextUtils.isEmpty(paramString))
      this.selectionConfig.sortOrder = paramString; 
    return this;
  }
  
  public PictureSelectionModel setRecordAudioInterceptListener(OnRecordAudioInterceptListener paramOnRecordAudioInterceptListener) {
    this.selectionConfig.onRecordAudioListener = paramOnRecordAudioInterceptListener;
    return this;
  }
  
  public PictureSelectionModel setRecordVideoMaxSecond(int paramInt) {
    this.selectionConfig.recordVideoMaxSecond = paramInt;
    return this;
  }
  
  public PictureSelectionModel setRecordVideoMinSecond(int paramInt) {
    this.selectionConfig.recordVideoMinSecond = paramInt;
    return this;
  }
  
  public PictureSelectionModel setRecyclerAnimationMode(int paramInt) {
    this.selectionConfig.animationMode = paramInt;
    return this;
  }
  
  public PictureSelectionModel setRequestedOrientation(int paramInt) {
    this.selectionConfig.requestedOrientation = paramInt;
    return this;
  }
  
  @Deprecated
  public PictureSelectionModel setSandboxFileEngine(SandboxFileEngine paramSandboxFileEngine) {
    if (SdkVersionUtils.isQ()) {
      this.selectionConfig.sandboxFileEngine = paramSandboxFileEngine;
      this.selectionConfig.isSandboxFileEngine = true;
    } else {
      this.selectionConfig.isSandboxFileEngine = false;
    } 
    return this;
  }
  
  public PictureSelectionModel setSandboxFileEngine(UriToFileTransformEngine paramUriToFileTransformEngine) {
    if (SdkVersionUtils.isQ()) {
      this.selectionConfig.uriToFileTransformEngine = paramUriToFileTransformEngine;
      this.selectionConfig.isSandboxFileEngine = true;
    } else {
      this.selectionConfig.isSandboxFileEngine = false;
    } 
    return this;
  }
  
  public PictureSelectionModel setSelectAnimListener(OnSelectAnimListener paramOnSelectAnimListener) {
    this.selectionConfig.onSelectAnimListener = paramOnSelectAnimListener;
    return this;
  }
  
  public PictureSelectionModel setSelectFilterListener(OnSelectFilterListener paramOnSelectFilterListener) {
    this.selectionConfig.onSelectFilterListener = paramOnSelectFilterListener;
    return this;
  }
  
  public PictureSelectionModel setSelectLimitTipsListener(OnSelectLimitTipsListener paramOnSelectLimitTipsListener) {
    this.selectionConfig.onSelectLimitTipsListener = paramOnSelectLimitTipsListener;
    return this;
  }
  
  public PictureSelectionModel setSelectMaxDurationSecond(int paramInt) {
    this.selectionConfig.selectMaxDurationSecond = paramInt * 1000;
    return this;
  }
  
  public PictureSelectionModel setSelectMaxFileSize(long paramLong) {
    if (paramLong >= 1048576L) {
      this.selectionConfig.selectMaxFileSize = paramLong;
    } else {
      this.selectionConfig.selectMaxFileSize = paramLong * 1024L;
    } 
    return this;
  }
  
  public PictureSelectionModel setSelectMinDurationSecond(int paramInt) {
    this.selectionConfig.selectMinDurationSecond = paramInt * 1000;
    return this;
  }
  
  public PictureSelectionModel setSelectMinFileSize(long paramLong) {
    if (paramLong >= 1048576L) {
      this.selectionConfig.selectMinFileSize = paramLong;
    } else {
      this.selectionConfig.selectMinFileSize = paramLong * 1024L;
    } 
    return this;
  }
  
  public PictureSelectionModel setSelectedData(List<LocalMedia> paramList) {
    if (paramList == null)
      return this; 
    if (this.selectionConfig.selectionMode == 1 && this.selectionConfig.isDirectReturnSingle) {
      this.selectionConfig.selectedResult.clear();
    } else {
      this.selectionConfig.addAllSelectResult(new ArrayList<>(paramList));
    } 
    return this;
  }
  
  public PictureSelectionModel setSelectionMode(int paramInt) {
    this.selectionConfig.selectionMode = paramInt;
    SelectorConfig selectorConfig = this.selectionConfig;
    int i = selectorConfig.selectionMode;
    paramInt = 1;
    if (i != 1)
      paramInt = this.selectionConfig.maxSelectNum; 
    selectorConfig.maxSelectNum = paramInt;
    return this;
  }
  
  public PictureSelectionModel setSelectorUIStyle(PictureSelectorStyle paramPictureSelectorStyle) {
    if (paramPictureSelectorStyle != null)
      this.selectionConfig.selectorStyle = paramPictureSelectorStyle; 
    return this;
  }
  
  public PictureSelectionModel setSkipCropMimeType(String... paramVarArgs) {
    if (paramVarArgs != null && paramVarArgs.length > 0)
      this.selectionConfig.skipCropList.addAll(Arrays.asList(paramVarArgs)); 
    return this;
  }
  
  public PictureSelectionModel setVideoPlayerEngine(VideoPlayerEngine paramVideoPlayerEngine) {
    this.selectionConfig.videoPlayerEngine = paramVideoPlayerEngine;
    return this;
  }
  
  @Deprecated
  public PictureSelectionModel setVideoQuality(int paramInt) {
    this.selectionConfig.videoQuality = paramInt;
    return this;
  }
  
  public PictureSelectionModel setVideoThumbnailListener(OnVideoThumbnailEventListener paramOnVideoThumbnailEventListener) {
    if (this.selectionConfig.chooseMode != SelectMimeType.ofAudio())
      this.selectionConfig.onVideoThumbnailEventListener = paramOnVideoThumbnailEventListener; 
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\basic\PictureSelectionModel.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */