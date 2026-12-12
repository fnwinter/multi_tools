package com.google.android.material.timepicker;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.Bundle;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.TextView;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.core.view.AccessibilityDelegateCompat;
import androidx.core.view.ViewCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import com.google.android.material.R;
import com.google.android.material.resources.MaterialResources;
import java.util.Arrays;

class ClockFaceView extends RadialViewGroup implements ClockHandView.OnRotateListener {
  private static final float EPSILON = 0.001F;
  
  private static final int INITIAL_CAPACITY = 12;
  
  private static final String VALUE_PLACEHOLDER = "";
  
  private final int clockHandPadding;
  
  private final ClockHandView clockHandView;
  
  private final int clockSize;
  
  private float currentHandRotation;
  
  private final int[] gradientColors;
  
  private final float[] gradientPositions = new float[] { 0.0F, 0.9F, 1.0F };
  
  private final int minimumHeight;
  
  private final int minimumWidth;
  
  private final RectF scratch = new RectF();
  
  private final Rect scratchLineBounds = new Rect();
  
  private final ColorStateList textColor;
  
  private final SparseArray<TextView> textViewPool = new SparseArray();
  
  private final Rect textViewRect = new Rect();
  
  private final AccessibilityDelegateCompat valueAccessibilityDelegate;
  
  private String[] values;
  
  public ClockFaceView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public ClockFaceView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.materialClockStyle);
  }
  
  public ClockFaceView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.ClockFaceView, paramInt, R.style.Widget_MaterialComponents_TimePicker_Clock);
    Resources resources = getResources();
    ColorStateList colorStateList2 = MaterialResources.getColorStateList(paramContext, typedArray, R.styleable.ClockFaceView_clockNumberTextColor);
    this.textColor = colorStateList2;
    LayoutInflater.from(paramContext).inflate(R.layout.material_clockface_view, (ViewGroup)this, true);
    ClockHandView clockHandView = (ClockHandView)findViewById(R.id.material_clock_hand);
    this.clockHandView = clockHandView;
    this.clockHandPadding = resources.getDimensionPixelSize(R.dimen.material_clock_hand_padding);
    paramInt = colorStateList2.getDefaultColor();
    paramInt = colorStateList2.getColorForState(new int[] { 16842913 }, paramInt);
    this.gradientColors = new int[] { paramInt, paramInt, colorStateList2.getDefaultColor() };
    clockHandView.addOnRotateListener(this);
    paramInt = AppCompatResources.getColorStateList(paramContext, R.color.material_timepicker_clockface).getDefaultColor();
    ColorStateList colorStateList1 = MaterialResources.getColorStateList(paramContext, typedArray, R.styleable.ClockFaceView_clockFaceBackgroundColor);
    if (colorStateList1 != null)
      paramInt = colorStateList1.getDefaultColor(); 
    setBackgroundColor(paramInt);
    getViewTreeObserver().addOnPreDrawListener(new ViewTreeObserver.OnPreDrawListener() {
          final ClockFaceView this$0;
          
          public boolean onPreDraw() {
            if (!ClockFaceView.this.isShown())
              return true; 
            ClockFaceView.this.getViewTreeObserver().removeOnPreDrawListener(this);
            int i = ClockFaceView.this.getHeight() / 2;
            int k = ClockFaceView.this.clockHandView.getSelectorRadius();
            int j = ClockFaceView.this.clockHandPadding;
            ClockFaceView.this.setRadius(i - k - j);
            return true;
          }
        });
    setFocusable(false);
    typedArray.recycle();
    this.valueAccessibilityDelegate = new AccessibilityDelegateCompat() {
        final ClockFaceView this$0;
        
        public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
          super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
          int i = ((Integer)param1View.getTag(R.id.material_value_index)).intValue();
          if (i > 0)
            param1AccessibilityNodeInfoCompat.setTraversalAfter((View)ClockFaceView.this.textViewPool.get(i - 1)); 
          param1AccessibilityNodeInfoCompat.setCollectionItemInfo(AccessibilityNodeInfoCompat.CollectionItemInfoCompat.obtain(0, 1, i, 1, false, param1View.isSelected()));
          param1AccessibilityNodeInfoCompat.setClickable(true);
          param1AccessibilityNodeInfoCompat.addAction(AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_CLICK);
        }
        
        public boolean performAccessibilityAction(View param1View, int param1Int, Bundle param1Bundle) {
          if (param1Int == 16) {
            long l = SystemClock.uptimeMillis();
            param1View.getHitRect(ClockFaceView.this.textViewRect);
            float f1 = ClockFaceView.this.textViewRect.centerX();
            float f2 = ClockFaceView.this.textViewRect.centerY();
            ClockFaceView.this.clockHandView.onTouchEvent(MotionEvent.obtain(l, l, 0, f1, f2, 0));
            ClockFaceView.this.clockHandView.onTouchEvent(MotionEvent.obtain(l, l, 1, f1, f2, 0));
            return true;
          } 
          return super.performAccessibilityAction(param1View, param1Int, param1Bundle);
        }
      };
    String[] arrayOfString = new String[12];
    Arrays.fill((Object[])arrayOfString, "");
    setValues(arrayOfString, 0);
    this.minimumHeight = resources.getDimensionPixelSize(R.dimen.material_time_picker_minimum_screen_height);
    this.minimumWidth = resources.getDimensionPixelSize(R.dimen.material_time_picker_minimum_screen_width);
    this.clockSize = resources.getDimensionPixelSize(R.dimen.material_clock_size);
  }
  
  private void findIntersectingTextView() {
    RectF rectF = this.clockHandView.getCurrentSelectorBox();
    TextView textView = getSelectedTextView(rectF);
    for (byte b = 0; b < this.textViewPool.size(); b++) {
      TextView textView1 = (TextView)this.textViewPool.get(b);
      if (textView1 != null) {
        boolean bool;
        if (textView1 == textView) {
          bool = true;
        } else {
          bool = false;
        } 
        textView1.setSelected(bool);
        RadialGradient radialGradient = getGradientForTextView(rectF, textView1);
        textView1.getPaint().setShader((Shader)radialGradient);
        textView1.invalidate();
      } 
    } 
  }
  
  private RadialGradient getGradientForTextView(RectF paramRectF, TextView paramTextView) {
    paramTextView.getHitRect(this.textViewRect);
    this.scratch.set(this.textViewRect);
    paramTextView.getLineBounds(0, this.scratchLineBounds);
    this.scratch.inset(this.scratchLineBounds.left, this.scratchLineBounds.top);
    return !RectF.intersects(paramRectF, this.scratch) ? null : new RadialGradient(paramRectF.centerX() - this.scratch.left, paramRectF.centerY() - this.scratch.top, paramRectF.width() * 0.5F, this.gradientColors, this.gradientPositions, Shader.TileMode.CLAMP);
  }
  
  private TextView getSelectedTextView(RectF paramRectF) {
    float f = Float.MAX_VALUE;
    TextView textView = null;
    byte b = 0;
    while (b < this.textViewPool.size()) {
      float f1;
      TextView textView1 = (TextView)this.textViewPool.get(b);
      if (textView1 == null) {
        f1 = f;
      } else {
        textView1.getHitRect(this.textViewRect);
        this.scratch.set(this.textViewRect);
        this.scratch.union(paramRectF);
        float f2 = this.scratch.width() * this.scratch.height();
        f1 = f;
        if (f2 < f) {
          textView = textView1;
          f1 = f2;
        } 
      } 
      b++;
      f = f1;
    } 
    return textView;
  }
  
  private static float max3(float paramFloat1, float paramFloat2, float paramFloat3) {
    return Math.max(Math.max(paramFloat1, paramFloat2), paramFloat3);
  }
  
  private void updateTextViews(int paramInt) {
    LayoutInflater layoutInflater = LayoutInflater.from(getContext());
    int i = this.textViewPool.size();
    byte b = 0;
    boolean bool;
    for (bool = false; b < Math.max(this.values.length, i); bool = bool1) {
      boolean bool1;
      TextView textView = (TextView)this.textViewPool.get(b);
      if (b >= this.values.length) {
        removeView((View)textView);
        this.textViewPool.remove(b);
        bool1 = bool;
      } else {
        TextView textView1 = textView;
        if (textView == null) {
          textView1 = (TextView)layoutInflater.inflate(R.layout.material_clockface_textview, (ViewGroup)this, false);
          this.textViewPool.put(b, textView1);
          addView((View)textView1);
        } 
        textView1.setText(this.values[b]);
        textView1.setTag(R.id.material_value_index, Integer.valueOf(b));
        int j = b / 12 + 1;
        textView1.setTag(R.id.material_clock_level, Integer.valueOf(j));
        if (j > 1)
          bool = true; 
        ViewCompat.setAccessibilityDelegate((View)textView1, this.valueAccessibilityDelegate);
        textView1.setTextColor(this.textColor);
        bool1 = bool;
        if (paramInt != 0) {
          textView1.setContentDescription(getResources().getString(paramInt, new Object[] { this.values[b] }));
          bool1 = bool;
        } 
      } 
      b++;
    } 
    this.clockHandView.setMultiLevel(bool);
  }
  
  int getCurrentLevel() {
    return this.clockHandView.getCurrentLevel();
  }
  
  public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo paramAccessibilityNodeInfo) {
    super.onInitializeAccessibilityNodeInfo(paramAccessibilityNodeInfo);
    AccessibilityNodeInfoCompat.wrap(paramAccessibilityNodeInfo).setCollectionInfo(AccessibilityNodeInfoCompat.CollectionInfoCompat.obtain(1, this.values.length, false, 1));
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    findIntersectingTextView();
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
    float f2 = displayMetrics.heightPixels;
    float f1 = displayMetrics.widthPixels;
    paramInt2 = (int)(this.clockSize / max3(this.minimumHeight / f2, this.minimumWidth / f1, 1.0F));
    paramInt1 = View.MeasureSpec.makeMeasureSpec(paramInt2, 1073741824);
    setMeasuredDimension(paramInt2, paramInt2);
    super.onMeasure(paramInt1, paramInt1);
  }
  
  public void onRotate(float paramFloat, boolean paramBoolean) {
    if (Math.abs(this.currentHandRotation - paramFloat) > 0.001F) {
      this.currentHandRotation = paramFloat;
      findIntersectingTextView();
    } 
  }
  
  void setCurrentLevel(int paramInt) {
    this.clockHandView.setCurrentLevel(paramInt);
  }
  
  public void setHandRotation(float paramFloat) {
    this.clockHandView.setHandRotation(paramFloat);
    findIntersectingTextView();
  }
  
  public void setRadius(int paramInt) {
    if (paramInt != getRadius()) {
      super.setRadius(paramInt);
      this.clockHandView.setCircleRadius(getRadius());
    } 
  }
  
  public void setValues(String[] paramArrayOfString, int paramInt) {
    this.values = paramArrayOfString;
    updateTextViews(paramInt);
  }
  
  protected void updateLayoutParams() {
    super.updateLayoutParams();
    for (byte b = 0; b < this.textViewPool.size(); b++)
      ((TextView)this.textViewPool.get(b)).setVisibility(0); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\timepicker\ClockFaceView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */