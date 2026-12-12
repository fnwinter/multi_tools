package com.yalantis.ucrop.callback;

import android.net.Uri;

public interface BitmapCropCallback {
  void onBitmapCropped(Uri paramUri, int paramInt1, int paramInt2, int paramInt3, int paramInt4);
  
  void onCropFailure(Throwable paramThrowable);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\callback\BitmapCropCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */