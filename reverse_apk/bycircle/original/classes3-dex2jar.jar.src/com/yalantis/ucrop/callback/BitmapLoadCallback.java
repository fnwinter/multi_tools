package com.yalantis.ucrop.callback;

import android.graphics.Bitmap;
import android.net.Uri;
import com.yalantis.ucrop.model.ExifInfo;

public interface BitmapLoadCallback {
  void onBitmapLoaded(Bitmap paramBitmap, ExifInfo paramExifInfo, Uri paramUri1, Uri paramUri2);
  
  void onFailure(Exception paramException);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\callback\BitmapLoadCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */