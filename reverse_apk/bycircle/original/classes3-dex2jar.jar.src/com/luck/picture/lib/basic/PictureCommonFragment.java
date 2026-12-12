package com.luck.picture.lib.basic;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.Configuration;
import android.media.SoundPool;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcelable;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import androidx.activity.OnBackPressedCallback;
import androidx.fragment.app.Fragment;
import com.luck.picture.lib.R;
import com.luck.picture.lib.app.PictureAppMaster;
import com.luck.picture.lib.config.Crop;
import com.luck.picture.lib.config.PermissionEvent;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.config.SelectMimeType;
import com.luck.picture.lib.config.SelectorConfig;
import com.luck.picture.lib.config.SelectorProviders;
import com.luck.picture.lib.dialog.PhotoItemSelectedDialog;
import com.luck.picture.lib.dialog.PictureLoadingDialog;
import com.luck.picture.lib.dialog.RemindDialog;
import com.luck.picture.lib.engine.CropEngine;
import com.luck.picture.lib.engine.CropFileEngine;
import com.luck.picture.lib.engine.PictureSelectorEngine;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.immersive.ImmersiveManager;
import com.luck.picture.lib.interfaces.OnCallbackIndexListener;
import com.luck.picture.lib.interfaces.OnCallbackListener;
import com.luck.picture.lib.interfaces.OnItemClickListener;
import com.luck.picture.lib.interfaces.OnKeyValueResultCallbackListener;
import com.luck.picture.lib.interfaces.OnRequestPermissionListener;
import com.luck.picture.lib.interfaces.OnSelectFilterListener;
import com.luck.picture.lib.language.PictureLanguageUtils;
import com.luck.picture.lib.loader.IBridgeMediaLoader;
import com.luck.picture.lib.permissions.PermissionChecker;
import com.luck.picture.lib.permissions.PermissionConfig;
import com.luck.picture.lib.permissions.PermissionResultCallback;
import com.luck.picture.lib.permissions.PermissionUtil;
import com.luck.picture.lib.service.ForegroundService;
import com.luck.picture.lib.style.PictureWindowAnimationStyle;
import com.luck.picture.lib.style.SelectMainStyle;
import com.luck.picture.lib.thread.PictureThreadUtils;
import com.luck.picture.lib.utils.ActivityCompatHelper;
import com.luck.picture.lib.utils.BitmapUtils;
import com.luck.picture.lib.utils.DateUtils;
import com.luck.picture.lib.utils.FileDirMap;
import com.luck.picture.lib.utils.MediaStoreUtils;
import com.luck.picture.lib.utils.MediaUtils;
import com.luck.picture.lib.utils.PictureFileUtils;
import com.luck.picture.lib.utils.SdkVersionUtils;
import com.luck.picture.lib.utils.ToastUtils;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import org.json.JSONArray;
import org.json.JSONObject;

public abstract class PictureCommonFragment extends Fragment implements IPictureSelectorCommonEvent {
  public static final String TAG = "PictureCommonFragment";
  
  private Context context;
  
  private long enterAnimDuration;
  
  protected IBridgePictureBehavior iBridgePictureBehavior;
  
  protected IBridgeMediaLoader mLoader;
  
  private Dialog mLoadingDialog;
  
  protected int mPage = 1;
  
  private PermissionResultCallback mPermissionResultCallback;
  
  protected SelectorConfig selectorConfig;
  
  private int soundID;
  
  private SoundPool soundPool;
  
  protected Dialog tipsDialog;
  
  private void addBitmapWatermark(final ArrayList<LocalMedia> result) {
    final ConcurrentHashMap<Object, Object> queue = new ConcurrentHashMap<>();
    for (byte b = 0; b < result.size(); b++) {
      LocalMedia localMedia = result.get(b);
      if (!PictureMimeType.isHasAudio(localMedia.getMimeType()))
        concurrentHashMap.put(localMedia.getAvailablePath(), localMedia); 
    } 
    if (concurrentHashMap.size() == 0) {
      dispatchWatermarkResult(result);
    } else {
      for (Map.Entry<Object, Object> entry : concurrentHashMap.entrySet()) {
        String str = (String)entry.getKey();
        LocalMedia localMedia = (LocalMedia)entry.getValue();
        this.selectorConfig.onBitmapWatermarkListener.onAddBitmapWatermark(getAppContext(), str, localMedia.getMimeType(), new OnKeyValueResultCallbackListener() {
              final PictureCommonFragment this$0;
              
              final ConcurrentHashMap val$queue;
              
              final ArrayList val$result;
              
              public void onCallback(String param1String1, String param1String2) {
                if (TextUtils.isEmpty(param1String1)) {
                  PictureCommonFragment.this.dispatchWatermarkResult(result);
                } else {
                  LocalMedia localMedia = (LocalMedia)queue.get(param1String1);
                  if (localMedia != null) {
                    localMedia.setWatermarkPath(param1String2);
                    queue.remove(param1String1);
                  } 
                  if (queue.size() == 0)
                    PictureCommonFragment.this.dispatchWatermarkResult(result); 
                } 
              }
            });
      } 
    } 
  }
  
  private boolean checkCompleteSelectLimit() {
    if (this.selectorConfig.selectionMode == 2 && !this.selectorConfig.isOnlyCamera)
      if (this.selectorConfig.isWithVideoImage) {
        ArrayList<LocalMedia> arrayList = this.selectorConfig.getSelectedResult();
        byte b1 = 0;
        byte b3 = 0;
        byte b2 = b3;
        while (b1 < arrayList.size()) {
          if (PictureMimeType.isHasVideo(((LocalMedia)arrayList.get(b1)).getMimeType())) {
            b2++;
          } else {
            b3++;
          } 
          b1++;
        } 
        if (this.selectorConfig.minSelectNum > 0 && b3 < this.selectorConfig.minSelectNum) {
          if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), null, this.selectorConfig, 5))
            return true; 
          showTipsDialog(getString(R.string.ps_min_img_num, new Object[] { String.valueOf(this.selectorConfig.minSelectNum) }));
          return true;
        } 
        if (this.selectorConfig.minVideoSelectNum > 0 && b2 < this.selectorConfig.minVideoSelectNum) {
          if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), null, this.selectorConfig, 7))
            return true; 
          showTipsDialog(getString(R.string.ps_min_video_num, new Object[] { String.valueOf(this.selectorConfig.minVideoSelectNum) }));
          return true;
        } 
      } else {
        String str = this.selectorConfig.getResultFirstMimeType();
        if (PictureMimeType.isHasImage(str) && this.selectorConfig.minSelectNum > 0 && this.selectorConfig.getSelectCount() < this.selectorConfig.minSelectNum) {
          if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), null, this.selectorConfig, 5))
            return true; 
          showTipsDialog(getString(R.string.ps_min_img_num, new Object[] { String.valueOf(this.selectorConfig.minSelectNum) }));
          return true;
        } 
        if (PictureMimeType.isHasVideo(str) && this.selectorConfig.minVideoSelectNum > 0 && this.selectorConfig.getSelectCount() < this.selectorConfig.minVideoSelectNum) {
          if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), null, this.selectorConfig, 7))
            return true; 
          showTipsDialog(getString(R.string.ps_min_video_num, new Object[] { String.valueOf(this.selectorConfig.minVideoSelectNum) }));
          return true;
        } 
        if (PictureMimeType.isHasAudio(str) && this.selectorConfig.minAudioSelectNum > 0 && this.selectorConfig.getSelectCount() < this.selectorConfig.minAudioSelectNum) {
          if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), null, this.selectorConfig, 12))
            return true; 
          showTipsDialog(getString(R.string.ps_min_audio_num, new Object[] { String.valueOf(this.selectorConfig.minAudioSelectNum) }));
          return true;
        } 
      }  
    return false;
  }
  
  @Deprecated
  private void copyExternalPathToAppInDirFor29(final ArrayList<LocalMedia> result) {
    showLoading();
    PictureThreadUtils.executeByIo((PictureThreadUtils.Task)new PictureThreadUtils.SimpleTask<ArrayList<LocalMedia>>() {
          final PictureCommonFragment this$0;
          
          final ArrayList val$result;
          
          public ArrayList<LocalMedia> doInBackground() {
            for (byte b = 0; b < result.size(); b++) {
              LocalMedia localMedia = result.get(b);
              PictureCommonFragment.this.selectorConfig.sandboxFileEngine.onStartSandboxFileTransform(PictureCommonFragment.this.getAppContext(), PictureCommonFragment.this.selectorConfig.isCheckOriginalImage, b, localMedia, new OnCallbackIndexListener<LocalMedia>() {
                    final PictureCommonFragment.null this$1;
                    
                    public void onCall(LocalMedia param2LocalMedia, int param2Int) {
                      LocalMedia localMedia = result.get(param2Int);
                      localMedia.setSandboxPath(param2LocalMedia.getSandboxPath());
                      if (PictureCommonFragment.this.selectorConfig.isCheckOriginalImage) {
                        localMedia.setOriginalPath(param2LocalMedia.getOriginalPath());
                        localMedia.setOriginal(TextUtils.isEmpty(param2LocalMedia.getOriginalPath()) ^ true);
                      } 
                    }
                  });
            } 
            return result;
          }
          
          public void onSuccess(ArrayList<LocalMedia> param1ArrayList) {
            PictureThreadUtils.cancel((PictureThreadUtils.Task)this);
            PictureCommonFragment.this.dispatchUriToFileTransformResult(param1ArrayList);
          }
        });
  }
  
  private void copyOutputAudioToDir() {
    try {
      if (!TextUtils.isEmpty(this.selectorConfig.outPutAudioDir)) {
        String str;
        InputStream inputStream;
        if (PictureMimeType.isContent(this.selectorConfig.cameraPath)) {
          inputStream = PictureContentResolver.openInputStream(getAppContext(), Uri.parse(this.selectorConfig.cameraPath));
        } else {
          inputStream = new FileInputStream(this.selectorConfig.cameraPath);
        } 
        boolean bool = TextUtils.isEmpty(this.selectorConfig.outPutAudioFileName);
        if (bool) {
          str = "";
        } else if (this.selectorConfig.isOnlyCamera) {
          str = this.selectorConfig.outPutAudioFileName;
        } else {
          StringBuilder stringBuilder = new StringBuilder();
          this();
          str = stringBuilder.append(System.currentTimeMillis()).append("_").append(this.selectorConfig.outPutAudioFileName).toString();
        } 
        File file = PictureFileUtils.createCameraFile(getAppContext(), this.selectorConfig.chooseMode, str, "", this.selectorConfig.outPutAudioDir);
        FileOutputStream fileOutputStream = new FileOutputStream();
        this(file.getAbsolutePath());
        if (PictureFileUtils.writeFileFromIS(inputStream, fileOutputStream)) {
          MediaUtils.deleteUri(getAppContext(), this.selectorConfig.cameraPath);
          this.selectorConfig.cameraPath = file.getAbsolutePath();
        } 
      } 
    } catch (FileNotFoundException fileNotFoundException) {
      fileNotFoundException.printStackTrace();
    } 
  }
  
  private void createCompressEngine() {
    if (this.selectorConfig.isCompressEngine) {
      if (this.selectorConfig.compressFileEngine == null) {
        PictureSelectorEngine pictureSelectorEngine = PictureAppMaster.getInstance().getPictureSelectorEngine();
        if (pictureSelectorEngine != null)
          this.selectorConfig.compressFileEngine = pictureSelectorEngine.createCompressFileEngine(); 
      } 
      if (this.selectorConfig.compressEngine == null) {
        PictureSelectorEngine pictureSelectorEngine = PictureAppMaster.getInstance().getPictureSelectorEngine();
        if (pictureSelectorEngine != null)
          this.selectorConfig.compressEngine = pictureSelectorEngine.createCompressEngine(); 
      } 
    } 
  }
  
  private void createImageLoaderEngine() {
    if (this.selectorConfig.imageEngine == null) {
      PictureSelectorEngine pictureSelectorEngine = PictureAppMaster.getInstance().getPictureSelectorEngine();
      if (pictureSelectorEngine != null)
        this.selectorConfig.imageEngine = pictureSelectorEngine.createImageLoaderEngine(); 
    } 
  }
  
  private void createLayoutResourceListener() {
    if (this.selectorConfig.isInjectLayoutResource && this.selectorConfig.onLayoutResourceListener == null) {
      PictureSelectorEngine pictureSelectorEngine = PictureAppMaster.getInstance().getPictureSelectorEngine();
      if (pictureSelectorEngine != null)
        this.selectorConfig.onLayoutResourceListener = pictureSelectorEngine.createLayoutResourceListener(); 
    } 
  }
  
  private void createLoaderDataEngine() {
    if (this.selectorConfig.isLoaderDataEngine && this.selectorConfig.loaderDataEngine == null) {
      PictureSelectorEngine pictureSelectorEngine = PictureAppMaster.getInstance().getPictureSelectorEngine();
      if (pictureSelectorEngine != null)
        this.selectorConfig.loaderDataEngine = pictureSelectorEngine.createLoaderDataEngine(); 
    } 
    if (this.selectorConfig.isLoaderFactoryEngine && this.selectorConfig.loaderFactory == null) {
      PictureSelectorEngine pictureSelectorEngine = PictureAppMaster.getInstance().getPictureSelectorEngine();
      if (pictureSelectorEngine != null)
        this.selectorConfig.loaderFactory = pictureSelectorEngine.onCreateLoader(); 
    } 
  }
  
  private void createResultCallbackListener() {
    if (this.selectorConfig.isResultListenerBack && this.selectorConfig.onResultCallListener == null) {
      PictureSelectorEngine pictureSelectorEngine = PictureAppMaster.getInstance().getPictureSelectorEngine();
      if (pictureSelectorEngine != null)
        this.selectorConfig.onResultCallListener = pictureSelectorEngine.getResultCallbackListener(); 
    } 
  }
  
  private void createSandboxFileEngine() {
    if (this.selectorConfig.isSandboxFileEngine) {
      if (this.selectorConfig.uriToFileTransformEngine == null) {
        PictureSelectorEngine pictureSelectorEngine = PictureAppMaster.getInstance().getPictureSelectorEngine();
        if (pictureSelectorEngine != null)
          this.selectorConfig.uriToFileTransformEngine = pictureSelectorEngine.createUriToFileTransformEngine(); 
      } 
      if (this.selectorConfig.sandboxFileEngine == null) {
        PictureSelectorEngine pictureSelectorEngine = PictureAppMaster.getInstance().getPictureSelectorEngine();
        if (pictureSelectorEngine != null)
          this.selectorConfig.sandboxFileEngine = pictureSelectorEngine.createSandboxFileEngine(); 
      } 
    } 
  }
  
  private void createVideoPlayerEngine() {
    if (this.selectorConfig.videoPlayerEngine == null) {
      PictureSelectorEngine pictureSelectorEngine = PictureAppMaster.getInstance().getPictureSelectorEngine();
      if (pictureSelectorEngine != null)
        this.selectorConfig.videoPlayerEngine = pictureSelectorEngine.createVideoPlayerEngine(); 
    } 
  }
  
  private void dispatchHandleCamera(final Intent intent) {
    PictureThreadUtils.executeByIo((PictureThreadUtils.Task)new PictureThreadUtils.SimpleTask<LocalMedia>() {
          final PictureCommonFragment this$0;
          
          final Intent val$intent;
          
          public LocalMedia doInBackground() {
            String str = PictureCommonFragment.this.getOutputPath(intent);
            if (!TextUtils.isEmpty(str))
              PictureCommonFragment.this.selectorConfig.cameraPath = str; 
            if (TextUtils.isEmpty(PictureCommonFragment.this.selectorConfig.cameraPath))
              return null; 
            if (PictureCommonFragment.this.selectorConfig.chooseMode == SelectMimeType.ofAudio())
              PictureCommonFragment.this.copyOutputAudioToDir(); 
            PictureCommonFragment pictureCommonFragment = PictureCommonFragment.this;
            LocalMedia localMedia = pictureCommonFragment.buildLocalMedia(pictureCommonFragment.selectorConfig.cameraPath);
            localMedia.setCameraSource(true);
            return localMedia;
          }
          
          public void onSuccess(LocalMedia param1LocalMedia) {
            PictureThreadUtils.cancel((PictureThreadUtils.Task)this);
            if (param1LocalMedia != null) {
              PictureCommonFragment.this.onScannerScanFile(param1LocalMedia);
              PictureCommonFragment.this.dispatchCameraMediaResult(param1LocalMedia);
            } 
            PictureCommonFragment.this.selectorConfig.cameraPath = "";
          }
        });
  }
  
  private void dispatchUriToFileTransformResult(ArrayList<LocalMedia> paramArrayList) {
    showLoading();
    if (checkAddBitmapWatermark()) {
      addBitmapWatermark(paramArrayList);
    } else if (checkVideoThumbnail()) {
      videoThumbnail(paramArrayList);
    } else {
      onCallBackResult(paramArrayList);
    } 
  }
  
  private void dispatchWatermarkResult(ArrayList<LocalMedia> paramArrayList) {
    if (checkVideoThumbnail()) {
      videoThumbnail(paramArrayList);
    } else {
      onCallBackResult(paramArrayList);
    } 
  }
  
  private static String getTipsMsg(Context paramContext, String paramString, int paramInt) {
    return PictureMimeType.isHasVideo(paramString) ? paramContext.getString(R.string.ps_message_video_max_num, new Object[] { String.valueOf(paramInt) }) : (PictureMimeType.isHasAudio(paramString) ? paramContext.getString(R.string.ps_message_audio_max_num, new Object[] { String.valueOf(paramInt) }) : paramContext.getString(R.string.ps_message_max_num, new Object[] { String.valueOf(paramInt) }));
  }
  
  private void mergeOriginalImage(ArrayList<LocalMedia> paramArrayList) {
    if (this.selectorConfig.isCheckOriginalImage)
      for (byte b = 0; b < paramArrayList.size(); b++) {
        LocalMedia localMedia = paramArrayList.get(b);
        localMedia.setOriginal(true);
        localMedia.setOriginalPath(localMedia.getPath());
      }  
  }
  
  private void onCallBackResult(ArrayList<LocalMedia> paramArrayList) {
    if (!ActivityCompatHelper.isDestroy((Activity)getActivity())) {
      dismissLoading();
      if (this.selectorConfig.isActivityResultBack) {
        getActivity().setResult(-1, PictureSelector.putIntentResult(paramArrayList));
        onSelectFinish(-1, paramArrayList);
      } else if (this.selectorConfig.onResultCallListener != null) {
        this.selectorConfig.onResultCallListener.onResult(paramArrayList);
      } 
      onExitPictureSelector();
    } 
  }
  
  private void onScannerScanFile(LocalMedia paramLocalMedia) {
    if (ActivityCompatHelper.isDestroy((Activity)getActivity()))
      return; 
    if (SdkVersionUtils.isQ()) {
      if (PictureMimeType.isHasVideo(paramLocalMedia.getMimeType()) && PictureMimeType.isContent(paramLocalMedia.getPath()))
        new PictureMediaScannerConnection((Context)getActivity(), paramLocalMedia.getRealPath()); 
    } else {
      String str;
      if (PictureMimeType.isContent(paramLocalMedia.getPath())) {
        str = paramLocalMedia.getRealPath();
      } else {
        str = paramLocalMedia.getPath();
      } 
      new PictureMediaScannerConnection((Context)getActivity(), str);
      if (PictureMimeType.isHasImage(paramLocalMedia.getMimeType())) {
        File file = new File(str);
        int i = MediaUtils.getDCIMLastImageId(getAppContext(), file.getParent());
        if (i != -1)
          MediaUtils.removeMedia(getAppContext(), i); 
      } 
    } 
  }
  
  private void playClickEffect() {
    if (this.soundPool != null && this.selectorConfig.isOpenClickSound)
      this.soundPool.play(this.soundID, 0.1F, 0.5F, 0, 1, 1.0F); 
  }
  
  private void releaseSoundPool() {
    try {
      SoundPool soundPool = this.soundPool;
      if (soundPool != null) {
        soundPool.release();
        this.soundPool = null;
      } 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  private void setTranslucentStatusBar() {
    if (this.selectorConfig.isPreviewFullScreenMode) {
      SelectMainStyle selectMainStyle = this.selectorConfig.selectorStyle.getSelectMainStyle();
      ImmersiveManager.translucentStatusBar((Activity)requireActivity(), selectMainStyle.isDarkStatusBarBlack());
    } 
  }
  
  private void showTipsDialog(String paramString) {
    if (ActivityCompatHelper.isDestroy((Activity)getActivity()))
      return; 
    try {
      Dialog dialog = this.tipsDialog;
      if (dialog != null && dialog.isShowing())
        return; 
      RemindDialog remindDialog = RemindDialog.buildDialog(getAppContext(), paramString);
      this.tipsDialog = (Dialog)remindDialog;
      remindDialog.show();
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  private void uriToFileTransform29(final ArrayList<LocalMedia> result) {
    showLoading();
    final ConcurrentHashMap<Object, Object> queue = new ConcurrentHashMap<>();
    for (byte b = 0; b < result.size(); b++) {
      LocalMedia localMedia = result.get(b);
      concurrentHashMap.put(localMedia.getPath(), localMedia);
    } 
    if (concurrentHashMap.size() == 0) {
      dispatchUriToFileTransformResult(result);
    } else {
      PictureThreadUtils.executeByIo((PictureThreadUtils.Task)new PictureThreadUtils.SimpleTask<ArrayList<LocalMedia>>() {
            final PictureCommonFragment this$0;
            
            final ConcurrentHashMap val$queue;
            
            final ArrayList val$result;
            
            public ArrayList<LocalMedia> doInBackground() {
              Iterator<Map.Entry> iterator = queue.entrySet().iterator();
              while (iterator.hasNext()) {
                LocalMedia localMedia = (LocalMedia)((Map.Entry)iterator.next()).getValue();
                if (PictureCommonFragment.this.selectorConfig.isCheckOriginalImage || TextUtils.isEmpty(localMedia.getSandboxPath()))
                  PictureCommonFragment.this.selectorConfig.uriToFileTransformEngine.onUriToFileAsyncTransform(PictureCommonFragment.this.getAppContext(), localMedia.getPath(), localMedia.getMimeType(), new OnKeyValueResultCallbackListener() {
                        final PictureCommonFragment.null this$1;
                        
                        public void onCallback(String param2String1, String param2String2) {
                          if (TextUtils.isEmpty(param2String1))
                            return; 
                          LocalMedia localMedia = (LocalMedia)queue.get(param2String1);
                          if (localMedia != null) {
                            if (TextUtils.isEmpty(localMedia.getSandboxPath()))
                              localMedia.setSandboxPath(param2String2); 
                            if (PictureCommonFragment.this.selectorConfig.isCheckOriginalImage) {
                              localMedia.setOriginalPath(param2String2);
                              localMedia.setOriginal(TextUtils.isEmpty(param2String2) ^ true);
                            } 
                            queue.remove(param2String1);
                          } 
                        }
                      }); 
              } 
              return result;
            }
            
            public void onSuccess(ArrayList<LocalMedia> param1ArrayList) {
              PictureThreadUtils.cancel((PictureThreadUtils.Task)this);
              PictureCommonFragment.this.dispatchUriToFileTransformResult(param1ArrayList);
            }
          });
    } 
  }
  
  private void videoThumbnail(final ArrayList<LocalMedia> result) {
    final ConcurrentHashMap<Object, Object> queue = new ConcurrentHashMap<>();
    for (byte b = 0; b < result.size(); b++) {
      LocalMedia localMedia = result.get(b);
      String str = localMedia.getAvailablePath();
      if (PictureMimeType.isHasVideo(localMedia.getMimeType()) || PictureMimeType.isUrlHasVideo(str))
        concurrentHashMap.put(str, localMedia); 
    } 
    if (concurrentHashMap.size() == 0) {
      onCallBackResult(result);
    } else {
      for (Map.Entry<Object, Object> entry : concurrentHashMap.entrySet()) {
        this.selectorConfig.onVideoThumbnailEventListener.onVideoThumbnail(getAppContext(), (String)entry.getKey(), new OnKeyValueResultCallbackListener() {
              final PictureCommonFragment this$0;
              
              final ConcurrentHashMap val$queue;
              
              final ArrayList val$result;
              
              public void onCallback(String param1String1, String param1String2) {
                LocalMedia localMedia = (LocalMedia)queue.get(param1String1);
                if (localMedia != null) {
                  localMedia.setVideoThumbnailPath(param1String2);
                  queue.remove(param1String1);
                } 
                if (queue.size() == 0)
                  PictureCommonFragment.this.onCallBackResult(result); 
              }
            });
      } 
    } 
  }
  
  protected LocalMedia buildLocalMedia(String paramString) {
    LocalMedia localMedia = LocalMedia.generateLocalMedia(getAppContext(), paramString);
    localMedia.setChooseModel(this.selectorConfig.chooseMode);
    if (SdkVersionUtils.isQ() && !PictureMimeType.isContent(paramString)) {
      localMedia.setSandboxPath(paramString);
    } else {
      localMedia.setSandboxPath(null);
    } 
    if (this.selectorConfig.isCameraRotateImage && PictureMimeType.isHasImage(localMedia.getMimeType()))
      BitmapUtils.rotateImage(getAppContext(), paramString); 
    return localMedia;
  }
  
  public boolean checkAddBitmapWatermark() {
    boolean bool;
    if (this.selectorConfig.onBitmapWatermarkListener != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean checkCompressValidity() {
    if (this.selectorConfig.compressFileEngine != null)
      for (byte b = 0; b < this.selectorConfig.getSelectCount(); b++) {
        if (PictureMimeType.isHasImage(((LocalMedia)this.selectorConfig.getSelectedResult().get(b)).getMimeType()))
          return true; 
      }  
    return false;
  }
  
  public boolean checkCropValidity() {
    CropFileEngine cropFileEngine = this.selectorConfig.cropFileEngine;
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (cropFileEngine != null) {
      HashSet hashSet = new HashSet();
      List list = this.selectorConfig.skipCropList;
      if (list != null && list.size() > 0)
        hashSet.addAll(list); 
      if (this.selectorConfig.getSelectCount() == 1) {
        String str = this.selectorConfig.getResultFirstMimeType();
        bool1 = PictureMimeType.isHasImage(str);
        return (bool1 && hashSet.contains(str)) ? false : bool1;
      } 
      byte b = 0;
      int i;
      for (i = 0; b < this.selectorConfig.getSelectCount(); i = j) {
        LocalMedia localMedia = this.selectorConfig.getSelectedResult().get(b);
        int j = i;
        if (PictureMimeType.isHasImage(localMedia.getMimeType())) {
          j = i;
          if (hashSet.contains(localMedia.getMimeType()))
            j = i + 1; 
        } 
        b++;
      } 
      bool1 = bool2;
      if (i != this.selectorConfig.getSelectCount())
        bool1 = true; 
    } 
    return bool1;
  }
  
  public boolean checkOldCompressValidity() {
    if (this.selectorConfig.compressEngine != null)
      for (byte b = 0; b < this.selectorConfig.getSelectCount(); b++) {
        if (PictureMimeType.isHasImage(((LocalMedia)this.selectorConfig.getSelectedResult().get(b)).getMimeType()))
          return true; 
      }  
    return false;
  }
  
  public boolean checkOldCropValidity() {
    CropEngine cropEngine = this.selectorConfig.cropEngine;
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (cropEngine != null) {
      HashSet hashSet = new HashSet();
      List list = this.selectorConfig.skipCropList;
      if (list != null && list.size() > 0)
        hashSet.addAll(list); 
      if (this.selectorConfig.getSelectCount() == 1) {
        String str = this.selectorConfig.getResultFirstMimeType();
        bool1 = PictureMimeType.isHasImage(str);
        return (bool1 && hashSet.contains(str)) ? false : bool1;
      } 
      byte b = 0;
      int i;
      for (i = 0; b < this.selectorConfig.getSelectCount(); i = j) {
        LocalMedia localMedia = this.selectorConfig.getSelectedResult().get(b);
        int j = i;
        if (PictureMimeType.isHasImage(localMedia.getMimeType())) {
          j = i;
          if (hashSet.contains(localMedia.getMimeType()))
            j = i + 1; 
        } 
        b++;
      } 
      bool1 = bool2;
      if (i != this.selectorConfig.getSelectCount())
        bool1 = true; 
    } 
    return bool1;
  }
  
  public boolean checkOldTransformSandboxFile() {
    boolean bool;
    if (SdkVersionUtils.isQ() && this.selectorConfig.sandboxFileEngine != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean checkOnlyMimeTypeValidity(LocalMedia paramLocalMedia, boolean paramBoolean, String paramString1, String paramString2, long paramLong1, long paramLong2) {
    String str;
    if (PictureMimeType.isMimeTypeSame(paramString2, paramString1)) {
      if (this.selectorConfig.selectMaxFileSize > 0L && paramLong1 > this.selectorConfig.selectMaxFileSize) {
        if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), paramLocalMedia, this.selectorConfig, 1))
          return true; 
        str = PictureFileUtils.formatFileSize(this.selectorConfig.selectMaxFileSize);
        showTipsDialog(getString(R.string.ps_select_max_size, new Object[] { str }));
        return true;
      } 
      if (this.selectorConfig.selectMinFileSize > 0L && paramLong1 < this.selectorConfig.selectMinFileSize) {
        if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), (LocalMedia)str, this.selectorConfig, 2))
          return true; 
        str = PictureFileUtils.formatFileSize(this.selectorConfig.selectMinFileSize);
        showTipsDialog(getString(R.string.ps_select_min_size, new Object[] { str }));
        return true;
      } 
      if (PictureMimeType.isHasVideo(paramString1)) {
        if (this.selectorConfig.selectionMode == 2) {
          int i;
          SelectorConfig selectorConfig = this.selectorConfig;
          if (selectorConfig.maxVideoSelectNum > 0) {
            i = this.selectorConfig.maxVideoSelectNum;
          } else {
            i = this.selectorConfig.maxSelectNum;
          } 
          selectorConfig.maxVideoSelectNum = i;
          if (!paramBoolean && this.selectorConfig.getSelectCount() >= this.selectorConfig.maxVideoSelectNum) {
            if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), (LocalMedia)str, this.selectorConfig, 6))
              return true; 
            showTipsDialog(getTipsMsg(getAppContext(), paramString1, this.selectorConfig.maxVideoSelectNum));
            return true;
          } 
        } 
        if (!paramBoolean && this.selectorConfig.selectMinDurationSecond > 0 && DateUtils.millisecondToSecond(paramLong2) < this.selectorConfig.selectMinDurationSecond) {
          if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), (LocalMedia)str, this.selectorConfig, 9))
            return true; 
          showTipsDialog(getString(R.string.ps_select_video_min_second, new Object[] { Integer.valueOf(this.selectorConfig.selectMinDurationSecond / 1000) }));
          return true;
        } 
        if (!paramBoolean && this.selectorConfig.selectMaxDurationSecond > 0 && DateUtils.millisecondToSecond(paramLong2) > this.selectorConfig.selectMaxDurationSecond) {
          if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), (LocalMedia)str, this.selectorConfig, 8))
            return true; 
          showTipsDialog(getString(R.string.ps_select_video_max_second, new Object[] { Integer.valueOf(this.selectorConfig.selectMaxDurationSecond / 1000) }));
          return true;
        } 
      } else if (PictureMimeType.isHasAudio(paramString1)) {
        if (this.selectorConfig.selectionMode == 2 && !paramBoolean && this.selectorConfig.getSelectedResult().size() >= this.selectorConfig.maxSelectNum) {
          if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), (LocalMedia)str, this.selectorConfig, 4))
            return true; 
          showTipsDialog(getTipsMsg(getAppContext(), paramString1, this.selectorConfig.maxSelectNum));
          return true;
        } 
        if (!paramBoolean && this.selectorConfig.selectMinDurationSecond > 0 && DateUtils.millisecondToSecond(paramLong2) < this.selectorConfig.selectMinDurationSecond) {
          if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), (LocalMedia)str, this.selectorConfig, 11))
            return true; 
          showTipsDialog(getString(R.string.ps_select_audio_min_second, new Object[] { Integer.valueOf(this.selectorConfig.selectMinDurationSecond / 1000) }));
          return true;
        } 
        if (!paramBoolean && this.selectorConfig.selectMaxDurationSecond > 0 && DateUtils.millisecondToSecond(paramLong2) > this.selectorConfig.selectMaxDurationSecond) {
          if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), (LocalMedia)str, this.selectorConfig, 10))
            return true; 
          showTipsDialog(getString(R.string.ps_select_audio_max_second, new Object[] { Integer.valueOf(this.selectorConfig.selectMaxDurationSecond / 1000) }));
          return true;
        } 
      } else if (this.selectorConfig.selectionMode == 2 && !paramBoolean && this.selectorConfig.getSelectedResult().size() >= this.selectorConfig.maxSelectNum) {
        if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), (LocalMedia)str, this.selectorConfig, 4))
          return true; 
        showTipsDialog(getTipsMsg(getAppContext(), paramString1, this.selectorConfig.maxSelectNum));
        return true;
      } 
      return false;
    } 
    if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), (LocalMedia)str, this.selectorConfig, 3))
      return true; 
    showTipsDialog(getString(R.string.ps_rule));
    return true;
  }
  
  public boolean checkTransformSandboxFile() {
    boolean bool;
    if (SdkVersionUtils.isQ() && this.selectorConfig.uriToFileTransformEngine != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean checkVideoThumbnail() {
    boolean bool;
    if (this.selectorConfig.onVideoThumbnailEventListener != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean checkWithMimeTypeValidity(LocalMedia paramLocalMedia, boolean paramBoolean, String paramString, int paramInt, long paramLong1, long paramLong2) {
    String str;
    if (this.selectorConfig.selectMaxFileSize > 0L && paramLong1 > this.selectorConfig.selectMaxFileSize) {
      if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), paramLocalMedia, this.selectorConfig, 1))
        return true; 
      str = PictureFileUtils.formatFileSize(this.selectorConfig.selectMaxFileSize);
      showTipsDialog(getString(R.string.ps_select_max_size, new Object[] { str }));
      return true;
    } 
    if (this.selectorConfig.selectMinFileSize > 0L && paramLong1 < this.selectorConfig.selectMinFileSize) {
      if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), (LocalMedia)str, this.selectorConfig, 2))
        return true; 
      str = PictureFileUtils.formatFileSize(this.selectorConfig.selectMinFileSize);
      showTipsDialog(getString(R.string.ps_select_min_size, new Object[] { str }));
      return true;
    } 
    if (PictureMimeType.isHasVideo(paramString)) {
      if (this.selectorConfig.selectionMode == 2) {
        if (this.selectorConfig.maxVideoSelectNum <= 0) {
          if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), (LocalMedia)str, this.selectorConfig, 3))
            return true; 
          showTipsDialog(getString(R.string.ps_rule));
          return true;
        } 
        if (!paramBoolean && this.selectorConfig.getSelectedResult().size() >= this.selectorConfig.maxSelectNum) {
          if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), (LocalMedia)str, this.selectorConfig, 4))
            return true; 
          showTipsDialog(getString(R.string.ps_message_max_num, new Object[] { Integer.valueOf(this.selectorConfig.maxSelectNum) }));
          return true;
        } 
        if (!paramBoolean && paramInt >= this.selectorConfig.maxVideoSelectNum) {
          if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), (LocalMedia)str, this.selectorConfig, 6))
            return true; 
          showTipsDialog(getTipsMsg(getAppContext(), paramString, this.selectorConfig.maxVideoSelectNum));
          return true;
        } 
      } 
      if (!paramBoolean && this.selectorConfig.selectMinDurationSecond > 0 && DateUtils.millisecondToSecond(paramLong2) < this.selectorConfig.selectMinDurationSecond) {
        if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), (LocalMedia)str, this.selectorConfig, 9))
          return true; 
        showTipsDialog(getString(R.string.ps_select_video_min_second, new Object[] { Integer.valueOf(this.selectorConfig.selectMinDurationSecond / 1000) }));
        return true;
      } 
      if (!paramBoolean && this.selectorConfig.selectMaxDurationSecond > 0 && DateUtils.millisecondToSecond(paramLong2) > this.selectorConfig.selectMaxDurationSecond) {
        if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), (LocalMedia)str, this.selectorConfig, 8))
          return true; 
        showTipsDialog(getString(R.string.ps_select_video_max_second, new Object[] { Integer.valueOf(this.selectorConfig.selectMaxDurationSecond / 1000) }));
        return true;
      } 
    } else if (this.selectorConfig.selectionMode == 2 && !paramBoolean && this.selectorConfig.getSelectedResult().size() >= this.selectorConfig.maxSelectNum) {
      if (this.selectorConfig.onSelectLimitTipsListener != null && this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), (LocalMedia)str, this.selectorConfig, 4))
        return true; 
      showTipsDialog(getString(R.string.ps_message_max_num, new Object[] { Integer.valueOf(this.selectorConfig.maxSelectNum) }));
      return true;
    } 
    return false;
  }
  
  public int confirmSelect(LocalMedia paramLocalMedia, boolean paramBoolean) {
    OnSelectFilterListener onSelectFilterListener = this.selectorConfig.onSelectFilterListener;
    boolean bool1 = false;
    boolean bool2 = false;
    if (onSelectFilterListener != null && this.selectorConfig.onSelectFilterListener.onSelectFilter(paramLocalMedia)) {
      paramBoolean = bool2;
      if (this.selectorConfig.onSelectLimitTipsListener != null)
        paramBoolean = this.selectorConfig.onSelectLimitTipsListener.onSelectLimitTips(getAppContext(), paramLocalMedia, this.selectorConfig, 13); 
      if (!paramBoolean)
        ToastUtils.showToast(getAppContext(), getString(R.string.ps_select_no_support)); 
      return -1;
    } 
    if (isCheckSelectValidity(paramLocalMedia, paramBoolean) != 200)
      return -1; 
    ArrayList<LocalMedia> arrayList = this.selectorConfig.getSelectedResult();
    if (paramBoolean) {
      arrayList.remove(paramLocalMedia);
      bool1 = true;
    } else {
      if (this.selectorConfig.selectionMode == 1 && arrayList.size() > 0) {
        sendFixedSelectedChangeEvent(arrayList.get(0));
        arrayList.clear();
      } 
      arrayList.add(paramLocalMedia);
      paramLocalMedia.setNum(arrayList.size());
      playClickEffect();
    } 
    sendSelectedChangeEvent(bool1 ^ true, paramLocalMedia);
    return bool1;
  }
  
  public void dismissLoading() {
    try {
      if (ActivityCompatHelper.isDestroy((Activity)getActivity()))
        return; 
      if (this.mLoadingDialog.isShowing())
        this.mLoadingDialog.dismiss(); 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public void dispatchCameraMediaResult(LocalMedia paramLocalMedia) {}
  
  protected void dispatchTransformResult() {
    if (checkCompleteSelectLimit())
      return; 
    if (!isAdded())
      return; 
    ArrayList<LocalMedia> arrayList = new ArrayList(this.selectorConfig.getSelectedResult());
    if (checkCropValidity()) {
      onCrop(arrayList);
    } else if (checkOldCropValidity()) {
      onOldCrop(arrayList);
    } else if (checkCompressValidity()) {
      onCompress(arrayList);
    } else if (checkOldCompressValidity()) {
      onOldCompress(arrayList);
    } else {
      onResultEvent(arrayList);
    } 
  }
  
  protected Context getAppContext() {
    Context context = getContext();
    if (context != null)
      return context; 
    context = PictureAppMaster.getInstance().getAppContext();
    return (context != null) ? context : this.context;
  }
  
  public long getEnterAnimationDuration() {
    long l2 = this.enterAnimDuration;
    long l1 = l2;
    if (l2 > 50L)
      l1 = l2 - 50L; 
    if (l1 < 0L)
      l1 = 0L; 
    return l1;
  }
  
  public String getFragmentTag() {
    return TAG;
  }
  
  protected String getOutputPath(Intent paramIntent) {
    // Byte code:
    //   0: aload_1
    //   1: ifnonnull -> 6
    //   4: aconst_null
    //   5: areturn
    //   6: aload_1
    //   7: ldc_w 'output'
    //   10: invokevirtual getParcelableExtra : (Ljava/lang/String;)Landroid/os/Parcelable;
    //   13: checkcast android/net/Uri
    //   16: astore #4
    //   18: aload_0
    //   19: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   22: getfield cameraPath : Ljava/lang/String;
    //   25: astore_3
    //   26: aload_3
    //   27: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   30: ifne -> 62
    //   33: aload_3
    //   34: invokestatic isContent : (Ljava/lang/String;)Z
    //   37: ifne -> 62
    //   40: new java/io/File
    //   43: dup
    //   44: aload_3
    //   45: invokespecial <init> : (Ljava/lang/String;)V
    //   48: invokevirtual exists : ()Z
    //   51: ifeq -> 57
    //   54: goto -> 62
    //   57: iconst_0
    //   58: istore_2
    //   59: goto -> 64
    //   62: iconst_1
    //   63: istore_2
    //   64: aload_0
    //   65: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   68: getfield chooseMode : I
    //   71: invokestatic ofAudio : ()I
    //   74: if_icmpeq -> 84
    //   77: aload #4
    //   79: astore_3
    //   80: iload_2
    //   81: ifne -> 97
    //   84: aload #4
    //   86: astore_3
    //   87: aload #4
    //   89: ifnonnull -> 97
    //   92: aload_1
    //   93: invokevirtual getData : ()Landroid/net/Uri;
    //   96: astore_3
    //   97: aload_3
    //   98: ifnonnull -> 103
    //   101: aconst_null
    //   102: areturn
    //   103: aload_3
    //   104: invokevirtual toString : ()Ljava/lang/String;
    //   107: invokestatic isContent : (Ljava/lang/String;)Z
    //   110: ifeq -> 121
    //   113: aload_3
    //   114: invokevirtual toString : ()Ljava/lang/String;
    //   117: astore_1
    //   118: goto -> 126
    //   121: aload_3
    //   122: invokevirtual getPath : ()Ljava/lang/String;
    //   125: astore_1
    //   126: aload_1
    //   127: areturn
  }
  
  public int getResourceId() {
    return 0;
  }
  
  protected SelectorResult getResult(int paramInt, ArrayList<LocalMedia> paramArrayList) {
    if (paramArrayList != null) {
      Intent intent = PictureSelector.putIntentResult(paramArrayList);
    } else {
      paramArrayList = null;
    } 
    return new SelectorResult(paramInt, (Intent)paramArrayList);
  }
  
  public void handlePermissionDenied(String[] paramArrayOfString) {
    PermissionConfig.CURRENT_REQUEST_PERMISSION = paramArrayOfString;
    if (this.selectorConfig.onPermissionDeniedListener != null) {
      onPermissionExplainEvent(false, paramArrayOfString);
      this.selectorConfig.onPermissionDeniedListener.onDenied(this, paramArrayOfString, 1102, new OnCallbackListener<Boolean>() {
            final PictureCommonFragment this$0;
            
            public void onCall(Boolean param1Boolean) {
              if (param1Boolean.booleanValue())
                PictureCommonFragment.this.handlePermissionSettingResult(PermissionConfig.CURRENT_REQUEST_PERMISSION); 
            }
          });
    } else {
      PermissionUtil.goIntentSetting(this, 1102);
    } 
  }
  
  public void handlePermissionSettingResult(String[] paramArrayOfString) {}
  
  public void initAppLanguage() {
    if (this.selectorConfig == null)
      this.selectorConfig = SelectorProviders.getInstance().getSelectorConfig(); 
    SelectorConfig selectorConfig = this.selectorConfig;
    if (selectorConfig != null && selectorConfig.language != -2)
      PictureLanguageUtils.setAppLanguage((Context)getActivity(), this.selectorConfig.language, this.selectorConfig.defaultLanguage); 
  }
  
  protected int isCheckSelectValidity(LocalMedia paramLocalMedia, boolean paramBoolean) {
    String str = paramLocalMedia.getMimeType();
    long l2 = paramLocalMedia.getDuration();
    long l1 = paramLocalMedia.getSize();
    ArrayList<LocalMedia> arrayList = this.selectorConfig.getSelectedResult();
    if (this.selectorConfig.isWithVideoImage) {
      byte b = 0;
      int i;
      for (i = 0; b < arrayList.size(); i = j) {
        int j = i;
        if (PictureMimeType.isHasVideo(((LocalMedia)arrayList.get(b)).getMimeType()))
          j = i + 1; 
        b++;
      } 
      if (checkWithMimeTypeValidity(paramLocalMedia, paramBoolean, str, i, l1, l2))
        return -1; 
    } else if (checkOnlyMimeTypeValidity(paramLocalMedia, paramBoolean, str, this.selectorConfig.getResultFirstMimeType(), l1, l2)) {
      return -1;
    } 
    return 200;
  }
  
  protected boolean isNormalDefaultEnter() {
    return (getActivity() instanceof PictureSelectorSupporterActivity || getActivity() instanceof PictureSelectorTransparentActivity);
  }
  
  public void onActivityResult(int paramInt1, int paramInt2, Intent paramIntent) {
    ArrayList<LocalMedia> arrayList;
    super.onActivityResult(paramInt1, paramInt2, paramIntent);
    String str = "";
    if (paramInt2 == -1) {
      if (paramInt1 == 909) {
        dispatchHandleCamera(paramIntent);
      } else if (paramInt1 == 696) {
        onEditMedia(paramIntent);
      } else if (paramInt1 == 69) {
        ArrayList<LocalMedia> arrayList1 = this.selectorConfig.getSelectedResult();
        try {
          paramInt2 = arrayList1.size();
          paramInt1 = 0;
          if (paramInt2 == 1) {
            LocalMedia localMedia = arrayList1.get(0);
            Uri uri = Crop.getOutput(paramIntent);
            if (uri != null)
              str = uri.getPath(); 
            localMedia.setCutPath(str);
            localMedia.setCut(TextUtils.isEmpty(localMedia.getCutPath()) ^ true);
            localMedia.setCropImageWidth(Crop.getOutputImageWidth(paramIntent));
            localMedia.setCropImageHeight(Crop.getOutputImageHeight(paramIntent));
            localMedia.setCropOffsetX(Crop.getOutputImageOffsetX(paramIntent));
            localMedia.setCropOffsetY(Crop.getOutputImageOffsetY(paramIntent));
            localMedia.setCropResultAspectRatio(Crop.getOutputCropAspectRatio(paramIntent));
            localMedia.setCustomData(Crop.getOutputCustomExtraData(paramIntent));
            localMedia.setSandboxPath(localMedia.getCutPath());
          } else {
            String str1 = paramIntent.getStringExtra("output");
            str = str1;
            if (TextUtils.isEmpty(str1))
              str = paramIntent.getStringExtra("com.yalantis.ucrop.OutputUri"); 
            JSONArray jSONArray = new JSONArray();
            this(str);
            if (jSONArray.length() == arrayList1.size())
              while (paramInt1 < arrayList1.size()) {
                LocalMedia localMedia = arrayList1.get(paramInt1);
                JSONObject jSONObject = jSONArray.optJSONObject(paramInt1);
                localMedia.setCutPath(jSONObject.optString("outPutPath"));
                localMedia.setCut(TextUtils.isEmpty(localMedia.getCutPath()) ^ true);
                localMedia.setCropImageWidth(jSONObject.optInt("imageWidth"));
                localMedia.setCropImageHeight(jSONObject.optInt("imageHeight"));
                localMedia.setCropOffsetX(jSONObject.optInt("offsetX"));
                localMedia.setCropOffsetY(jSONObject.optInt("offsetY"));
                localMedia.setCropResultAspectRatio((float)jSONObject.optDouble("aspectRatio"));
                localMedia.setCustomData(jSONObject.optString("customExtraData"));
                localMedia.setSandboxPath(localMedia.getCutPath());
                paramInt1++;
              }  
          } 
        } catch (Exception exception) {
          exception.printStackTrace();
          ToastUtils.showToast(getAppContext(), exception.getMessage());
        } 
        arrayList = new ArrayList<>(arrayList1);
        if (checkCompressValidity()) {
          onCompress(arrayList);
        } else if (checkOldCompressValidity()) {
          onOldCompress(arrayList);
        } else {
          onResultEvent(arrayList);
        } 
      } 
    } else if (paramInt2 == 96) {
      Throwable throwable;
      if (arrayList != null) {
        throwable = Crop.getError((Intent)arrayList);
      } else {
        throwable = new Throwable("image crop error");
      } 
      if (throwable != null)
        ToastUtils.showToast(getAppContext(), throwable.getMessage()); 
    } else if (paramInt2 == 0) {
      if (paramInt1 == 909) {
        if (!TextUtils.isEmpty(this.selectorConfig.cameraPath)) {
          MediaUtils.deleteUri(getAppContext(), this.selectorConfig.cameraPath);
          this.selectorConfig.cameraPath = "";
        } 
      } else if (paramInt1 == 1102) {
        handlePermissionSettingResult(PermissionConfig.CURRENT_REQUEST_PERMISSION);
      } 
    } 
    ForegroundService.stopService(getAppContext());
  }
  
  public void onApplyPermissionsEvent(final int event, String[] paramArrayOfString) {
    this.selectorConfig.onPermissionsEventListener.requestPermission(this, paramArrayOfString, new OnRequestPermissionListener() {
          final PictureCommonFragment this$0;
          
          final int val$event;
          
          public void onCall(String[] param1ArrayOfString, boolean param1Boolean) {
            if (param1Boolean) {
              if (event == PermissionEvent.EVENT_VIDEO_CAMERA) {
                PictureCommonFragment.this.startCameraVideoCapture();
              } else {
                PictureCommonFragment.this.startCameraImageCapture();
              } 
            } else {
              PictureCommonFragment.this.handlePermissionDenied(param1ArrayOfString);
            } 
          }
        });
  }
  
  public void onAttach(Context paramContext) {
    initAppLanguage();
    onRecreateEngine();
    super.onAttach(paramContext);
    this.context = paramContext;
    if (getParentFragment() instanceof IBridgePictureBehavior) {
      this.iBridgePictureBehavior = (IBridgePictureBehavior)getParentFragment();
    } else if (paramContext instanceof IBridgePictureBehavior) {
      this.iBridgePictureBehavior = (IBridgePictureBehavior)paramContext;
    } 
  }
  
  protected void onBackCurrentFragment() {
    if (!ActivityCompatHelper.isDestroy((Activity)getActivity())) {
      if (!isStateSaved()) {
        if (this.selectorConfig.viewLifecycle != null)
          this.selectorConfig.viewLifecycle.onDestroy(this); 
        getActivity().getSupportFragmentManager().popBackStack();
      } 
      List<Fragment> list = getActivity().getSupportFragmentManager().getFragments();
      for (byte b = 0; b < list.size(); b++) {
        Fragment fragment = list.get(b);
        if (fragment instanceof PictureCommonFragment)
          ((PictureCommonFragment)fragment).onFragmentResume(); 
      } 
    } 
  }
  
  public void onCheckOriginalChange() {}
  
  public void onCompress(final ArrayList<LocalMedia> result) {
    showLoading();
    final ConcurrentHashMap<Object, Object> queue = new ConcurrentHashMap<>();
    ArrayList<Uri> arrayList = new ArrayList();
    for (byte b = 0; b < result.size(); b++) {
      LocalMedia localMedia = result.get(b);
      String str = localMedia.getAvailablePath();
      if (!PictureMimeType.isHasHttp(str) && (!this.selectorConfig.isCheckOriginalImage || !this.selectorConfig.isOriginalSkipCompress) && PictureMimeType.isHasImage(localMedia.getMimeType())) {
        Uri uri;
        if (PictureMimeType.isContent(str)) {
          uri = Uri.parse(str);
        } else {
          uri = Uri.fromFile(new File(str));
        } 
        arrayList.add(uri);
        concurrentHashMap.put(str, localMedia);
      } 
    } 
    if (concurrentHashMap.size() == 0) {
      onResultEvent(result);
    } else {
      this.selectorConfig.compressFileEngine.onStartCompress(getAppContext(), arrayList, new OnKeyValueResultCallbackListener() {
            final PictureCommonFragment this$0;
            
            final ConcurrentHashMap val$queue;
            
            final ArrayList val$result;
            
            public void onCallback(String param1String1, String param1String2) {
              if (TextUtils.isEmpty(param1String1)) {
                PictureCommonFragment.this.onResultEvent(result);
              } else {
                LocalMedia localMedia = (LocalMedia)queue.get(param1String1);
                if (localMedia != null) {
                  if (SdkVersionUtils.isQ()) {
                    if (!TextUtils.isEmpty(param1String2) && (param1String2.contains("Android/data/") || param1String2.contains("data/user/"))) {
                      localMedia.setCompressPath(param1String2);
                      localMedia.setCompressed(TextUtils.isEmpty(param1String2) ^ true);
                      localMedia.setSandboxPath(localMedia.getCompressPath());
                    } 
                  } else {
                    localMedia.setCompressPath(param1String2);
                    localMedia.setCompressed(TextUtils.isEmpty(param1String2) ^ true);
                  } 
                  queue.remove(param1String1);
                } 
                if (queue.size() == 0)
                  PictureCommonFragment.this.onResultEvent(result); 
              } 
            }
          });
    } 
  }
  
  public void onConfigurationChanged(Configuration paramConfiguration) {
    super.onConfigurationChanged(paramConfiguration);
    initAppLanguage();
  }
  
  public Animation onCreateAnimation(int paramInt1, boolean paramBoolean, int paramInt2) {
    Animation animation;
    PictureWindowAnimationStyle pictureWindowAnimationStyle = this.selectorConfig.selectorStyle.getWindowAnimationStyle();
    if (paramBoolean) {
      if (pictureWindowAnimationStyle.activityEnterAnimation != 0) {
        animation = AnimationUtils.loadAnimation(getAppContext(), pictureWindowAnimationStyle.activityEnterAnimation);
      } else {
        animation = AnimationUtils.loadAnimation(getAppContext(), R.anim.ps_anim_alpha_enter);
      } 
      setEnterAnimationDuration(animation.getDuration());
      onEnterFragment();
    } else {
      if (((PictureWindowAnimationStyle)animation).activityExitAnimation != 0) {
        animation = AnimationUtils.loadAnimation(getAppContext(), ((PictureWindowAnimationStyle)animation).activityExitAnimation);
      } else {
        animation = AnimationUtils.loadAnimation(getAppContext(), R.anim.ps_anim_alpha_exit);
      } 
      onExitFragment();
    } 
    return animation;
  }
  
  public void onCreateLoader() {}
  
  public View onCreateView(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, Bundle paramBundle) {
    return (getResourceId() != 0) ? paramLayoutInflater.inflate(getResourceId(), paramViewGroup, false) : super.onCreateView(paramLayoutInflater, paramViewGroup, paramBundle);
  }
  
  public void onCrop(ArrayList<LocalMedia> paramArrayList) {
    Uri uri1;
    ArrayList<String> arrayList = new ArrayList();
    byte b = 0;
    Uri uri2 = null;
    String str = null;
    while (b < paramArrayList.size()) {
      Uri uri3;
      LocalMedia localMedia = paramArrayList.get(b);
      arrayList.add(localMedia.getAvailablePath());
      Uri uri4 = uri2;
      String str1 = str;
      if (uri2 == null) {
        uri4 = uri2;
        str1 = str;
        if (PictureMimeType.isHasImage(localMedia.getMimeType())) {
          Uri uri;
          str1 = localMedia.getAvailablePath();
          if (PictureMimeType.isContent(str1) || PictureMimeType.isHasHttp(str1)) {
            uri = Uri.parse(str1);
          } else {
            uri = Uri.fromFile(new File((String)uri));
          } 
          uri4 = uri;
          String str2 = DateUtils.getCreateFileName("CROP_") + ".jpg";
          uri3 = Uri.fromFile(new File((new File(FileDirMap.getFileDirPath(getAppContext(), 1))).getAbsolutePath(), str2));
        } 
      } 
      b++;
      uri2 = uri4;
      uri1 = uri3;
    } 
    this.selectorConfig.cropFileEngine.onStartCrop(this, uri2, uri1, arrayList, 69);
  }
  
  public void onDestroy() {
    releaseSoundPool();
    super.onDestroy();
  }
  
  public void onEditMedia(Intent paramIntent) {}
  
  public void onEnterFragment() {}
  
  public void onExitFragment() {}
  
  protected void onExitPictureSelector() {
    if (!ActivityCompatHelper.isDestroy((Activity)getActivity()))
      if (isNormalDefaultEnter()) {
        if (this.selectorConfig.viewLifecycle != null)
          this.selectorConfig.viewLifecycle.onDestroy(this); 
        getActivity().finish();
      } else {
        List list = getActivity().getSupportFragmentManager().getFragments();
        for (byte b = 0; b < list.size(); b++) {
          if ((Fragment)list.get(b) instanceof PictureCommonFragment)
            onBackCurrentFragment(); 
        } 
      }  
    SelectorProviders.getInstance().destroy();
  }
  
  public void onFixedSelectedChange(LocalMedia paramLocalMedia) {}
  
  public void onFragmentResume() {}
  
  public void onInterceptCameraEvent(int paramInt) {
    ForegroundService.startForegroundService(getAppContext(), this.selectorConfig.isCameraForegroundService);
    this.selectorConfig.onCameraInterceptListener.openCamera(this, paramInt, 909);
  }
  
  public void onKeyBackFragmentFinish() {
    if (!ActivityCompatHelper.isDestroy((Activity)getActivity())) {
      if (this.selectorConfig.isActivityResultBack) {
        getActivity().setResult(0);
        onSelectFinish(0, (ArrayList<LocalMedia>)null);
      } else if (this.selectorConfig.onResultCallListener != null) {
        this.selectorConfig.onResultCallListener.onCancel();
      } 
      onExitPictureSelector();
    } 
  }
  
  public void onOldCompress(ArrayList<LocalMedia> paramArrayList) {
    showLoading();
    if (this.selectorConfig.isCheckOriginalImage && this.selectorConfig.isOriginalSkipCompress) {
      onResultEvent(paramArrayList);
    } else {
      this.selectorConfig.compressEngine.onStartCompress(getAppContext(), paramArrayList, new OnCallbackListener<ArrayList<LocalMedia>>() {
            final PictureCommonFragment this$0;
            
            public void onCall(ArrayList<LocalMedia> param1ArrayList) {
              PictureCommonFragment.this.onResultEvent(param1ArrayList);
            }
          });
    } 
  }
  
  public void onOldCrop(ArrayList<LocalMedia> paramArrayList) {
    // Byte code:
    //   0: iconst_0
    //   1: istore_2
    //   2: iload_2
    //   3: aload_1
    //   4: invokevirtual size : ()I
    //   7: if_icmpge -> 45
    //   10: aload_1
    //   11: iload_2
    //   12: invokevirtual get : (I)Ljava/lang/Object;
    //   15: checkcast com/luck/picture/lib/entity/LocalMedia
    //   18: astore_3
    //   19: aload_1
    //   20: iload_2
    //   21: invokevirtual get : (I)Ljava/lang/Object;
    //   24: checkcast com/luck/picture/lib/entity/LocalMedia
    //   27: invokevirtual getMimeType : ()Ljava/lang/String;
    //   30: invokestatic isHasImage : (Ljava/lang/String;)Z
    //   33: ifeq -> 39
    //   36: goto -> 47
    //   39: iinc #2, 1
    //   42: goto -> 2
    //   45: aconst_null
    //   46: astore_3
    //   47: aload_0
    //   48: getfield selectorConfig : Lcom/luck/picture/lib/config/SelectorConfig;
    //   51: getfield cropEngine : Lcom/luck/picture/lib/engine/CropEngine;
    //   54: aload_0
    //   55: aload_3
    //   56: aload_1
    //   57: bipush #69
    //   59: invokeinterface onStartCrop : (Landroidx/fragment/app/Fragment;Lcom/luck/picture/lib/entity/LocalMedia;Ljava/util/ArrayList;I)V
    //   64: return
  }
  
  public void onPermissionExplainEvent(boolean paramBoolean, String[] paramArrayOfString) {
    if (this.selectorConfig.onPermissionDescriptionListener != null)
      if (PermissionChecker.isCheckSelfPermission(getAppContext(), paramArrayOfString)) {
        this.selectorConfig.onPermissionDescriptionListener.onDismiss(this);
      } else if (paramBoolean) {
        if (PermissionUtil.getPermissionStatus((Activity)requireActivity(), paramArrayOfString[0]) != 3)
          this.selectorConfig.onPermissionDescriptionListener.onPermissionDescription(this, paramArrayOfString); 
      } else {
        this.selectorConfig.onPermissionDescriptionListener.onDismiss(this);
      }  
  }
  
  public void onRecreateEngine() {
    createImageLoaderEngine();
    createVideoPlayerEngine();
    createCompressEngine();
    createSandboxFileEngine();
    createLoaderDataEngine();
    createResultCallbackListener();
    createLayoutResourceListener();
  }
  
  public void onRequestPermissionsResult(int paramInt, String[] paramArrayOfString, int[] paramArrayOfint) {
    super.onRequestPermissionsResult(paramInt, paramArrayOfString, paramArrayOfint);
    if (this.mPermissionResultCallback != null) {
      PermissionChecker.getInstance().onRequestPermissionsResult(getContext(), paramArrayOfString, paramArrayOfint, this.mPermissionResultCallback);
      this.mPermissionResultCallback = null;
    } 
  }
  
  public void onResultEvent(ArrayList<LocalMedia> paramArrayList) {
    if (checkTransformSandboxFile()) {
      uriToFileTransform29(paramArrayList);
    } else if (checkOldTransformSandboxFile()) {
      copyExternalPathToAppInDirFor29(paramArrayList);
    } else {
      mergeOriginalImage(paramArrayList);
      dispatchUriToFileTransformResult(paramArrayList);
    } 
  }
  
  protected void onSelectFinish(int paramInt, ArrayList<LocalMedia> paramArrayList) {
    if (this.iBridgePictureBehavior != null) {
      SelectorResult selectorResult = getResult(paramInt, paramArrayList);
      this.iBridgePictureBehavior.onSelectFinish(selectorResult);
    } 
  }
  
  public void onSelectedChange(boolean paramBoolean, LocalMedia paramLocalMedia) {}
  
  public void onSelectedOnlyCamera() {
    PhotoItemSelectedDialog photoItemSelectedDialog = PhotoItemSelectedDialog.newInstance();
    photoItemSelectedDialog.setOnItemClickListener(new OnItemClickListener() {
          final PictureCommonFragment this$0;
          
          public void onItemClick(View param1View, int param1Int) {
            if (param1Int != 0) {
              if (param1Int == 1)
                if (PictureCommonFragment.this.selectorConfig.onCameraInterceptListener != null) {
                  PictureCommonFragment.this.onInterceptCameraEvent(2);
                } else {
                  PictureCommonFragment.this.openVideoCamera();
                }  
            } else if (PictureCommonFragment.this.selectorConfig.onCameraInterceptListener != null) {
              PictureCommonFragment.this.onInterceptCameraEvent(1);
            } else {
              PictureCommonFragment.this.openImageCamera();
            } 
          }
        });
    photoItemSelectedDialog.setOnDismissListener(new PhotoItemSelectedDialog.OnDismissListener() {
          final PictureCommonFragment this$0;
          
          public void onDismiss(boolean param1Boolean, DialogInterface param1DialogInterface) {
            if (PictureCommonFragment.this.selectorConfig.isOnlyCamera && param1Boolean)
              PictureCommonFragment.this.onKeyBackFragmentFinish(); 
          }
        });
    photoItemSelectedDialog.show(getChildFragmentManager(), "PhotoItemSelectedDialog");
  }
  
  public void onViewCreated(View paramView, Bundle paramBundle) {
    super.onViewCreated(paramView, paramBundle);
    this.selectorConfig = SelectorProviders.getInstance().getSelectorConfig();
    FileDirMap.init(paramView.getContext());
    if (this.selectorConfig.viewLifecycle != null)
      this.selectorConfig.viewLifecycle.onViewCreated(this, paramView, paramBundle); 
    if (this.selectorConfig.onCustomLoadingListener != null) {
      this.mLoadingDialog = this.selectorConfig.onCustomLoadingListener.create(getAppContext());
    } else {
      this.mLoadingDialog = (Dialog)new PictureLoadingDialog(getAppContext());
    } 
    setRequestedOrientation();
    setTranslucentStatusBar();
    setRootViewKeyListener(requireView());
    if (this.selectorConfig.isOpenClickSound && !this.selectorConfig.isOnlyCamera) {
      SoundPool soundPool = new SoundPool(1, 3, 0);
      this.soundPool = soundPool;
      this.soundID = soundPool.load(getAppContext(), R.raw.ps_click_music, 1);
    } 
  }
  
  public void openImageCamera() {
    onPermissionExplainEvent(true, PermissionConfig.CAMERA);
    if (this.selectorConfig.onPermissionsEventListener != null) {
      onApplyPermissionsEvent(PermissionEvent.EVENT_IMAGE_CAMERA, PermissionConfig.CAMERA);
    } else {
      PermissionChecker.getInstance().requestPermissions(this, PermissionConfig.CAMERA, new PermissionResultCallback() {
            final PictureCommonFragment this$0;
            
            public void onDenied() {
              PictureCommonFragment.this.handlePermissionDenied(PermissionConfig.CAMERA);
            }
            
            public void onGranted() {
              PictureCommonFragment.this.startCameraImageCapture();
            }
          });
    } 
  }
  
  public void openSelectedCamera() {
    int i = this.selectorConfig.chooseMode;
    if (i != 0) {
      if (i != 1) {
        if (i != 2) {
          if (i == 3)
            openSoundRecording(); 
        } else {
          openVideoCamera();
        } 
      } else {
        openImageCamera();
      } 
    } else if (this.selectorConfig.ofAllCameraType == SelectMimeType.ofImage()) {
      openImageCamera();
    } else if (this.selectorConfig.ofAllCameraType == SelectMimeType.ofVideo()) {
      openVideoCamera();
    } else {
      onSelectedOnlyCamera();
    } 
  }
  
  public void openSoundRecording() {
    if (this.selectorConfig.onRecordAudioListener != null) {
      ForegroundService.startForegroundService(getAppContext(), this.selectorConfig.isCameraForegroundService);
      this.selectorConfig.onRecordAudioListener.onRecordAudio(this, 909);
      return;
    } 
    throw new NullPointerException("OnRecordAudioInterceptListener interface needs to be implemented for recording");
  }
  
  public void openVideoCamera() {
    onPermissionExplainEvent(true, PermissionConfig.CAMERA);
    if (this.selectorConfig.onPermissionsEventListener != null) {
      onApplyPermissionsEvent(PermissionEvent.EVENT_VIDEO_CAMERA, PermissionConfig.CAMERA);
    } else {
      PermissionChecker.getInstance().requestPermissions(this, PermissionConfig.CAMERA, new PermissionResultCallback() {
            final PictureCommonFragment this$0;
            
            public void onDenied() {
              PictureCommonFragment.this.handlePermissionDenied(PermissionConfig.CAMERA);
            }
            
            public void onGranted() {
              PictureCommonFragment.this.startCameraVideoCapture();
            }
          });
    } 
  }
  
  public void reStartSavedInstance(Bundle paramBundle) {}
  
  public void sendChangeSubSelectPositionEvent(boolean paramBoolean) {}
  
  public void sendFixedSelectedChangeEvent(LocalMedia paramLocalMedia) {
    if (!ActivityCompatHelper.isDestroy((Activity)getActivity())) {
      List<Fragment> list = getActivity().getSupportFragmentManager().getFragments();
      for (byte b = 0; b < list.size(); b++) {
        Fragment fragment = list.get(b);
        if (fragment instanceof PictureCommonFragment)
          ((PictureCommonFragment)fragment).onFixedSelectedChange(paramLocalMedia); 
      } 
    } 
  }
  
  public void sendSelectedChangeEvent(boolean paramBoolean, LocalMedia paramLocalMedia) {
    if (!ActivityCompatHelper.isDestroy((Activity)getActivity())) {
      List<Fragment> list = getActivity().getSupportFragmentManager().getFragments();
      for (byte b = 0; b < list.size(); b++) {
        Fragment fragment = list.get(b);
        if (fragment instanceof PictureCommonFragment)
          ((PictureCommonFragment)fragment).onSelectedChange(paramBoolean, paramLocalMedia); 
      } 
    } 
  }
  
  public void sendSelectedOriginalChangeEvent() {
    if (!ActivityCompatHelper.isDestroy((Activity)getActivity())) {
      List<Fragment> list = getActivity().getSupportFragmentManager().getFragments();
      for (byte b = 0; b < list.size(); b++) {
        Fragment fragment = list.get(b);
        if (fragment instanceof PictureCommonFragment)
          ((PictureCommonFragment)fragment).onCheckOriginalChange(); 
      } 
    } 
  }
  
  public void setEnterAnimationDuration(long paramLong) {
    this.enterAnimDuration = paramLong;
  }
  
  public void setPermissionsResultAction(PermissionResultCallback paramPermissionResultCallback) {
    this.mPermissionResultCallback = paramPermissionResultCallback;
  }
  
  protected void setRequestedOrientation() {
    if (ActivityCompatHelper.isDestroy((Activity)getActivity()))
      return; 
    getActivity().setRequestedOrientation(this.selectorConfig.requestedOrientation);
  }
  
  public void setRootViewKeyListener(View paramView) {
    if (this.selectorConfig.isNewKeyBackMode) {
      requireActivity().getOnBackPressedDispatcher().addCallback(getViewLifecycleOwner(), new OnBackPressedCallback(true) {
            final PictureCommonFragment this$0;
            
            public void handleOnBackPressed() {
              PictureCommonFragment.this.onKeyBackFragmentFinish();
            }
          });
    } else {
      paramView.setFocusableInTouchMode(true);
      paramView.requestFocus();
      paramView.setOnKeyListener(new View.OnKeyListener() {
            final PictureCommonFragment this$0;
            
            public boolean onKey(View param1View, int param1Int, KeyEvent param1KeyEvent) {
              if (param1Int == 4 && param1KeyEvent.getAction() == 1) {
                PictureCommonFragment.this.onKeyBackFragmentFinish();
                return true;
              } 
              return false;
            }
          });
    } 
  }
  
  public void showLoading() {
    try {
      if (ActivityCompatHelper.isDestroy((Activity)getActivity()))
        return; 
      if (!this.mLoadingDialog.isShowing())
        this.mLoadingDialog.show(); 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  protected void startCameraImageCapture() {
    if (!ActivityCompatHelper.isDestroy((Activity)getActivity())) {
      onPermissionExplainEvent(false, (String[])null);
      if (this.selectorConfig.onCameraInterceptListener != null) {
        onInterceptCameraEvent(1);
      } else {
        Intent intent = new Intent("android.media.action.IMAGE_CAPTURE");
        if (intent.resolveActivity(getActivity().getPackageManager()) != null) {
          ForegroundService.startForegroundService(getAppContext(), this.selectorConfig.isCameraForegroundService);
          Uri uri = MediaStoreUtils.createCameraOutImageUri(getAppContext(), this.selectorConfig);
          if (uri != null) {
            if (this.selectorConfig.isCameraAroundState)
              intent.putExtra("android.intent.extras.CAMERA_FACING", 1); 
            intent.putExtra("output", (Parcelable)uri);
            startActivityForResult(intent, 909);
          } 
        } 
      } 
    } 
  }
  
  protected void startCameraVideoCapture() {
    if (!ActivityCompatHelper.isDestroy((Activity)getActivity())) {
      onPermissionExplainEvent(false, (String[])null);
      if (this.selectorConfig.onCameraInterceptListener != null) {
        onInterceptCameraEvent(2);
      } else {
        Intent intent = new Intent("android.media.action.VIDEO_CAPTURE");
        if (intent.resolveActivity(getActivity().getPackageManager()) != null) {
          ForegroundService.startForegroundService(getAppContext(), this.selectorConfig.isCameraForegroundService);
          Uri uri = MediaStoreUtils.createCameraOutVideoUri(getAppContext(), this.selectorConfig);
          if (uri != null) {
            intent.putExtra("output", (Parcelable)uri);
            if (this.selectorConfig.isCameraAroundState)
              intent.putExtra("android.intent.extras.CAMERA_FACING", 1); 
            intent.putExtra("android.intent.extra.quickCapture", this.selectorConfig.isQuickCapture);
            intent.putExtra("android.intent.extra.durationLimit", this.selectorConfig.recordVideoMaxSecond);
            intent.putExtra("android.intent.extra.videoQuality", this.selectorConfig.videoQuality);
            startActivityForResult(intent, 909);
          } 
        } 
      } 
    } 
  }
  
  public static class SelectorResult {
    public int mResultCode;
    
    public Intent mResultData;
    
    public SelectorResult(int param1Int, Intent param1Intent) {
      this.mResultCode = param1Int;
      this.mResultData = param1Intent;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\basic\PictureCommonFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */