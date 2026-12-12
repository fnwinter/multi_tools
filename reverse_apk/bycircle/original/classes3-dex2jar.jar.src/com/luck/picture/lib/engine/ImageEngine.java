package com.luck.picture.lib.engine;

import android.content.Context;
import android.widget.ImageView;

public interface ImageEngine {
  void loadAlbumCover(Context paramContext, String paramString, ImageView paramImageView);
  
  void loadGridImage(Context paramContext, String paramString, ImageView paramImageView);
  
  void loadImage(Context paramContext, ImageView paramImageView, String paramString, int paramInt1, int paramInt2);
  
  void loadImage(Context paramContext, String paramString, ImageView paramImageView);
  
  void pauseRequests(Context paramContext);
  
  void resumeRequests(Context paramContext);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\engine\ImageEngine.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */