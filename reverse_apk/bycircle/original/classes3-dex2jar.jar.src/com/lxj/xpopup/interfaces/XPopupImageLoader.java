package com.lxj.xpopup.interfaces;

import android.content.Context;
import android.view.View;
import android.widget.ImageView;
import android.widget.ProgressBar;
import com.lxj.xpopup.core.ImageViewerPopupView;
import com.lxj.xpopup.photoview.PhotoView;
import java.io.File;

public interface XPopupImageLoader {
  File getImageFile(Context paramContext, Object paramObject);
  
  View loadImage(int paramInt, Object paramObject, ImageViewerPopupView paramImageViewerPopupView, PhotoView paramPhotoView, ProgressBar paramProgressBar);
  
  void loadSnapshot(Object paramObject, PhotoView paramPhotoView, ImageView paramImageView);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\interfaces\XPopupImageLoader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */