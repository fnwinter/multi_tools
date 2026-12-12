package com.luck.picture.lib.photoview;

import android.content.Context;
import android.graphics.Matrix;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.util.AttributeSet;
import android.view.GestureDetector;
import android.view.View;
import android.widget.ImageView;
import androidx.appcompat.widget.AppCompatImageView;

public class PhotoView extends AppCompatImageView {
  private PhotoViewAttacher attacher;
  
  private ImageView.ScaleType pendingScaleType;
  
  public PhotoView(Context paramContext) {
    this(paramContext, null);
  }
  
  public PhotoView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public PhotoView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init();
  }
  
  private void init() {
    this.attacher = new PhotoViewAttacher((ImageView)this);
    super.setScaleType(ImageView.ScaleType.MATRIX);
    ImageView.ScaleType scaleType = this.pendingScaleType;
    if (scaleType != null) {
      setScaleType(scaleType);
      this.pendingScaleType = null;
    } 
  }
  
  public PhotoViewAttacher getAttacher() {
    return this.attacher;
  }
  
  public void getDisplayMatrix(Matrix paramMatrix) {
    this.attacher.getDisplayMatrix(paramMatrix);
  }
  
  public RectF getDisplayRect() {
    return this.attacher.getDisplayRect();
  }
  
  public Matrix getImageMatrix() {
    return this.attacher.getImageMatrix();
  }
  
  public float getMaximumScale() {
    return this.attacher.getMaximumScale();
  }
  
  public float getMediumScale() {
    return this.attacher.getMediumScale();
  }
  
  public float getMinimumScale() {
    return this.attacher.getMinimumScale();
  }
  
  public float getScale() {
    return this.attacher.getScale();
  }
  
  public ImageView.ScaleType getScaleType() {
    return this.attacher.getScaleType();
  }
  
  public void getSuppMatrix(Matrix paramMatrix) {
    this.attacher.getSuppMatrix(paramMatrix);
  }
  
  public boolean isZoomable() {
    return this.attacher.isZoomable();
  }
  
  public void setAllowParentInterceptOnEdge(boolean paramBoolean) {
    this.attacher.setAllowParentInterceptOnEdge(paramBoolean);
  }
  
  public boolean setDisplayMatrix(Matrix paramMatrix) {
    return this.attacher.setDisplayMatrix(paramMatrix);
  }
  
  protected boolean setFrame(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    boolean bool = super.setFrame(paramInt1, paramInt2, paramInt3, paramInt4);
    if (bool)
      this.attacher.update(); 
    return bool;
  }
  
  public void setImageDrawable(Drawable paramDrawable) {
    super.setImageDrawable(paramDrawable);
    PhotoViewAttacher photoViewAttacher = this.attacher;
    if (photoViewAttacher != null)
      photoViewAttacher.update(); 
  }
  
  public void setImageResource(int paramInt) {
    super.setImageResource(paramInt);
    PhotoViewAttacher photoViewAttacher = this.attacher;
    if (photoViewAttacher != null)
      photoViewAttacher.update(); 
  }
  
  public void setImageURI(Uri paramUri) {
    super.setImageURI(paramUri);
    PhotoViewAttacher photoViewAttacher = this.attacher;
    if (photoViewAttacher != null)
      photoViewAttacher.update(); 
  }
  
  public void setMaximumScale(float paramFloat) {
    this.attacher.setMaximumScale(paramFloat);
  }
  
  public void setMediumScale(float paramFloat) {
    this.attacher.setMediumScale(paramFloat);
  }
  
  public void setMinimumScale(float paramFloat) {
    this.attacher.setMinimumScale(paramFloat);
  }
  
  public void setOnClickListener(View.OnClickListener paramOnClickListener) {
    this.attacher.setOnClickListener(paramOnClickListener);
  }
  
  public void setOnDoubleTapListener(GestureDetector.OnDoubleTapListener paramOnDoubleTapListener) {
    this.attacher.setOnDoubleTapListener(paramOnDoubleTapListener);
  }
  
  public void setOnLongClickListener(View.OnLongClickListener paramOnLongClickListener) {
    this.attacher.setOnLongClickListener(paramOnLongClickListener);
  }
  
  public void setOnMatrixChangeListener(OnMatrixChangedListener paramOnMatrixChangedListener) {
    this.attacher.setOnMatrixChangeListener(paramOnMatrixChangedListener);
  }
  
  public void setOnOutsidePhotoTapListener(OnOutsidePhotoTapListener paramOnOutsidePhotoTapListener) {
    this.attacher.setOnOutsidePhotoTapListener(paramOnOutsidePhotoTapListener);
  }
  
  public void setOnPhotoTapListener(OnPhotoTapListener paramOnPhotoTapListener) {
    this.attacher.setOnPhotoTapListener(paramOnPhotoTapListener);
  }
  
  public void setOnScaleChangeListener(OnScaleChangedListener paramOnScaleChangedListener) {
    this.attacher.setOnScaleChangeListener(paramOnScaleChangedListener);
  }
  
  public void setOnSingleFlingListener(OnSingleFlingListener paramOnSingleFlingListener) {
    this.attacher.setOnSingleFlingListener(paramOnSingleFlingListener);
  }
  
  public void setOnViewDragListener(OnViewDragListener paramOnViewDragListener) {
    this.attacher.setOnViewDragListener(paramOnViewDragListener);
  }
  
  public void setOnViewTapListener(OnViewTapListener paramOnViewTapListener) {
    this.attacher.setOnViewTapListener(paramOnViewTapListener);
  }
  
  public void setRotationBy(float paramFloat) {
    this.attacher.setRotationBy(paramFloat);
  }
  
  public void setRotationTo(float paramFloat) {
    this.attacher.setRotationTo(paramFloat);
  }
  
  public void setScale(float paramFloat) {
    this.attacher.setScale(paramFloat);
  }
  
  public void setScale(float paramFloat1, float paramFloat2, float paramFloat3, boolean paramBoolean) {
    this.attacher.setScale(paramFloat1, paramFloat2, paramFloat3, paramBoolean);
  }
  
  public void setScale(float paramFloat, boolean paramBoolean) {
    this.attacher.setScale(paramFloat, paramBoolean);
  }
  
  public void setScaleLevels(float paramFloat1, float paramFloat2, float paramFloat3) {
    this.attacher.setScaleLevels(paramFloat1, paramFloat2, paramFloat3);
  }
  
  public void setScaleType(ImageView.ScaleType paramScaleType) {
    PhotoViewAttacher photoViewAttacher = this.attacher;
    if (photoViewAttacher == null) {
      this.pendingScaleType = paramScaleType;
    } else {
      photoViewAttacher.setScaleType(paramScaleType);
    } 
  }
  
  public boolean setSuppMatrix(Matrix paramMatrix) {
    return this.attacher.setDisplayMatrix(paramMatrix);
  }
  
  public void setZoomTransitionDuration(int paramInt) {
    this.attacher.setZoomTransitionDuration(paramInt);
  }
  
  public void setZoomable(boolean paramBoolean) {
    this.attacher.setZoomable(paramBoolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\photoview\PhotoView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */