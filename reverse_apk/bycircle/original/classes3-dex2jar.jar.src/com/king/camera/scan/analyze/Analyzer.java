package com.king.camera.scan.analyze;

import androidx.camera.core.ImageProxy;
import com.king.camera.scan.AnalyzeResult;

public interface Analyzer<T> {
  void analyze(ImageProxy paramImageProxy, OnAnalyzeListener<T> paramOnAnalyzeListener);
  
  public static interface OnAnalyzeListener<T> {
    void onFailure(Exception param1Exception);
    
    void onSuccess(AnalyzeResult<T> param1AnalyzeResult);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\scan\analyze\Analyzer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */