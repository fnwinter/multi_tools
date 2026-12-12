package com.scwang.smart.refresh.header.material;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.ShapeDrawable;
import android.graphics.drawable.shapes.OvalShape;
import android.graphics.drawable.shapes.Shape;
import android.widget.ImageView;

public class CircleImageView extends ImageView {
  protected static final int FILL_SHADOW_COLOR = 1023410176;
  
  protected static final int KEY_SHADOW_COLOR = 503316480;
  
  protected static final int SHADOW_ELEVATION = 4;
  
  protected static final float SHADOW_RADIUS = 3.5F;
  
  protected static final float X_OFFSET = 0.0F;
  
  protected static final float Y_OFFSET = 1.75F;
  
  int mShadowRadius;
  
  public CircleImageView(Context paramContext, int paramInt) {
    super(paramContext);
    float f = (getResources().getDisplayMetrics()).density;
    this.mShadowRadius = (int)(3.5F * f);
    ShapeDrawable shapeDrawable = new ShapeDrawable((Shape)new OvalShape());
    setElevation(f * 4.0F);
    shapeDrawable.getPaint().setColor(paramInt);
    setBackground((Drawable)shapeDrawable);
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, paramInt2);
  }
  
  public void setBackgroundColor(int paramInt) {
    if (getBackground() instanceof ShapeDrawable)
      ((ShapeDrawable)getBackground()).getPaint().setColor(paramInt); 
  }
  
  private class OvalShadow extends OvalShape {
    private RadialGradient mRadialGradient;
    
    private Paint mShadowPaint = new Paint();
    
    final CircleImageView this$0;
    
    OvalShadow(int param1Int) {
      CircleImageView.this.mShadowRadius = param1Int;
      updateRadialGradient((int)rect().width());
    }
    
    private void updateRadialGradient(int param1Int) {
      float f2 = param1Int / 2.0F;
      float f1 = CircleImageView.this.mShadowRadius;
      Shader.TileMode tileMode = Shader.TileMode.CLAMP;
      RadialGradient radialGradient = new RadialGradient(f2, f2, f1, new int[] { 1023410176, 0 }, null, tileMode);
      this.mRadialGradient = radialGradient;
      this.mShadowPaint.setShader((Shader)radialGradient);
    }
    
    public void draw(Canvas param1Canvas, Paint param1Paint) {
      CircleImageView circleImageView = CircleImageView.this;
      int j = circleImageView.getWidth();
      int i = circleImageView.getHeight();
      float f2 = j / 2.0F;
      float f1 = i / 2.0F;
      param1Canvas.drawCircle(f2, f1, f2, this.mShadowPaint);
      param1Canvas.drawCircle(f2, f1, f2 - CircleImageView.this.mShadowRadius, param1Paint);
    }
    
    protected void onResize(float param1Float1, float param1Float2) {
      super.onResize(param1Float1, param1Float2);
      updateRadialGradient((int)param1Float1);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\header\material\CircleImageView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */