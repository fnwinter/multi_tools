package com.king.camera.scan;

import android.app.Activity;
import android.content.Context;
import android.os.Bundle;
import android.view.View;
import androidx.activity.ComponentActivity;
import androidx.appcompat.app.AppCompatActivity;
import androidx.camera.view.PreviewView;
import com.king.camera.scan.analyze.Analyzer;
import com.king.camera.scan.util.PermissionUtils;
import com.king.logx.LogX;

public abstract class BaseCameraScanActivity<T> extends AppCompatActivity implements CameraScan.OnScanResultCallback<T> {
  private static final int CAMERA_PERMISSION_REQUEST_CODE = 134;
  
  protected View ivFlashlight;
  
  private CameraScan<T> mCameraScan;
  
  protected PreviewView previewView;
  
  private void releaseCamera() {
    CameraScan<T> cameraScan = this.mCameraScan;
    if (cameraScan != null)
      cameraScan.release(); 
  }
  
  public abstract Analyzer<T> createAnalyzer();
  
  public CameraScan<T> createCameraScan(PreviewView paramPreviewView) {
    return new BaseCameraScan<>((ComponentActivity)this, paramPreviewView);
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
  
  public void initCameraScan(CameraScan<T> paramCameraScan) {
    paramCameraScan.setAnalyzer(createAnalyzer()).bindFlashlightView(this.ivFlashlight).setOnScanResultCallback(this);
  }
  
  public void initUI() {
    this.previewView = (PreviewView)findViewById(getPreviewViewId());
    int i = getFlashlightId();
    if (i != -1 && i != 0) {
      View view = findViewById(i);
      this.ivFlashlight = view;
      if (view != null)
        view.setOnClickListener(new BaseCameraScanActivity$$ExternalSyntheticLambda0(this)); 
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
  
  protected void onCreate(Bundle paramBundle) {
    super.onCreate(paramBundle);
    if (isContentView())
      setContentView(getLayoutId()); 
    initUI();
  }
  
  protected void onDestroy() {
    releaseCamera();
    super.onDestroy();
  }
  
  public void onRequestPermissionsResult(int paramInt, String[] paramArrayOfString, int[] paramArrayOfint) {
    super.onRequestPermissionsResult(paramInt, paramArrayOfString, paramArrayOfint);
    if (paramInt == 134)
      requestCameraPermissionResult(paramArrayOfString, paramArrayOfint); 
  }
  
  public void requestCameraPermissionResult(String[] paramArrayOfString, int[] paramArrayOfint) {
    if (PermissionUtils.requestPermissionsResult("android.permission.CAMERA", paramArrayOfString, paramArrayOfint)) {
      startCamera();
    } else {
      finish();
    } 
  }
  
  public void startCamera() {
    if (this.mCameraScan != null)
      if (PermissionUtils.checkPermission((Context)this, "android.permission.CAMERA")) {
        this.mCameraScan.startCamera();
      } else {
        LogX.d("Camera permission not granted, requesting permission.", new Object[0]);
        PermissionUtils.requestPermission((Activity)this, "android.permission.CAMERA", 134);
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


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\scan\BaseCameraScanActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */