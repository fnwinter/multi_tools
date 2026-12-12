package com.luck.picture.lib.basic;

import android.content.Context;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.text.TextUtils;

public class PictureMediaScannerConnection implements MediaScannerConnection.MediaScannerConnectionClient {
  private ScanListener mListener;
  
  private final MediaScannerConnection mMs;
  
  private final String mPath;
  
  public PictureMediaScannerConnection(Context paramContext, String paramString) {
    this.mPath = paramString;
    MediaScannerConnection mediaScannerConnection = new MediaScannerConnection(paramContext.getApplicationContext(), this);
    this.mMs = mediaScannerConnection;
    mediaScannerConnection.connect();
  }
  
  public PictureMediaScannerConnection(Context paramContext, String paramString, ScanListener paramScanListener) {
    this.mListener = paramScanListener;
    this.mPath = paramString;
    MediaScannerConnection mediaScannerConnection = new MediaScannerConnection(paramContext.getApplicationContext(), this);
    this.mMs = mediaScannerConnection;
    mediaScannerConnection.connect();
  }
  
  public void onMediaScannerConnected() {
    if (!TextUtils.isEmpty(this.mPath))
      this.mMs.scanFile(this.mPath, null); 
  }
  
  public void onScanCompleted(String paramString, Uri paramUri) {
    this.mMs.disconnect();
    ScanListener scanListener = this.mListener;
    if (scanListener != null)
      scanListener.onScanFinish(); 
  }
  
  public static interface ScanListener {
    void onScanFinish();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\basic\PictureMediaScannerConnection.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */