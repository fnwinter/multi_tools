package com.king.camera.scan;

import android.content.Context;
import android.view.MotionEvent;
import android.view.View;
import androidx.activity.ComponentActivity;
import androidx.camera.core.Camera;
import androidx.camera.core.CameraSelector;
import androidx.camera.core.FocusMeteringAction;
import androidx.camera.core.ImageAnalysis;
import androidx.camera.core.ImageProxy;
import androidx.camera.core.Preview;
import androidx.camera.core.ResolutionInfo;
import androidx.camera.core.UseCase;
import androidx.camera.core.ZoomState;
import androidx.camera.lifecycle.ProcessCameraProvider;
import androidx.camera.view.PreviewView;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.Fragment;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.google.common.util.concurrent.ListenableFuture;
import com.king.camera.scan.analyze.Analyzer;
import com.king.camera.scan.config.CameraConfig;
import com.king.camera.scan.config.CameraConfigFactory;
import com.king.camera.scan.internal.ZoomGestureDetector;
import com.king.camera.scan.manager.AmbientLightManager;
import com.king.camera.scan.manager.BeepManager;
import com.king.logx.LogX;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public class BaseCameraScan<T> extends CameraScan<T> {
  private static final int HOVER_TAP_SLOP = 20;
  
  private static final int HOVER_TAP_TIMEOUT = 150;
  
  private static final float ZOOM_STEP_SIZE = 0.1F;
  
  private View flashlightView;
  
  private volatile boolean isAnalyze = true;
  
  private volatile boolean isAnalyzeResult;
  
  private volatile boolean isAutoStopAnalyze = true;
  
  private boolean isClickTap;
  
  private AmbientLightManager mAmbientLightManager;
  
  private Analyzer<T> mAnalyzer;
  
  private BeepManager mBeepManager;
  
  private Camera mCamera;
  
  private CameraConfig mCameraConfig;
  
  private ListenableFuture<ProcessCameraProvider> mCameraProviderFuture;
  
  private final Context mContext;
  
  private float mDownX;
  
  private float mDownY;
  
  private ExecutorService mExecutorService;
  
  private long mLastHoveTapTime;
  
  private final LifecycleOwner mLifecycleOwner;
  
  private Analyzer.OnAnalyzeListener<T> mOnAnalyzeListener;
  
  private CameraScan.OnScanResultCallback<T> mOnScanResultCallback;
  
  private final PreviewView mPreviewView;
  
  private MutableLiveData<AnalyzeResult<T>> mResultLiveData;
  
  private ZoomGestureDetector mZoomGestureDetector;
  
  public BaseCameraScan(Context paramContext, LifecycleOwner paramLifecycleOwner, PreviewView paramPreviewView) {
    this.mContext = paramContext;
    this.mLifecycleOwner = paramLifecycleOwner;
    this.mPreviewView = paramPreviewView;
    initData();
  }
  
  public BaseCameraScan(ComponentActivity paramComponentActivity, PreviewView paramPreviewView) {
    this((Context)paramComponentActivity, (LifecycleOwner)paramComponentActivity, paramPreviewView);
  }
  
  public BaseCameraScan(Fragment paramFragment, PreviewView paramPreviewView) {
    this(paramFragment.requireContext(), paramFragment.getViewLifecycleOwner(), paramPreviewView);
  }
  
  private float distance(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    paramFloat1 -= paramFloat3;
    paramFloat2 -= paramFloat4;
    return (float)Math.sqrt((paramFloat1 * paramFloat1 + paramFloat2 * paramFloat2));
  }
  
  private ZoomState getZoomState() {
    Camera camera = this.mCamera;
    return (camera != null) ? (ZoomState)camera.getCameraInfo().getZoomState().getValue() : null;
  }
  
  private void handleAnalyzeResult(AnalyzeResult<T> paramAnalyzeResult) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield isAnalyzeResult : Z
    //   6: ifne -> 73
    //   9: aload_0
    //   10: getfield isAnalyze : Z
    //   13: ifne -> 19
    //   16: goto -> 73
    //   19: aload_0
    //   20: iconst_1
    //   21: putfield isAnalyzeResult : Z
    //   24: aload_0
    //   25: getfield isAutoStopAnalyze : Z
    //   28: ifeq -> 36
    //   31: aload_0
    //   32: iconst_0
    //   33: putfield isAnalyze : Z
    //   36: aload_0
    //   37: getfield mBeepManager : Lcom/king/camera/scan/manager/BeepManager;
    //   40: astore_2
    //   41: aload_2
    //   42: ifnull -> 49
    //   45: aload_2
    //   46: invokevirtual playBeepSoundAndVibrate : ()V
    //   49: aload_0
    //   50: getfield mOnScanResultCallback : Lcom/king/camera/scan/CameraScan$OnScanResultCallback;
    //   53: astore_2
    //   54: aload_2
    //   55: ifnull -> 65
    //   58: aload_2
    //   59: aload_1
    //   60: invokeinterface onScanResultCallback : (Lcom/king/camera/scan/AnalyzeResult;)V
    //   65: aload_0
    //   66: iconst_0
    //   67: putfield isAnalyzeResult : Z
    //   70: aload_0
    //   71: monitorexit
    //   72: return
    //   73: aload_0
    //   74: monitorexit
    //   75: return
    //   76: astore_1
    //   77: aload_0
    //   78: monitorexit
    //   79: aload_1
    //   80: athrow
    // Exception table:
    //   from	to	target	type
    //   2	16	76	finally
    //   19	36	76	finally
    //   36	41	76	finally
    //   45	49	76	finally
    //   49	54	76	finally
    //   58	65	76	finally
    //   65	70	76	finally
    //   77	79	76	finally
  }
  
  private void handlePreviewViewClickTap(MotionEvent paramMotionEvent) {
    int i = paramMotionEvent.getPointerCount();
    boolean bool = true;
    if (i == 1) {
      i = paramMotionEvent.getAction();
      if (i != 0) {
        if (i != 1) {
          if (i == 2) {
            if (distance(this.mDownX, this.mDownY, paramMotionEvent.getX(), paramMotionEvent.getY()) >= 20.0F)
              bool = false; 
            this.isClickTap = bool;
          } 
        } else if (this.isClickTap && this.mLastHoveTapTime + 150L > System.currentTimeMillis()) {
          startFocusAndMetering(paramMotionEvent.getX(), paramMotionEvent.getY());
        } 
      } else {
        this.isClickTap = true;
        this.mDownX = paramMotionEvent.getX();
        this.mDownY = paramMotionEvent.getY();
        this.mLastHoveTapTime = System.currentTimeMillis();
      } 
    } 
  }
  
  private void initData() {
    this.mExecutorService = Executors.newSingleThreadExecutor();
    MutableLiveData<AnalyzeResult<T>> mutableLiveData = new MutableLiveData();
    this.mResultLiveData = mutableLiveData;
    mutableLiveData.observe(this.mLifecycleOwner, new BaseCameraScan$$ExternalSyntheticLambda1(this));
    this.mOnAnalyzeListener = new Analyzer.OnAnalyzeListener<T>() {
        final BaseCameraScan this$0;
        
        public void onFailure(Exception param1Exception) {
          BaseCameraScan.this.mResultLiveData.postValue(null);
        }
        
        public void onSuccess(AnalyzeResult<T> param1AnalyzeResult) {
          BaseCameraScan.this.mResultLiveData.postValue(param1AnalyzeResult);
        }
      };
    this.mZoomGestureDetector = new ZoomGestureDetector(this.mContext, new BaseCameraScan$$ExternalSyntheticLambda2(this));
    this.mPreviewView.setOnTouchListener(new BaseCameraScan$$ExternalSyntheticLambda3(this));
    this.mBeepManager = new BeepManager(this.mContext.getApplicationContext());
    AmbientLightManager ambientLightManager = new AmbientLightManager(this.mContext.getApplicationContext());
    this.mAmbientLightManager = ambientLightManager;
    ambientLightManager.register();
    this.mAmbientLightManager.setOnLightSensorEventListener(new BaseCameraScan$$ExternalSyntheticLambda4(this));
  }
  
  private void startFocusAndMetering(float paramFloat1, float paramFloat2) {
    if (this.mCamera != null) {
      FocusMeteringAction focusMeteringAction = (new FocusMeteringAction.Builder(this.mPreviewView.getMeteringPointFactory().createPoint(paramFloat1, paramFloat2))).build();
      if (this.mCamera.getCameraInfo().isFocusMeteringSupported(focusMeteringAction)) {
        this.mCamera.getCameraControl().startFocusAndMetering(focusMeteringAction);
        LogX.d("startFocusAndMetering: %f, %f", new Object[] { Float.valueOf(paramFloat1), Float.valueOf(paramFloat2) });
      } 
    } 
  }
  
  public CameraScan<T> bindFlashlightView(View paramView) {
    this.flashlightView = paramView;
    AmbientLightManager ambientLightManager = this.mAmbientLightManager;
    if (ambientLightManager != null) {
      boolean bool;
      if (paramView != null) {
        bool = true;
      } else {
        bool = false;
      } 
      ambientLightManager.setLightSensorEnabled(bool);
    } 
    return this;
  }
  
  public void enableTorch(boolean paramBoolean) {
    if (this.mCamera != null && hasFlashUnit())
      this.mCamera.getCameraControl().enableTorch(paramBoolean); 
  }
  
  public Camera getCamera() {
    return this.mCamera;
  }
  
  public boolean hasFlashUnit() {
    Camera camera = this.mCamera;
    return (camera != null) ? camera.getCameraInfo().hasFlashUnit() : this.mContext.getPackageManager().hasSystemFeature("android.hardware.camera.flash");
  }
  
  public boolean isTorchEnabled() {
    Camera camera = this.mCamera;
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (camera != null) {
      Integer integer = (Integer)camera.getCameraInfo().getTorchState().getValue();
      bool1 = bool2;
      if (integer != null) {
        bool1 = bool2;
        if (integer.intValue() == 1)
          bool1 = true; 
      } 
    } 
    return bool1;
  }
  
  public void lineZoomIn() {
    ZoomState zoomState = getZoomState();
    if (zoomState != null) {
      float f = zoomState.getLinearZoom() + 0.1F;
      if (f <= 1.0F)
        this.mCamera.getCameraControl().setLinearZoom(f); 
    } 
  }
  
  public void lineZoomOut() {
    ZoomState zoomState = getZoomState();
    if (zoomState != null) {
      float f = zoomState.getLinearZoom() - 0.1F;
      if (f >= 0.0F)
        this.mCamera.getCameraControl().setLinearZoom(f); 
    } 
  }
  
  public void lineZoomTo(float paramFloat) {
    Camera camera = this.mCamera;
    if (camera != null)
      camera.getCameraControl().setLinearZoom(paramFloat); 
  }
  
  public void release() {
    this.isAnalyze = false;
    this.flashlightView = null;
    AmbientLightManager ambientLightManager = this.mAmbientLightManager;
    if (ambientLightManager != null)
      ambientLightManager.unregister(); 
    BeepManager beepManager = this.mBeepManager;
    if (beepManager != null)
      beepManager.close(); 
    ExecutorService executorService = this.mExecutorService;
    if (executorService != null)
      executorService.shutdown(); 
    stopCamera();
  }
  
  public CameraScan<T> setAnalyzeImage(boolean paramBoolean) {
    this.isAnalyze = paramBoolean;
    return this;
  }
  
  public CameraScan<T> setAnalyzer(Analyzer<T> paramAnalyzer) {
    this.mAnalyzer = paramAnalyzer;
    return this;
  }
  
  public CameraScan<T> setAutoStopAnalyze(boolean paramBoolean) {
    this.isAutoStopAnalyze = paramBoolean;
    return this;
  }
  
  public CameraScan<T> setBrightLightLux(float paramFloat) {
    AmbientLightManager ambientLightManager = this.mAmbientLightManager;
    if (ambientLightManager != null)
      ambientLightManager.setBrightLightLux(paramFloat); 
    return this;
  }
  
  public CameraScan<T> setCameraConfig(CameraConfig paramCameraConfig) {
    if (paramCameraConfig != null)
      this.mCameraConfig = paramCameraConfig; 
    return this;
  }
  
  public CameraScan<T> setDarkLightLux(float paramFloat) {
    AmbientLightManager ambientLightManager = this.mAmbientLightManager;
    if (ambientLightManager != null)
      ambientLightManager.setDarkLightLux(paramFloat); 
    return this;
  }
  
  public CameraScan<T> setOnScanResultCallback(CameraScan.OnScanResultCallback<T> paramOnScanResultCallback) {
    this.mOnScanResultCallback = paramOnScanResultCallback;
    return this;
  }
  
  public CameraScan<T> setPlayBeep(boolean paramBoolean) {
    BeepManager beepManager = this.mBeepManager;
    if (beepManager != null)
      beepManager.setPlayBeep(paramBoolean); 
    return this;
  }
  
  public CameraScan<T> setVibrate(boolean paramBoolean) {
    BeepManager beepManager = this.mBeepManager;
    if (beepManager != null)
      beepManager.setVibrate(paramBoolean); 
    return this;
  }
  
  public void startCamera() {
    if (this.mCameraConfig == null)
      this.mCameraConfig = CameraConfigFactory.createDefaultCameraConfig(this.mContext, -1); 
    ListenableFuture<ProcessCameraProvider> listenableFuture = ProcessCameraProvider.getInstance(this.mContext);
    this.mCameraProviderFuture = listenableFuture;
    listenableFuture.addListener(new BaseCameraScan$$ExternalSyntheticLambda0(this), ContextCompat.getMainExecutor(this.mContext));
  }
  
  public void stopCamera() {
    ListenableFuture<ProcessCameraProvider> listenableFuture = this.mCameraProviderFuture;
    if (listenableFuture != null)
      try {
        ((ProcessCameraProvider)listenableFuture.get()).unbindAll();
      } catch (Exception exception) {
        LogX.e(exception);
      }  
  }
  
  public void zoomIn() {
    ZoomState zoomState = getZoomState();
    if (zoomState != null) {
      float f = zoomState.getZoomRatio() + 0.1F;
      if (f <= zoomState.getMaxZoomRatio())
        this.mCamera.getCameraControl().setZoomRatio(f); 
    } 
  }
  
  public void zoomOut() {
    ZoomState zoomState = getZoomState();
    if (zoomState != null) {
      float f = zoomState.getZoomRatio() - 0.1F;
      if (f >= zoomState.getMinZoomRatio())
        this.mCamera.getCameraControl().setZoomRatio(f); 
    } 
  }
  
  public void zoomTo(float paramFloat) {
    ZoomState zoomState = getZoomState();
    if (zoomState != null) {
      float f2 = zoomState.getMaxZoomRatio();
      float f1 = zoomState.getMinZoomRatio();
      paramFloat = Math.max(Math.min(paramFloat, f2), f1);
      this.mCamera.getCameraControl().setZoomRatio(paramFloat);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\scan\BaseCameraScan.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */