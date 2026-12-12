package com.lxj.xpopup.util;

import android.graphics.drawable.Drawable;
import com.bumptech.glide.request.Request;
import com.bumptech.glide.request.target.SizeReadyCallback;
import com.bumptech.glide.request.target.Target;
import com.bumptech.glide.request.transition.Transition;
import com.bumptech.glide.util.Util;
import java.io.File;

public abstract class ImageDownloadTarget implements Target<File> {
  private final int height;
  
  private Request request;
  
  private final int width;
  
  protected ImageDownloadTarget() {
    this(-2147483648, -2147483648);
  }
  
  private ImageDownloadTarget(int paramInt1, int paramInt2) {
    this.width = paramInt1;
    this.height = paramInt2;
  }
  
  public Request getRequest() {
    return this.request;
  }
  
  public final void getSize(SizeReadyCallback paramSizeReadyCallback) {
    if (Util.isValidDimensions(this.width, this.height)) {
      paramSizeReadyCallback.onSizeReady(this.width, this.height);
      return;
    } 
    throw new IllegalArgumentException("Width and height must both be > 0 or Target#SIZE_ORIGINAL, but given width: " + this.width + " and height: " + this.height + ", either provide dimensions in the constructor or call override()");
  }
  
  public void onDestroy() {}
  
  public void onLoadCleared(Drawable paramDrawable) {}
  
  public void onLoadFailed(Drawable paramDrawable) {}
  
  public void onLoadStarted(Drawable paramDrawable) {}
  
  public void onResourceReady(File paramFile, Transition<? super File> paramTransition) {}
  
  public void onStart() {}
  
  public void onStop() {}
  
  public void removeCallback(SizeReadyCallback paramSizeReadyCallback) {}
  
  public void setRequest(Request paramRequest) {
    this.request = paramRequest;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopu\\util\ImageDownloadTarget.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */