package com.luck.picture.lib;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import androidx.fragment.app.Fragment;
import com.luck.picture.lib.basic.PictureCommonFragment;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.permissions.PermissionChecker;
import com.luck.picture.lib.permissions.PermissionConfig;
import com.luck.picture.lib.utils.SdkVersionUtils;
import com.luck.picture.lib.utils.ToastUtils;

public class PictureOnlyCameraFragment extends PictureCommonFragment {
  public static final String TAG = "PictureOnlyCameraFragment";
  
  public static PictureOnlyCameraFragment newInstance() {
    return new PictureOnlyCameraFragment();
  }
  
  public void dispatchCameraMediaResult(LocalMedia paramLocalMedia) {
    if (confirmSelect(paramLocalMedia, false) == 0) {
      dispatchTransformResult();
    } else {
      onKeyBackFragmentFinish();
    } 
  }
  
  public String getFragmentTag() {
    return TAG;
  }
  
  public int getResourceId() {
    return R.layout.ps_empty;
  }
  
  public void handlePermissionSettingResult(String[] paramArrayOfString) {
    boolean bool;
    onPermissionExplainEvent(false, null);
    if (this.selectorConfig.onPermissionsEventListener != null) {
      bool = this.selectorConfig.onPermissionsEventListener.hasPermissions((Fragment)this, paramArrayOfString);
    } else {
      bool = PermissionChecker.isCheckCamera(getContext());
      if (!SdkVersionUtils.isQ())
        bool = PermissionChecker.isCheckWriteExternalStorage(getContext()); 
    } 
    if (bool) {
      openSelectedCamera();
    } else {
      if (!PermissionChecker.isCheckCamera(getContext())) {
        ToastUtils.showToast(getContext(), getString(R.string.ps_camera));
      } else if (!PermissionChecker.isCheckWriteExternalStorage(getContext())) {
        ToastUtils.showToast(getContext(), getString(R.string.ps_jurisdiction));
      } 
      onKeyBackFragmentFinish();
    } 
    PermissionConfig.CURRENT_REQUEST_PERMISSION = new String[0];
  }
  
  public void onActivityResult(int paramInt1, int paramInt2, Intent paramIntent) {
    super.onActivityResult(paramInt1, paramInt2, paramIntent);
    if (paramInt2 == 0)
      onKeyBackFragmentFinish(); 
  }
  
  public void onViewCreated(View paramView, Bundle paramBundle) {
    super.onViewCreated(paramView, paramBundle);
    if (paramBundle == null)
      openSelectedCamera(); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\PictureOnlyCameraFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */