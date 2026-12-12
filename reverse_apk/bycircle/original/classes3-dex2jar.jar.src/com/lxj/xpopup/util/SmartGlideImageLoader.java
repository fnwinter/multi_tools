package com.lxj.xpopup.util;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.graphics.PointF;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.view.View;
import android.widget.ImageView;
import android.widget.ProgressBar;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestBuilder;
import com.bumptech.glide.request.RequestOptions;
import com.bumptech.glide.request.transition.Transition;
import com.davemorrissey.labs.subscaleview.ImageSource;
import com.davemorrissey.labs.subscaleview.SubsamplingScaleImageView;
import com.lxj.xpopup.core.BasePopupView;
import com.lxj.xpopup.core.ImageViewerPopupView;
import com.lxj.xpopup.interfaces.XPopupImageLoader;
import com.lxj.xpopup.photoview.OnMatrixChangedListener;
import com.lxj.xpopup.photoview.PhotoView;
import java.io.File;

public class SmartGlideImageLoader implements XPopupImageLoader {
  private int errImg;
  
  private boolean mBigImage;
  
  public SmartGlideImageLoader() {}
  
  public SmartGlideImageLoader(int paramInt) {
    this.errImg = paramInt;
  }
  
  public SmartGlideImageLoader(boolean paramBoolean, int paramInt) {
    this(paramInt);
    this.mBigImage = paramBoolean;
  }
  
  private SubsamplingScaleImageView buildBigImageView(final ImageViewerPopupView popupView, ProgressBar paramProgressBar, final int realPosition) {
    SubsamplingScaleImageView subsamplingScaleImageView = new SubsamplingScaleImageView(popupView.getContext());
    subsamplingScaleImageView.setMinimumDpi(1);
    subsamplingScaleImageView.setMaximumDpi(320);
    subsamplingScaleImageView.setDoubleTapZoomDuration(250);
    subsamplingScaleImageView.setDoubleTapZoomStyle(2);
    subsamplingScaleImageView.setOnStateChangedListener((SubsamplingScaleImageView.OnStateChangedListener)new SubsamplingScaleImageView.DefaultOnStateChangedListener() {
          final SmartGlideImageLoader this$0;
          
          public void onCenterChanged(PointF param1PointF, int param1Int) {
            super.onCenterChanged(param1PointF, param1Int);
          }
        });
    subsamplingScaleImageView.setOnClickListener(new View.OnClickListener() {
          final SmartGlideImageLoader this$0;
          
          final ImageViewerPopupView val$popupView;
          
          public void onClick(View param1View) {
            popupView.dismiss();
          }
        });
    if (popupView.longPressListener != null)
      subsamplingScaleImageView.setOnLongClickListener(new View.OnLongClickListener() {
            final SmartGlideImageLoader this$0;
            
            final ImageViewerPopupView val$popupView;
            
            final int val$realPosition;
            
            public boolean onLongClick(View param1View) {
              popupView.longPressListener.onLongPressed((BasePopupView)popupView, realPosition);
              return false;
            }
          }); 
    return subsamplingScaleImageView;
  }
  
  private PhotoView buildPhotoView(final ImageViewerPopupView popupView, final PhotoView snapshotView, final int realPosition) {
    final PhotoView photoView = new PhotoView(popupView.getContext());
    photoView.setZoomable(false);
    photoView.setOnMatrixChangeListener(new OnMatrixChangedListener() {
          final SmartGlideImageLoader this$0;
          
          final PhotoView val$photoView;
          
          final PhotoView val$snapshotView;
          
          public void onMatrixChanged(RectF param1RectF) {
            if (snapshotView != null) {
              Matrix matrix = new Matrix();
              photoView.getSuppMatrix(matrix);
              snapshotView.setSuppMatrix(matrix);
            } 
          }
        });
    photoView.setOnClickListener(new View.OnClickListener() {
          final SmartGlideImageLoader this$0;
          
          final ImageViewerPopupView val$popupView;
          
          public void onClick(View param1View) {
            popupView.dismiss();
          }
        });
    if (popupView.longPressListener != null)
      photoView.setOnLongClickListener(new View.OnLongClickListener() {
            final SmartGlideImageLoader this$0;
            
            final ImageViewerPopupView val$popupView;
            
            final int val$realPosition;
            
            public boolean onLongClick(View param1View) {
              popupView.longPressListener.onLongPressed((BasePopupView)popupView, realPosition);
              return false;
            }
          }); 
    return photoView;
  }
  
  public File getImageFile(Context paramContext, Object paramObject) {
    try {
      return (File)Glide.with(paramContext).downloadOnly().load(paramObject).submit().get();
    } catch (Exception exception) {
      exception.printStackTrace();
      return null;
    } 
  }
  
  public View loadImage(int paramInt, Object paramObject, ImageViewerPopupView paramImageViewerPopupView, PhotoView paramPhotoView, final ProgressBar progressBar) {
    SubsamplingScaleImageView subsamplingScaleImageView;
    final PhotoView imageView;
    progressBar.setVisibility(0);
    if (this.mBigImage) {
      subsamplingScaleImageView = buildBigImageView(paramImageViewerPopupView, progressBar, paramInt);
    } else {
      photoView = buildPhotoView((ImageViewerPopupView)subsamplingScaleImageView, paramPhotoView, paramInt);
    } 
    final Context context = photoView.getContext();
    if (paramPhotoView != null && paramPhotoView.getDrawable() != null && ((Integer)paramPhotoView.getTag()).intValue() == paramInt)
      if (photoView instanceof PhotoView) {
        try {
          photoView.setImageDrawable(paramPhotoView.getDrawable().getConstantState().newDrawable());
        } catch (Exception exception) {}
      } else {
        ((SubsamplingScaleImageView)photoView).setImage(ImageSource.bitmap(XPopupUtils.view2Bitmap((View)exception)));
      }  
    Glide.with((View)photoView).downloadOnly().load(paramObject).into(new ImageDownloadTarget() {
          final SmartGlideImageLoader this$0;
          
          final Context val$context;
          
          final View val$imageView;
          
          final ProgressBar val$progressBar;
          
          public void onLoadFailed(Drawable param1Drawable) {
            super.onLoadFailed(param1Drawable);
            progressBar.setVisibility(8);
            View view = imageView;
            if (view instanceof PhotoView) {
              ((PhotoView)view).setImageResource(SmartGlideImageLoader.this.errImg);
              ((PhotoView)imageView).setZoomable(true);
            } else {
              ((SubsamplingScaleImageView)view).setImage(ImageSource.resource(SmartGlideImageLoader.this.errImg));
            } 
          }
          
          public void onResourceReady(File param1File, Transition<? super File> param1Transition) {
            Bitmap bitmap;
            super.onResourceReady(param1File, param1Transition);
            int j = XPopupUtils.getAppWidth(context) * 2;
            int k = XPopupUtils.getScreenHeight(context) * 2;
            int[] arrayOfInt = XPopupUtils.getImageSize(param1File);
            int i = XPopupUtils.getRotateDegree(param1File.getAbsolutePath());
            View view = imageView;
            if (view instanceof PhotoView) {
              progressBar.setVisibility(8);
              ((PhotoView)imageView).setZoomable(true);
              if (arrayOfInt[0] > j || arrayOfInt[1] > k) {
                bitmap = XPopupUtils.getBitmap(param1File, j, k);
                ((PhotoView)imageView).setImageBitmap(XPopupUtils.rotate(bitmap, i, arrayOfInt[0] / 2.0F, arrayOfInt[1] / 2.0F));
                return;
              } 
              Glide.with(imageView).load((File)bitmap).apply(((RequestOptions)(new RequestOptions()).error(SmartGlideImageLoader.this.errImg)).override(arrayOfInt[0], arrayOfInt[1])).into((ImageView)imageView);
            } else {
              boolean bool;
              SubsamplingScaleImageView subsamplingScaleImageView = (SubsamplingScaleImageView)view;
              if (arrayOfInt[1] * 1.0F / arrayOfInt[0] > XPopupUtils.getScreenHeight(context) * 1.0F / XPopupUtils.getAppWidth(context)) {
                subsamplingScaleImageView.setMinimumScaleType(4);
                bool = true;
              } else {
                subsamplingScaleImageView.setMinimumScaleType(1);
                bool = false;
              } 
              j = arrayOfInt[0] * arrayOfInt[1];
              if (j != 0) {
                j = XPopupUtils.getScreenWidth(context) * XPopupUtils.getAppWidth(context) / j;
                if (j > 0)
                  subsamplingScaleImageView.setDoubleTapZoomDpi(320 / j); 
              } 
              subsamplingScaleImageView.setOrientation(i);
              subsamplingScaleImageView.setOnImageEventListener(new SSIVListener(subsamplingScaleImageView, progressBar, SmartGlideImageLoader.this.errImg, bool, (File)bitmap));
              Bitmap bitmap1 = XPopupUtils.getBitmap((File)bitmap, XPopupUtils.getAppWidth(context), XPopupUtils.getScreenHeight(context));
              ImageSource imageSource = ImageSource.uri(Uri.fromFile((File)bitmap)).dimensions(arrayOfInt[0], arrayOfInt[1]);
              if (bitmap1 != null) {
                ImageSource imageSource1 = ImageSource.cachedBitmap(bitmap1);
              } else {
                bitmap = null;
              } 
              subsamplingScaleImageView.setImage(imageSource, (ImageSource)bitmap);
            } 
          }
        });
    return (View)photoView;
  }
  
  public void loadSnapshot(Object paramObject, final PhotoView snapshot, ImageView paramImageView) {
    if (this.mBigImage) {
      if (paramImageView != null && paramImageView.getDrawable() != null)
        try {
          snapshot.setImageDrawable(paramImageView.getDrawable().getConstantState().newDrawable());
        } catch (Exception exception) {} 
      Glide.with((View)snapshot).downloadOnly().load(paramObject).into(new ImageDownloadTarget() {
            final SmartGlideImageLoader this$0;
            
            final PhotoView val$snapshot;
            
            public void onLoadFailed(Drawable param1Drawable) {
              super.onLoadFailed(param1Drawable);
            }
            
            public void onResourceReady(File param1File, Transition<? super File> param1Transition) {
              Bitmap bitmap;
              super.onResourceReady(param1File, param1Transition);
              int j = XPopupUtils.getRotateDegree(param1File.getAbsolutePath());
              int i = XPopupUtils.getAppWidth(snapshot.getContext());
              int k = XPopupUtils.getScreenHeight(snapshot.getContext());
              int[] arrayOfInt = XPopupUtils.getImageSize(param1File);
              if (arrayOfInt[0] > i || arrayOfInt[1] > k) {
                bitmap = XPopupUtils.getBitmap(param1File, i, k);
                snapshot.setImageBitmap(XPopupUtils.rotate(bitmap, j, arrayOfInt[0] / 2.0F, arrayOfInt[1] / 2.0F));
                return;
              } 
              Glide.with((View)snapshot).load((File)bitmap).apply((new RequestOptions()).override(arrayOfInt[0], arrayOfInt[1])).into((ImageView)snapshot);
            }
          });
    } else {
      ((RequestBuilder)Glide.with((View)snapshot).load(paramObject).override(-2147483648)).into((ImageView)snapshot);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopu\\util\SmartGlideImageLoader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */