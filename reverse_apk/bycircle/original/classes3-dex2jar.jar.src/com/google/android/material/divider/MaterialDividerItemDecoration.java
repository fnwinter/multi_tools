package com.google.android.material.divider;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.ShapeDrawable;
import android.util.AttributeSet;
import android.view.View;
import androidx.core.content.ContextCompat;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.R;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.resources.MaterialResources;

public class MaterialDividerItemDecoration extends RecyclerView.ItemDecoration {
  private static final int DEF_STYLE_RES = R.style.Widget_MaterialComponents_MaterialDivider;
  
  public static final int HORIZONTAL = 0;
  
  public static final int VERTICAL = 1;
  
  private int color;
  
  private Drawable dividerDrawable;
  
  private int insetEnd;
  
  private int insetStart;
  
  private boolean lastItemDecorated;
  
  private int orientation;
  
  private final Rect tempRect = new Rect();
  
  private int thickness;
  
  public MaterialDividerItemDecoration(Context paramContext, int paramInt) {
    this(paramContext, null, paramInt);
  }
  
  public MaterialDividerItemDecoration(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    this(paramContext, paramAttributeSet, R.attr.materialDividerStyle, paramInt);
  }
  
  public MaterialDividerItemDecoration(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(paramContext, paramAttributeSet, R.styleable.MaterialDivider, paramInt1, DEF_STYLE_RES, new int[0]);
    this.color = MaterialResources.getColorStateList(paramContext, typedArray, R.styleable.MaterialDivider_dividerColor).getDefaultColor();
    this.thickness = typedArray.getDimensionPixelSize(R.styleable.MaterialDivider_dividerThickness, paramContext.getResources().getDimensionPixelSize(R.dimen.material_divider_thickness));
    this.insetStart = typedArray.getDimensionPixelOffset(R.styleable.MaterialDivider_dividerInsetStart, 0);
    this.insetEnd = typedArray.getDimensionPixelOffset(R.styleable.MaterialDivider_dividerInsetEnd, 0);
    this.lastItemDecorated = typedArray.getBoolean(R.styleable.MaterialDivider_lastItemDecorated, true);
    typedArray.recycle();
    this.dividerDrawable = (Drawable)new ShapeDrawable();
    setDividerColor(this.color);
    setOrientation(paramInt2);
  }
  
  private void drawForHorizontalOrientation(Canvas paramCanvas, RecyclerView paramRecyclerView) {
    byte b1;
    int i;
    paramCanvas.save();
    boolean bool = paramRecyclerView.getClipToPadding();
    byte b2 = 0;
    if (bool) {
      b1 = paramRecyclerView.getPaddingTop();
      i = paramRecyclerView.getHeight() - paramRecyclerView.getPaddingBottom();
      paramCanvas.clipRect(paramRecyclerView.getPaddingLeft(), b1, paramRecyclerView.getWidth() - paramRecyclerView.getPaddingRight(), i);
    } else {
      i = paramRecyclerView.getHeight();
      b1 = 0;
    } 
    int k = this.insetStart;
    int m = this.insetEnd;
    bool = ViewUtils.isLayoutRtl((View)paramRecyclerView);
    int j = paramRecyclerView.getChildCount();
    while (b2 < j) {
      View view = paramRecyclerView.getChildAt(b2);
      if (shouldDrawDivider(paramRecyclerView, view)) {
        int i1;
        paramRecyclerView.getLayoutManager().getDecoratedBoundsWithMargins(view, this.tempRect);
        int n = Math.round(view.getTranslationX());
        if (bool) {
          n = this.tempRect.left + n;
          i1 = this.thickness + n;
        } else {
          i1 = n + this.tempRect.right;
          n = i1 - this.thickness;
        } 
        this.dividerDrawable.setBounds(n, b1 + k, i1, i - m);
        n = Math.round(view.getAlpha() * 255.0F);
        this.dividerDrawable.setAlpha(n);
        this.dividerDrawable.draw(paramCanvas);
      } 
      b2++;
    } 
    paramCanvas.restore();
  }
  
  private void drawForVerticalOrientation(Canvas paramCanvas, RecyclerView paramRecyclerView) {
    byte b1;
    int i;
    int j;
    int k;
    paramCanvas.save();
    boolean bool = paramRecyclerView.getClipToPadding();
    byte b2 = 0;
    if (bool) {
      b1 = paramRecyclerView.getPaddingLeft();
      i = paramRecyclerView.getWidth() - paramRecyclerView.getPaddingRight();
      paramCanvas.clipRect(b1, paramRecyclerView.getPaddingTop(), i, paramRecyclerView.getHeight() - paramRecyclerView.getPaddingBottom());
    } else {
      i = paramRecyclerView.getWidth();
      b1 = 0;
    } 
    bool = ViewUtils.isLayoutRtl((View)paramRecyclerView);
    if (bool) {
      j = this.insetEnd;
    } else {
      j = this.insetStart;
    } 
    if (bool) {
      k = this.insetStart;
    } else {
      k = this.insetEnd;
    } 
    int m = paramRecyclerView.getChildCount();
    while (b2 < m) {
      View view = paramRecyclerView.getChildAt(b2);
      if (shouldDrawDivider(paramRecyclerView, view)) {
        paramRecyclerView.getLayoutManager().getDecoratedBoundsWithMargins(view, this.tempRect);
        int n = this.tempRect.bottom + Math.round(view.getTranslationY());
        int i1 = this.thickness;
        this.dividerDrawable.setBounds(b1 + j, n - i1, i - k, n);
        n = Math.round(view.getAlpha() * 255.0F);
        this.dividerDrawable.setAlpha(n);
        this.dividerDrawable.draw(paramCanvas);
      } 
      b2++;
    } 
    paramCanvas.restore();
  }
  
  private boolean shouldDrawDivider(RecyclerView paramRecyclerView, View paramView) {
    // Byte code:
    //   0: aload_1
    //   1: aload_2
    //   2: invokevirtual getChildAdapterPosition : (Landroid/view/View;)I
    //   5: istore #4
    //   7: aload_1
    //   8: invokevirtual getAdapter : ()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    //   11: astore_1
    //   12: iconst_0
    //   13: istore #6
    //   15: aload_1
    //   16: ifnull -> 35
    //   19: iload #4
    //   21: aload_1
    //   22: invokevirtual getItemCount : ()I
    //   25: iconst_1
    //   26: isub
    //   27: if_icmpne -> 35
    //   30: iconst_1
    //   31: istore_3
    //   32: goto -> 37
    //   35: iconst_0
    //   36: istore_3
    //   37: iload #6
    //   39: istore #5
    //   41: iload #4
    //   43: iconst_m1
    //   44: if_icmpeq -> 79
    //   47: iload_3
    //   48: ifeq -> 62
    //   51: iload #6
    //   53: istore #5
    //   55: aload_0
    //   56: getfield lastItemDecorated : Z
    //   59: ifeq -> 79
    //   62: iload #6
    //   64: istore #5
    //   66: aload_0
    //   67: iload #4
    //   69: aload_1
    //   70: invokevirtual shouldDrawDivider : (ILandroidx/recyclerview/widget/RecyclerView$Adapter;)Z
    //   73: ifeq -> 79
    //   76: iconst_1
    //   77: istore #5
    //   79: iload #5
    //   81: ireturn
  }
  
  public int getDividerColor() {
    return this.color;
  }
  
  public int getDividerInsetEnd() {
    return this.insetEnd;
  }
  
  public int getDividerInsetStart() {
    return this.insetStart;
  }
  
  public int getDividerThickness() {
    return this.thickness;
  }
  
  public void getItemOffsets(Rect paramRect, View paramView, RecyclerView paramRecyclerView, RecyclerView.State paramState) {
    paramRect.set(0, 0, 0, 0);
    if (shouldDrawDivider(paramRecyclerView, paramView))
      if (this.orientation == 1) {
        paramRect.bottom = this.thickness;
      } else if (ViewUtils.isLayoutRtl((View)paramRecyclerView)) {
        paramRect.left = this.thickness;
      } else {
        paramRect.right = this.thickness;
      }  
  }
  
  public int getOrientation() {
    return this.orientation;
  }
  
  public boolean isLastItemDecorated() {
    return this.lastItemDecorated;
  }
  
  public void onDraw(Canvas paramCanvas, RecyclerView paramRecyclerView, RecyclerView.State paramState) {
    if (paramRecyclerView.getLayoutManager() == null)
      return; 
    if (this.orientation == 1) {
      drawForVerticalOrientation(paramCanvas, paramRecyclerView);
    } else {
      drawForHorizontalOrientation(paramCanvas, paramRecyclerView);
    } 
  }
  
  public void setDividerColor(int paramInt) {
    this.color = paramInt;
    Drawable drawable = DrawableCompat.wrap(this.dividerDrawable);
    this.dividerDrawable = drawable;
    drawable.setTint(paramInt);
  }
  
  public void setDividerColorResource(Context paramContext, int paramInt) {
    setDividerColor(ContextCompat.getColor(paramContext, paramInt));
  }
  
  public void setDividerInsetEnd(int paramInt) {
    this.insetEnd = paramInt;
  }
  
  public void setDividerInsetEndResource(Context paramContext, int paramInt) {
    setDividerInsetEnd(paramContext.getResources().getDimensionPixelOffset(paramInt));
  }
  
  public void setDividerInsetStart(int paramInt) {
    this.insetStart = paramInt;
  }
  
  public void setDividerInsetStartResource(Context paramContext, int paramInt) {
    setDividerInsetStart(paramContext.getResources().getDimensionPixelOffset(paramInt));
  }
  
  public void setDividerThickness(int paramInt) {
    this.thickness = paramInt;
  }
  
  public void setDividerThicknessResource(Context paramContext, int paramInt) {
    setDividerThickness(paramContext.getResources().getDimensionPixelSize(paramInt));
  }
  
  public void setLastItemDecorated(boolean paramBoolean) {
    this.lastItemDecorated = paramBoolean;
  }
  
  public void setOrientation(int paramInt) {
    if (paramInt == 0 || paramInt == 1) {
      this.orientation = paramInt;
      return;
    } 
    throw new IllegalArgumentException("Invalid orientation: " + paramInt + ". It should be either HORIZONTAL or VERTICAL");
  }
  
  protected boolean shouldDrawDivider(int paramInt, RecyclerView.Adapter<?> paramAdapter) {
    return true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\divider\MaterialDividerItemDecoration.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */