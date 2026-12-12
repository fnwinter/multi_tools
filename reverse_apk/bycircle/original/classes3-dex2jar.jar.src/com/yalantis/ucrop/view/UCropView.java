package com.yalantis.ucrop.view;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.yalantis.ucrop.R;
import com.yalantis.ucrop.callback.CropBoundsChangeListener;
import com.yalantis.ucrop.callback.OverlayViewChangeListener;

public class UCropView extends FrameLayout {
  private GestureCropImageView mGestureCropImageView;
  
  private final OverlayView mViewOverlay;
  
  public UCropView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public UCropView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    LayoutInflater.from(paramContext).inflate(R.layout.ucrop_view, (ViewGroup)this, true);
    this.mGestureCropImageView = (GestureCropImageView)findViewById(R.id.image_view_crop);
    OverlayView overlayView = (OverlayView)findViewById(R.id.view_overlay);
    this.mViewOverlay = overlayView;
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.ucrop_UCropView);
    overlayView.processStyledAttributes(typedArray);
    this.mGestureCropImageView.processStyledAttributes(typedArray);
    typedArray.recycle();
    setListenersToViews();
  }
  
  private void setListenersToViews() {
    this.mGestureCropImageView.setCropBoundsChangeListener(new CropBoundsChangeListener() {
          final UCropView this$0;
          
          public void onCropAspectRatioChanged(float param1Float) {
            UCropView.this.mViewOverlay.setTargetAspectRatio(param1Float);
          }
        });
    this.mViewOverlay.setOverlayViewChangeListener(new OverlayViewChangeListener() {
          final UCropView this$0;
          
          public void onCropRectUpdated(RectF param1RectF) {
            UCropView.this.mGestureCropImageView.setCropRect(param1RectF);
          }
          
          public void postTranslate(float param1Float1, float param1Float2) {
            UCropView.this.mGestureCropImageView.postTranslate(param1Float1, param1Float2);
          }
        });
  }
  
  public GestureCropImageView getCropImageView() {
    return this.mGestureCropImageView;
  }
  
  public OverlayView getOverlayView() {
    return this.mViewOverlay;
  }
  
  public void resetCropImageView() {
    removeView((View)this.mGestureCropImageView);
    this.mGestureCropImageView = new GestureCropImageView(getContext());
    setListenersToViews();
    this.mGestureCropImageView.setCropRect(getOverlayView().getCropViewRect());
    addView((View)this.mGestureCropImageView, 0);
  }
  
  public boolean shouldDelayChildPressedState() {
    return false;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\view\UCropView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */