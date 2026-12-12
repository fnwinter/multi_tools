package com.yalantis.ucrop;

import android.content.Context;
import android.graphics.Bitmap;
import android.net.Uri;
import android.widget.ImageView;

public interface UCropImageEngine {
  void loadImage(Context paramContext, Uri paramUri, int paramInt1, int paramInt2, OnCallbackListener<Bitmap> paramOnCallbackListener);
  
  void loadImage(Context paramContext, String paramString, ImageView paramImageView);
  
  public static interface OnCallbackListener<T> {
    void onCall(T param1T);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\UCropImageEngine.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */