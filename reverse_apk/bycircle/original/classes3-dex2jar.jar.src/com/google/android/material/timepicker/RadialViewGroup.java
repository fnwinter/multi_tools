package com.google.android.material.timepicker;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.constraintlayout.widget.ConstraintSet;
import com.google.android.material.R;
import com.google.android.material.shape.CornerSize;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.RelativeCornerSize;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

class RadialViewGroup extends ConstraintLayout {
  static final int LEVEL_1 = 1;
  
  static final int LEVEL_2 = 2;
  
  static final float LEVEL_RADIUS_RATIO = 0.66F;
  
  private static final String SKIP_TAG = "skip";
  
  private MaterialShapeDrawable background;
  
  private int radius;
  
  private final Runnable updateLayoutParametersRunnable;
  
  public RadialViewGroup(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public RadialViewGroup(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public RadialViewGroup(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    LayoutInflater.from(paramContext).inflate(R.layout.material_radial_view_group, (ViewGroup)this);
    setBackground(createBackground());
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.RadialViewGroup, paramInt, 0);
    this.radius = typedArray.getDimensionPixelSize(R.styleable.RadialViewGroup_materialCircleRadius, 0);
    this.updateLayoutParametersRunnable = new RadialViewGroup$$ExternalSyntheticLambda0(this);
    typedArray.recycle();
  }
  
  private void addConstraints(List<View> paramList, ConstraintSet paramConstraintSet, int paramInt) {
    Iterator<View> iterator = paramList.iterator();
    float f;
    for (f = 0.0F; iterator.hasNext(); f += 360.0F / paramList.size())
      paramConstraintSet.constrainCircle(((View)iterator.next()).getId(), R.id.circle_center, paramInt, f); 
  }
  
  private Drawable createBackground() {
    MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable();
    this.background = materialShapeDrawable;
    materialShapeDrawable.setCornerSize((CornerSize)new RelativeCornerSize(0.5F));
    this.background.setFillColor(ColorStateList.valueOf(-1));
    return (Drawable)this.background;
  }
  
  private static boolean shouldSkipView(View paramView) {
    return "skip".equals(paramView.getTag());
  }
  
  private void updateLayoutParamsAsync() {
    Handler handler = getHandler();
    if (handler != null) {
      handler.removeCallbacks(this.updateLayoutParametersRunnable);
      handler.post(this.updateLayoutParametersRunnable);
    } 
  }
  
  public void addView(View paramView, int paramInt, ViewGroup.LayoutParams paramLayoutParams) {
    super.addView(paramView, paramInt, paramLayoutParams);
    if (paramView.getId() == -1)
      paramView.setId(View.generateViewId()); 
    updateLayoutParamsAsync();
  }
  
  int getLeveledRadius(int paramInt) {
    if (paramInt == 2) {
      paramInt = Math.round(this.radius * 0.66F);
    } else {
      paramInt = this.radius;
    } 
    return paramInt;
  }
  
  public int getRadius() {
    return this.radius;
  }
  
  protected void onFinishInflate() {
    super.onFinishInflate();
    updateLayoutParams();
  }
  
  public void onViewRemoved(View paramView) {
    super.onViewRemoved(paramView);
    updateLayoutParamsAsync();
  }
  
  public void setBackgroundColor(int paramInt) {
    this.background.setFillColor(ColorStateList.valueOf(paramInt));
  }
  
  public void setRadius(int paramInt) {
    this.radius = paramInt;
    updateLayoutParams();
  }
  
  protected void updateLayoutParams() {
    ConstraintSet constraintSet = new ConstraintSet();
    constraintSet.clone(this);
    HashMap<Object, Object> hashMap = new HashMap<>();
    for (byte b = 0; b < getChildCount(); b++) {
      View view = getChildAt(b);
      if (view.getId() != R.id.circle_center && !shouldSkipView(view)) {
        Integer integer2 = (Integer)view.getTag(R.id.material_clock_level);
        Integer integer1 = integer2;
        if (integer2 == null)
          integer1 = Integer.valueOf(1); 
        if (!hashMap.containsKey(integer1))
          hashMap.put(integer1, new ArrayList()); 
        ((List<View>)hashMap.get(integer1)).add(view);
      } 
    } 
    for (Map.Entry<Object, Object> entry : hashMap.entrySet())
      addConstraints((List<View>)entry.getValue(), constraintSet, getLeveledRadius(((Integer)entry.getKey()).intValue())); 
    constraintSet.applyTo(this);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\timepicker\RadialViewGroup.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */