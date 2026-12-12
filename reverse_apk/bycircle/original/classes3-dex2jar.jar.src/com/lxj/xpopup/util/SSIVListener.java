package com.lxj.xpopup.util;

import android.graphics.Bitmap;
import android.widget.ProgressBar;
import com.davemorrissey.labs.subscaleview.ImageSource;
import com.davemorrissey.labs.subscaleview.SubsamplingScaleImageView;
import java.io.File;

public class SSIVListener implements SubsamplingScaleImageView.OnImageEventListener {
  private final int errorImage;
  
  private final boolean longImage;
  
  private final ProgressBar progressBar;
  
  private final File resource;
  
  private final SubsamplingScaleImageView ssiv;
  
  public SSIVListener(SubsamplingScaleImageView paramSubsamplingScaleImageView, ProgressBar paramProgressBar, int paramInt, boolean paramBoolean, File paramFile) {
    this.ssiv = paramSubsamplingScaleImageView;
    this.progressBar = paramProgressBar;
    this.errorImage = paramInt;
    this.longImage = paramBoolean;
    this.resource = paramFile;
  }
  
  public void onImageLoadError(Exception paramException) {
    ImageSource imageSource;
    Bitmap bitmap = XPopupUtils.getBitmap(this.resource, this.ssiv.getMeasuredWidth(), this.ssiv.getMeasuredHeight());
    SubsamplingScaleImageView subsamplingScaleImageView = this.ssiv;
    if (bitmap == null) {
      imageSource = ImageSource.resource(this.errorImage);
    } else {
      imageSource = ImageSource.bitmap((Bitmap)imageSource);
    } 
    subsamplingScaleImageView.setImage(imageSource);
    this.progressBar.setVisibility(4);
  }
  
  public void onImageLoaded() {
    this.progressBar.setVisibility(4);
    if (this.longImage) {
      this.ssiv.setMinimumScaleType(4);
    } else {
      this.ssiv.setMinimumScaleType(1);
    } 
  }
  
  public void onPreviewLoadError(Exception paramException) {}
  
  public void onPreviewReleased() {}
  
  public void onReady() {}
  
  public void onTileLoadError(Exception paramException) {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopu\\util\SSIVListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */