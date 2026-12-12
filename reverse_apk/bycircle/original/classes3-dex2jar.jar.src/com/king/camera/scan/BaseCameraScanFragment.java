package com.king.camera.scan;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.camera.view.PreviewView;
import androidx.fragment.app.Fragment;
import com.king.camera.scan.analyze.Analyzer;
import com.king.camera.scan.util.PermissionUtils;
import com.king.logx.LogX;

public abstract class BaseCameraScanFragment<T> extends Fragment implements CameraScan.OnScanResultCallback<T> {
  private static final int CAMERA_PERMISSION_REQUEST_CODE = 134;
  
  protected View ivFlashlight;
  
  private CameraScan<T> mCameraScan;
  
  private View mRootView;
  
  protected PreviewView previewView;
  
  private void releaseCamera() {
    CameraScan<T> cameraScan = this.mCameraScan;
    if (cameraScan != null)
      cameraScan.release(); 
  }
  
  public abstract Analyzer<T> createAnalyzer();
  
  public CameraScan<T> createCameraScan(PreviewView paramPreviewView) {
    return new BaseCameraScan<>(this, paramPreviewView);
  }
  
  public View createRootView(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    return paramLayoutInflater.inflate(getLayoutId(), paramViewGroup, false);
  }
  
  public CameraScan<T> getCameraScan() {
    return this.mCameraScan;
  }
  
  public int getFlashlightId() {
    return R.id.ivFlashlight;
  }
  
  public int getLayoutId() {
    return R.layout.camera_scan;
  }
  
  public int getPreviewViewId() {
    return R.id.previewView;
  }
  
  public View getRootView() {
    return this.mRootView;
  }
  
  public void initCameraScan(CameraScan<T> paramCameraScan) {
    paramCameraScan.setAnalyzer(createAnalyzer()).bindFlashlightView(this.ivFlashlight).setOnScanResultCallback(this);
  }
  
  public void initUI() {
    this.previewView = (PreviewView)this.mRootView.findViewById(getPreviewViewId());
    int i = getFlashlightId();
    if (i != -1 && i != 0) {
      View view = this.mRootView.findViewById(i);
      this.ivFlashlight = view;
      if (view != null)
        view.setOnClickListener(new BaseCameraScanFragment$$ExternalSyntheticLambda0(this)); 
    } 
    CameraScan<T> cameraScan = createCameraScan(this.previewView);
    this.mCameraScan = cameraScan;
    initCameraScan(cameraScan);
    startCamera();
  }
  
  public boolean isContentView() {
    return true;
  }
  
  protected void onClickFlashlight() {
    toggleTorchState();
  }
  
  public View onCreateView(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, Bundle paramBundle) {
    if (isContentView())
      this.mRootView = createRootView(paramLayoutInflater, paramViewGroup); 
    return this.mRootView;
  }
  
  public void onDestroyView() {
    releaseCamera();
    super.onDestroyView();
  }
  
  public void onRequestPermissionsResult(int paramInt, String[] paramArrayOfString, int[] paramArrayOfint) {
    super.onRequestPermissionsResult(paramInt, paramArrayOfString, paramArrayOfint);
    if (paramInt == 134)
      requestCameraPermissionResult(paramArrayOfString, paramArrayOfint); 
  }
  
  public void onViewCreated(View paramView, Bundle paramBundle) {
    super.onViewCreated(paramView, paramBundle);
    initUI();
  }
  
  public void requestCameraPermissionResult(String[] paramArrayOfString, int[] paramArrayOfint) {
    if (PermissionUtils.requestPermissionsResult("android.permission.CAMERA", paramArrayOfString, paramArrayOfint)) {
      startCamera();
    } else {
      requireActivity().finish();
    } 
  }
  
  public void startCamera() {
    if (this.mCameraScan != null)
      if (PermissionUtils.checkPermission(requireContext(), "android.permission.CAMERA")) {
        this.mCameraScan.startCamera();
      } else {
        LogX.d("Camera permission not granted, requesting permission.", new Object[0]);
        PermissionUtils.requestPermission(this, "android.permission.CAMERA", 134);
      }  
  }
  
  protected void toggleTorchState() {
    if (getCameraScan() != null) {
      boolean bool = getCameraScan().isTorchEnabled();
      getCameraScan().enableTorch(bool ^ true);
      View view = this.ivFlashlight;
      if (view != null)
        view.setSelected(bool ^ true); 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\scan\BaseCameraScanFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */