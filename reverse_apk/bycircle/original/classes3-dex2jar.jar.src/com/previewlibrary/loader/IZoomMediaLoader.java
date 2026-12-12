package com.previewlibrary.loader;

import android.content.Context;
import android.widget.ImageView;
import androidx.fragment.app.Fragment;

public interface IZoomMediaLoader {
  void clearMemory(Context paramContext);
  
  void displayGifImage(Fragment paramFragment, String paramString, ImageView paramImageView, MySimpleTarget paramMySimpleTarget);
  
  void displayImage(Fragment paramFragment, String paramString, ImageView paramImageView, MySimpleTarget paramMySimpleTarget);
  
  void onStop(Fragment paramFragment);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\previewlibrary\loader\IZoomMediaLoader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */