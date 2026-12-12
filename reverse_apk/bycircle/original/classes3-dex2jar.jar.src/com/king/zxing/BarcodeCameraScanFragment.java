package com.king.zxing;

import com.google.zxing.Result;
import com.king.camera.scan.BaseCameraScanFragment;
import com.king.camera.scan.analyze.Analyzer;
import com.king.view.viewfinderview.ViewfinderView;
import com.king.zxing.analyze.MultiFormatAnalyzer;

public abstract class BarcodeCameraScanFragment extends BaseCameraScanFragment<Result> {
  protected ViewfinderView viewfinderView;
  
  public Analyzer<Result> createAnalyzer() {
    return (Analyzer<Result>)new MultiFormatAnalyzer();
  }
  
  public int getLayoutId() {
    return R.layout.zxl_camera_scan;
  }
  
  public int getViewfinderViewId() {
    return R.id.viewfinderView;
  }
  
  public void initUI() {
    int i = getViewfinderViewId();
    if (i != -1 && i != 0)
      this.viewfinderView = (ViewfinderView)getRootView().findViewById(i); 
    super.initUI();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\zxing\BarcodeCameraScanFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */