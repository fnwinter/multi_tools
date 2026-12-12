package com.previewlibrary.wight;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.PropertyValuesHolder;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.widget.ImageView;
import com.previewlibrary.R;
import com.previewlibrary.view.ImageUtils;
import uk.co.senab2.photoview2.PhotoView;

public class SmoothImageView extends PhotoView {
  private static boolean ISFUll = false;
  
  private static boolean ISSCALE = false;
  
  private static final int MIN_TRANS_DEST = 5;
  
  private static int TRANSFORM_DURATION = 400;
  
  private float MAX_TRANS_SCALE = 0.5F;
  
  private int alpha = 0;
  
  private OnAlphaChangeListener alphaChangeListener;
  
  private Transform animTransform;
  
  ValueAnimator animator;
  
  private int bitmapHeight;
  
  private int bitmapWidth;
  
  private int downX;
  
  private int downY;
  
  private Transform endTransform;
  
  private boolean isDownPhoto = false;
  
  private boolean isDrag;
  
  private boolean isMoved = false;
  
  private Paint mPaint;
  
  private Status mStatus = Status.STATE_NORMAL;
  
  private Transform markTransform;
  
  private Matrix matrix;
  
  private onTransformListener onTransformListener;
  
  private Transform startTransform;
  
  private Rect thumbRect;
  
  private OnTransformOutListener transformOutListener;
  
  private boolean transformStart;
  
  public SmoothImageView(Context paramContext) {
    super(paramContext);
    initSmoothImageView();
  }
  
  public SmoothImageView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    initSmoothImageView();
  }
  
  private boolean actionCancel() {
    if (moveScale() <= this.MAX_TRANS_SCALE) {
      moveToOldPosition();
    } else {
      changeTransform();
      setTag(R.id.item_image_key, Boolean.valueOf(true));
      OnTransformOutListener onTransformOutListener = this.transformOutListener;
      if (onTransformOutListener != null)
        onTransformOutListener.onTransformOut(); 
    } 
    return true;
  }
  
  private void actionDown(MotionEvent paramMotionEvent) {
    this.downX = (int)paramMotionEvent.getX();
    this.downY = (int)paramMotionEvent.getY();
    if (this.markTransform == null)
      initTransform(); 
    this.isDownPhoto = false;
    Transform transform = this.markTransform;
    if (transform != null) {
      int k = (int)transform.top;
      int j = (int)(this.markTransform.height + this.markTransform.top);
      int i = this.downY;
      if (i >= k && j >= i)
        this.isDownPhoto = true; 
    } 
    this.isMoved = false;
  }
  
  private boolean actionMove(MotionEvent paramMotionEvent) {
    OnAlphaChangeListener onAlphaChangeListener;
    if (!this.isDownPhoto && paramMotionEvent.getPointerCount() == 1)
      return super.dispatchTouchEvent(paramMotionEvent); 
    int j = (int)paramMotionEvent.getX();
    int i = (int)paramMotionEvent.getY();
    j -= this.downX;
    i -= this.downY;
    if (!this.isMoved && (Math.abs(j) > Math.abs(i) || Math.abs(i) < 5))
      return super.dispatchTouchEvent(paramMotionEvent); 
    if (this.isDrag)
      return super.dispatchTouchEvent(paramMotionEvent); 
    if (paramMotionEvent.getPointerCount() == 1) {
      this.mStatus = Status.STATE_MOVE;
      offsetLeftAndRight(j);
      offsetTopAndBottom(i);
      float f1 = moveScale();
      float f2 = 1.0F - 0.1F * f1;
      setScaleY(f2);
      setScaleX(f2);
      this.isMoved = true;
      this.alpha = (int)((1.0F - f1 * 0.5F) * 255.0F);
      invalidate();
      if (this.alpha < 0)
        this.alpha = 0; 
      onAlphaChangeListener = this.alphaChangeListener;
      if (onAlphaChangeListener != null)
        onAlphaChangeListener.onAlphaChange(this.alpha); 
      return true;
    } 
    return super.dispatchTouchEvent((MotionEvent)onAlphaChangeListener);
  }
  
  private void changeTransform() {
    Transform transform = this.markTransform;
    if (transform != null) {
      transform = transform.clone();
      this.markTransform.top += getTop();
      this.markTransform.left += getLeft();
      transform.alpha = this.alpha;
      this.markTransform.scale -= (1.0F - getScaleX()) * this.markTransform.scale;
      this.animTransform = transform.clone();
      this.endTransform = transform.clone();
    } 
  }
  
  public static int getDuration() {
    return TRANSFORM_DURATION;
  }
  
  private void initSmoothImageView() {
    Paint paint = new Paint();
    this.mPaint = paint;
    paint.setStyle(Paint.Style.FILL);
    this.mPaint.setColor(-16777216);
    this.matrix = new Matrix();
    setScaleType(ImageView.ScaleType.FIT_CENTER);
  }
  
  private void initTransform() {
    if (getDrawable() == null)
      return; 
    if (this.startTransform != null && this.endTransform != null && this.animTransform != null)
      return; 
    if (getWidth() != 0 && getHeight() != 0) {
      if (getDrawable() instanceof BitmapDrawable) {
        Bitmap bitmap = ((BitmapDrawable)getDrawable()).getBitmap();
        this.bitmapWidth = bitmap.getWidth();
        this.bitmapHeight = bitmap.getHeight();
      } else if (getDrawable() instanceof ColorDrawable) {
        ColorDrawable colorDrawable = (ColorDrawable)getDrawable();
        this.bitmapWidth = colorDrawable.getIntrinsicWidth();
        this.bitmapHeight = colorDrawable.getIntrinsicHeight();
      } else {
        Bitmap bitmap = Bitmap.createBitmap(getDrawable().getIntrinsicWidth(), getDrawable().getIntrinsicHeight(), Bitmap.Config.RGB_565);
        this.bitmapWidth = bitmap.getWidth();
        this.bitmapHeight = bitmap.getHeight();
      } 
      Transform transform = new Transform();
      this.startTransform = transform;
      transform.alpha = 0;
      if (this.thumbRect == null)
        this.thumbRect = new Rect(); 
      this.startTransform.left = this.thumbRect.left;
      if (ISFUll) {
        this.startTransform.top = this.thumbRect.top;
      } else {
        this.startTransform.top = (this.thumbRect.top - ImageUtils.getStatusBarHeight(getContext().getApplicationContext()));
      } 
      this.startTransform.width = this.thumbRect.width();
      this.startTransform.height = this.thumbRect.height();
      float f1 = this.thumbRect.width() / this.bitmapWidth;
      float f2 = this.thumbRect.height() / this.bitmapHeight;
      transform = this.startTransform;
      if (f1 <= f2)
        f1 = f2; 
      transform.scale = f1;
      f2 = getWidth() / this.bitmapWidth;
      f1 = getHeight() / this.bitmapHeight;
      transform = new Transform();
      this.endTransform = transform;
      if (f2 < f1)
        f1 = f2; 
      transform.scale = f1;
      this.endTransform.alpha = 255;
      int j = (int)(this.endTransform.scale * this.bitmapWidth);
      int i = (int)(this.endTransform.scale * this.bitmapHeight);
      this.endTransform.left = ((getWidth() - j) / 2);
      this.endTransform.top = ((getHeight() - i) / 2);
      this.endTransform.width = j;
      this.endTransform.height = i;
      if (this.mStatus == Status.STATE_IN) {
        this.animTransform = this.startTransform.clone();
      } else if (this.mStatus == Status.STATE_OUT) {
        this.animTransform = this.endTransform.clone();
      } 
      this.markTransform = this.endTransform;
    } 
  }
  
  private float moveScale() {
    if (this.markTransform == null)
      initTransform(); 
    return Math.abs(getTop() / this.markTransform.height);
  }
  
  private void moveToOldPosition() {
    ValueAnimator valueAnimator2 = ValueAnimator.ofInt(new int[] { getTop(), 0 });
    valueAnimator2.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          int startValue = 0;
          
          final SmoothImageView this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            int j = ((Integer)param1ValueAnimator.getAnimatedValue()).intValue();
            int i = this.startValue;
            if (i != 0)
              SmoothImageView.this.offsetTopAndBottom(j - i); 
            this.startValue = j;
          }
        });
    ValueAnimator valueAnimator3 = ValueAnimator.ofInt(new int[] { getLeft(), 0 });
    valueAnimator3.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          int startValue = 0;
          
          final SmoothImageView this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            int i = ((Integer)param1ValueAnimator.getAnimatedValue()).intValue();
            int j = this.startValue;
            if (j != 0)
              SmoothImageView.this.offsetLeftAndRight(i - j); 
            this.startValue = i;
          }
        });
    ValueAnimator valueAnimator4 = ValueAnimator.ofInt(new int[] { this.alpha, 255 });
    valueAnimator4.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final SmoothImageView this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            if (SmoothImageView.this.alphaChangeListener != null)
              SmoothImageView.this.alphaChangeListener.onAlphaChange(((Integer)param1ValueAnimator.getAnimatedValue()).intValue()); 
          }
        });
    ValueAnimator valueAnimator1 = ValueAnimator.ofFloat(new float[] { getScaleX(), 1.0F });
    valueAnimator1.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final SmoothImageView this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            float f = ((Float)param1ValueAnimator.getAnimatedValue()).floatValue();
            SmoothImageView.this.setScaleX(f);
            SmoothImageView.this.setScaleY(f);
          }
        });
    AnimatorSet animatorSet = new AnimatorSet();
    animatorSet.setDuration(TRANSFORM_DURATION);
    animatorSet.setInterpolator((TimeInterpolator)new AccelerateDecelerateInterpolator());
    animatorSet.playTogether(new Animator[] { (Animator)valueAnimator2, (Animator)valueAnimator3, (Animator)valueAnimator1, (Animator)valueAnimator4 });
    animatorSet.start();
  }
  
  public static void setDuration(int paramInt) {
    TRANSFORM_DURATION = paramInt;
  }
  
  public static void setFullscreen(boolean paramBoolean) {
    ISFUll = paramBoolean;
  }
  
  public static void setIsScale(boolean paramBoolean) {
    ISSCALE = paramBoolean;
  }
  
  private void startTransform() {
    this.transformStart = false;
    if (this.animTransform == null)
      return; 
    ValueAnimator valueAnimator = new ValueAnimator();
    this.animator = valueAnimator;
    valueAnimator.setDuration(TRANSFORM_DURATION);
    this.animator.setInterpolator((TimeInterpolator)new AccelerateDecelerateInterpolator());
    if (this.mStatus == Status.STATE_IN) {
      PropertyValuesHolder propertyValuesHolder1 = PropertyValuesHolder.ofFloat("animScale", new float[] { this.startTransform.scale, this.endTransform.scale });
      PropertyValuesHolder propertyValuesHolder3 = PropertyValuesHolder.ofInt("animAlpha", new int[] { this.startTransform.alpha, this.endTransform.alpha });
      PropertyValuesHolder propertyValuesHolder2 = PropertyValuesHolder.ofFloat("animLeft", new float[] { this.startTransform.left, this.endTransform.left });
      PropertyValuesHolder propertyValuesHolder6 = PropertyValuesHolder.ofFloat("animTop", new float[] { this.startTransform.top, this.endTransform.top });
      PropertyValuesHolder propertyValuesHolder5 = PropertyValuesHolder.ofFloat("animWidth", new float[] { this.startTransform.width, this.endTransform.width });
      PropertyValuesHolder propertyValuesHolder4 = PropertyValuesHolder.ofFloat("animHeight", new float[] { this.startTransform.height, this.endTransform.height });
      this.animator.setValues(new PropertyValuesHolder[] { propertyValuesHolder1, propertyValuesHolder3, propertyValuesHolder2, propertyValuesHolder6, propertyValuesHolder5, propertyValuesHolder4 });
    } else if (this.mStatus == Status.STATE_OUT) {
      PropertyValuesHolder propertyValuesHolder1 = PropertyValuesHolder.ofFloat("animScale", new float[] { this.endTransform.scale, this.startTransform.scale });
      PropertyValuesHolder propertyValuesHolder4 = PropertyValuesHolder.ofInt("animAlpha", new int[] { this.endTransform.alpha, this.startTransform.alpha });
      PropertyValuesHolder propertyValuesHolder6 = PropertyValuesHolder.ofFloat("animLeft", new float[] { this.endTransform.left, this.startTransform.left });
      PropertyValuesHolder propertyValuesHolder3 = PropertyValuesHolder.ofFloat("animTop", new float[] { this.endTransform.top, this.startTransform.top });
      PropertyValuesHolder propertyValuesHolder2 = PropertyValuesHolder.ofFloat("animWidth", new float[] { this.endTransform.width, this.startTransform.width });
      PropertyValuesHolder propertyValuesHolder5 = PropertyValuesHolder.ofFloat("animHeight", new float[] { this.endTransform.height, this.startTransform.height });
      this.animator.setValues(new PropertyValuesHolder[] { propertyValuesHolder1, propertyValuesHolder4, propertyValuesHolder6, propertyValuesHolder3, propertyValuesHolder2, propertyValuesHolder5 });
    } 
    this.animator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final SmoothImageView this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            SmoothImageView.this.animTransform.alpha = ((Integer)param1ValueAnimator.getAnimatedValue("animAlpha")).intValue();
            SmoothImageView.this.animTransform.scale = ((Float)param1ValueAnimator.getAnimatedValue("animScale")).floatValue();
            SmoothImageView.this.animTransform.left = ((Float)param1ValueAnimator.getAnimatedValue("animLeft")).floatValue();
            SmoothImageView.this.animTransform.top = ((Float)param1ValueAnimator.getAnimatedValue("animTop")).floatValue();
            SmoothImageView.this.animTransform.width = ((Float)param1ValueAnimator.getAnimatedValue("animWidth")).floatValue();
            SmoothImageView.this.animTransform.height = ((Float)param1ValueAnimator.getAnimatedValue("animHeight")).floatValue();
            SmoothImageView.this.invalidate();
          }
        });
    this.animator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final SmoothImageView this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            if (SmoothImageView.this.onTransformListener != null)
              SmoothImageView.this.onTransformListener.onTransformCompleted(SmoothImageView.this.mStatus); 
            if (SmoothImageView.this.mStatus == SmoothImageView.Status.STATE_IN)
              SmoothImageView.access$302(SmoothImageView.this, SmoothImageView.Status.STATE_NORMAL); 
          }
          
          public void onAnimationStart(Animator param1Animator) {
            if (SmoothImageView.this.getTag(R.id.item_image_key) != null) {
              SmoothImageView.this.setTag(R.id.item_image_key, null);
              SmoothImageView.this.setOnLongClickListener(null);
            } 
          }
        });
    this.animator.start();
  }
  
  public boolean checkMinScale() {
    if (getScale() != 1.0F) {
      setScale(1.0F, true);
      return false;
    } 
    return true;
  }
  
  public boolean dispatchTouchEvent(MotionEvent paramMotionEvent) {
    int i = paramMotionEvent.getAction();
    if (ISSCALE) {
      if (getScale() == 1.0F) {
        if (i != 0) {
          if (i != 1)
            if (i != 2) {
              if (i != 3)
                return super.dispatchTouchEvent(paramMotionEvent); 
            } else {
              return actionMove(paramMotionEvent);
            }  
          if (this.isMoved)
            return actionCancel(); 
        } else {
          actionDown(paramMotionEvent);
        } 
        return super.dispatchTouchEvent(paramMotionEvent);
      } 
      return ((i == 1 || i == 3) && this.isMoved) ? actionCancel() : super.dispatchTouchEvent(paramMotionEvent);
    } 
    if (i != 0) {
      if (i != 1)
        if (i != 2) {
          if (i != 3)
            return super.dispatchTouchEvent(paramMotionEvent); 
        } else {
          return actionMove(paramMotionEvent);
        }  
      if (this.isMoved)
        return actionCancel(); 
    } else {
      actionDown(paramMotionEvent);
    } 
    return super.dispatchTouchEvent(paramMotionEvent);
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
    this.bitmapWidth = 0;
    this.bitmapHeight = 0;
    this.thumbRect = null;
    ISFUll = false;
    ValueAnimator valueAnimator = this.animator;
    if (valueAnimator != null) {
      valueAnimator.cancel();
      this.animator.clone();
      this.animator = null;
    } 
  }
  
  protected void onDraw(Canvas paramCanvas) {
    if (getDrawable() == null)
      return; 
    if (this.mStatus == Status.STATE_OUT || this.mStatus == Status.STATE_IN) {
      if (this.startTransform == null || this.endTransform == null || this.animTransform == null)
        initTransform(); 
      Transform transform = this.animTransform;
      if (transform == null) {
        super.onDraw(paramCanvas);
        return;
      } 
      this.mPaint.setAlpha(transform.alpha);
      paramCanvas.drawPaint(this.mPaint);
      int i = paramCanvas.getSaveCount();
      this.matrix.setScale(this.animTransform.scale, this.animTransform.scale);
      float f2 = -(this.bitmapWidth * this.animTransform.scale - this.animTransform.width) / 2.0F;
      float f1 = -(this.bitmapHeight * this.animTransform.scale - this.animTransform.height) / 2.0F;
      this.matrix.postTranslate(f2, f1);
      paramCanvas.translate(this.animTransform.left, this.animTransform.top);
      paramCanvas.clipRect(0.0F, 0.0F, this.animTransform.width, this.animTransform.height);
      paramCanvas.concat(this.matrix);
      getDrawable().draw(paramCanvas);
      paramCanvas.restoreToCount(i);
      if (this.transformStart)
        startTransform(); 
      return;
    } 
    if (this.mStatus == Status.STATE_MOVE) {
      this.mPaint.setAlpha(0);
      paramCanvas.drawPaint(this.mPaint);
      super.onDraw(paramCanvas);
    } else {
      this.mPaint.setAlpha(255);
      paramCanvas.drawPaint(this.mPaint);
      super.onDraw(paramCanvas);
    } 
  }
  
  public void setAlphaChangeListener(OnAlphaChangeListener paramOnAlphaChangeListener) {
    this.alphaChangeListener = paramOnAlphaChangeListener;
  }
  
  public void setDrag(boolean paramBoolean, float paramFloat) {
    this.isDrag = paramBoolean;
    this.MAX_TRANS_SCALE = paramFloat;
  }
  
  public void setOnTransformListener(onTransformListener paramonTransformListener) {
    this.onTransformListener = paramonTransformListener;
  }
  
  public void setThumbRect(Rect paramRect) {
    this.thumbRect = paramRect;
  }
  
  public void setTransformOutListener(OnTransformOutListener paramOnTransformOutListener) {
    this.transformOutListener = paramOnTransformOutListener;
  }
  
  public void transformIn(onTransformListener paramonTransformListener) {
    setOnTransformListener(paramonTransformListener);
    this.transformStart = true;
    this.mStatus = Status.STATE_IN;
    invalidate();
  }
  
  public void transformOut(onTransformListener paramonTransformListener) {
    if (getTop() != 0)
      offsetTopAndBottom(-getTop()); 
    if (getLeft() != 0)
      offsetLeftAndRight(-getLeft()); 
    if (getScaleX() != 1.0F) {
      setScaleX(1.0F);
      setScaleY(1.0F);
    } 
    setOnTransformListener(paramonTransformListener);
    this.transformStart = true;
    this.mStatus = Status.STATE_OUT;
    invalidate();
  }
  
  public static interface OnAlphaChangeListener {
    void onAlphaChange(int param1Int);
  }
  
  public static interface OnTransformOutListener {
    void onTransformOut();
  }
  
  public enum Status {
    STATE_IN, STATE_MOVE, STATE_NORMAL, STATE_OUT;
    
    private static final Status[] $VALUES;
    
    static {
      Status status4 = new Status("STATE_NORMAL", 0);
      STATE_NORMAL = status4;
      Status status2 = new Status("STATE_IN", 1);
      STATE_IN = status2;
      Status status3 = new Status("STATE_OUT", 2);
      STATE_OUT = status3;
      Status status1 = new Status("STATE_MOVE", 3);
      STATE_MOVE = status1;
      $VALUES = new Status[] { status4, status2, status3, status1 };
    }
  }
  
  private class Transform implements Cloneable {
    int alpha;
    
    float height;
    
    float left;
    
    float scale;
    
    final SmoothImageView this$0;
    
    float top;
    
    float width;
    
    private Transform() {}
    
    public Transform clone() {
      try {
        Transform transform = (Transform)super.clone();
      } catch (CloneNotSupportedException cloneNotSupportedException) {
        cloneNotSupportedException.printStackTrace();
        cloneNotSupportedException = null;
      } 
      return (Transform)cloneNotSupportedException;
    }
  }
  
  public static interface onTransformListener {
    void onTransformCompleted(SmoothImageView.Status param1Status);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\previewlibrary\wight\SmoothImageView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */