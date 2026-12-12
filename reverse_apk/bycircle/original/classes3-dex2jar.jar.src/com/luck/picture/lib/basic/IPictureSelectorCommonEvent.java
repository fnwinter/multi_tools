package com.luck.picture.lib.basic;

import android.content.Intent;
import android.os.Bundle;
import com.luck.picture.lib.entity.LocalMedia;
import java.util.ArrayList;

public interface IPictureSelectorCommonEvent {
  boolean checkAddBitmapWatermark();
  
  boolean checkCompressValidity();
  
  boolean checkCropValidity();
  
  @Deprecated
  boolean checkOldCompressValidity();
  
  @Deprecated
  boolean checkOldCropValidity();
  
  @Deprecated
  boolean checkOldTransformSandboxFile();
  
  boolean checkOnlyMimeTypeValidity(LocalMedia paramLocalMedia, boolean paramBoolean, String paramString1, String paramString2, long paramLong1, long paramLong2);
  
  boolean checkTransformSandboxFile();
  
  boolean checkVideoThumbnail();
  
  boolean checkWithMimeTypeValidity(LocalMedia paramLocalMedia, boolean paramBoolean, String paramString, int paramInt, long paramLong1, long paramLong2);
  
  int confirmSelect(LocalMedia paramLocalMedia, boolean paramBoolean);
  
  void dismissLoading();
  
  void dispatchCameraMediaResult(LocalMedia paramLocalMedia);
  
  int getResourceId();
  
  void handlePermissionDenied(String[] paramArrayOfString);
  
  void handlePermissionSettingResult(String[] paramArrayOfString);
  
  void initAppLanguage();
  
  void onApplyPermissionsEvent(int paramInt, String[] paramArrayOfString);
  
  void onCheckOriginalChange();
  
  void onCompress(ArrayList<LocalMedia> paramArrayList);
  
  void onCreateLoader();
  
  void onCrop(ArrayList<LocalMedia> paramArrayList);
  
  void onEditMedia(Intent paramIntent);
  
  void onEnterFragment();
  
  void onExitFragment();
  
  void onFixedSelectedChange(LocalMedia paramLocalMedia);
  
  void onFragmentResume();
  
  void onInterceptCameraEvent(int paramInt);
  
  void onKeyBackFragmentFinish();
  
  @Deprecated
  void onOldCompress(ArrayList<LocalMedia> paramArrayList);
  
  void onOldCrop(ArrayList<LocalMedia> paramArrayList);
  
  void onPermissionExplainEvent(boolean paramBoolean, String[] paramArrayOfString);
  
  void onRecreateEngine();
  
  void onResultEvent(ArrayList<LocalMedia> paramArrayList);
  
  void onSelectedChange(boolean paramBoolean, LocalMedia paramLocalMedia);
  
  void onSelectedOnlyCamera();
  
  void openImageCamera();
  
  void openSelectedCamera();
  
  void openSoundRecording();
  
  void openVideoCamera();
  
  void reStartSavedInstance(Bundle paramBundle);
  
  void sendChangeSubSelectPositionEvent(boolean paramBoolean);
  
  void sendFixedSelectedChangeEvent(LocalMedia paramLocalMedia);
  
  void sendSelectedChangeEvent(boolean paramBoolean, LocalMedia paramLocalMedia);
  
  void sendSelectedOriginalChangeEvent();
  
  void showLoading();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\basic\IPictureSelectorCommonEvent.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */