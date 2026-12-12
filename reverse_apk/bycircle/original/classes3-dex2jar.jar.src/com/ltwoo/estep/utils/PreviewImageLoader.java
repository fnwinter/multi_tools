package com.ltwoo.estep.utils;

import android.content.Context;
import android.graphics.Bitmap;
import android.widget.ImageView;
import androidx.fragment.app.Fragment;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestBuilder;
import com.bumptech.glide.load.DataSource;
import com.bumptech.glide.load.engine.DiskCacheStrategy;
import com.bumptech.glide.load.engine.GlideException;
import com.bumptech.glide.request.BaseRequestOptions;
import com.bumptech.glide.request.RequestListener;
import com.bumptech.glide.request.RequestOptions;
import com.bumptech.glide.request.target.Target;
import com.previewlibrary.loader.IZoomMediaLoader;
import com.previewlibrary.loader.MySimpleTarget;

public class PreviewImageLoader implements IZoomMediaLoader {
  public void clearMemory(Context paramContext) {
    Glide.get(paramContext).clearMemory();
  }
  
  public void displayGifImage(Fragment paramFragment, String paramString, ImageView paramImageView, final MySimpleTarget simpleTarget) {
    ((RequestBuilder)((RequestBuilder)Glide.with(paramFragment).asBitmap().load(paramString).apply((BaseRequestOptions)RequestOptions.diskCacheStrategyOf(DiskCacheStrategy.RESOURCE)).error(17301579)).dontAnimate()).listener(new RequestListener<Bitmap>() {
          final PreviewImageLoader this$0;
          
          final MySimpleTarget val$simpleTarget;
          
          public boolean onLoadFailed(GlideException param1GlideException, Object param1Object, Target<Bitmap> param1Target, boolean param1Boolean) {
            simpleTarget.onLoadFailed(null);
            return false;
          }
          
          public boolean onResourceReady(Bitmap param1Bitmap, Object param1Object, Target<Bitmap> param1Target, DataSource param1DataSource, boolean param1Boolean) {
            simpleTarget.onResourceReady();
            return false;
          }
        }).into(paramImageView);
  }
  
  public void displayImage(Fragment paramFragment, String paramString, ImageView paramImageView, final MySimpleTarget simpleTarget) {
    ((RequestBuilder)Glide.with(paramFragment).asBitmap().load(paramString).error(17301579)).listener(new RequestListener<Bitmap>() {
          final PreviewImageLoader this$0;
          
          final MySimpleTarget val$simpleTarget;
          
          public boolean onLoadFailed(GlideException param1GlideException, Object param1Object, Target<Bitmap> param1Target, boolean param1Boolean) {
            simpleTarget.onLoadFailed(null);
            return false;
          }
          
          public boolean onResourceReady(Bitmap param1Bitmap, Object param1Object, Target<Bitmap> param1Target, DataSource param1DataSource, boolean param1Boolean) {
            simpleTarget.onResourceReady();
            return false;
          }
        }).into(paramImageView);
  }
  
  public void onStop(Fragment paramFragment) {
    Glide.with(paramFragment).onStop();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\este\\utils\PreviewImageLoader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */