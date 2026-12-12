package com.angcyo.tablayout;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import androidx.core.view.ViewCompat;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;

@Metadata(d1 = {"\000V\n\002\030\002\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\005\n\002\020\b\n\002\b\b\n\002\020\013\n\002\b\005\n\002\020\025\n\002\b\027\n\002\020\002\n\000\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\004\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\026\030\0002\0020\001B\005¢\006\002\020\002J\020\0200\032\002012\006\0202\032\00203H\026J\016\0204\032\002012\006\0202\032\00203J\032\0205\032\002012\006\0206\032\002072\b\0208\032\004\030\00109H\026J\020\020:\032\002012\006\020;\032\0020\nH\026J(\020<\032\002012\006\020=\032\0020>2\006\020?\032\0020@2\006\020A\032\0020\n2\006\020B\032\0020\023H\026R\034\020\003\032\004\030\0010\004X\016¢\006\016\n\000\032\004\b\005\020\006\"\004\b\007\020\bR\032\020\t\032\0020\nX\016¢\006\016\n\000\032\004\b\013\020\f\"\004\b\r\020\016R\032\020\017\032\0020\nX\016¢\006\016\n\000\032\004\b\020\020\f\"\004\b\021\020\016R\032\020\022\032\0020\023X\016¢\006\016\n\000\032\004\b\024\020\025\"\004\b\026\020\027R\034\020\030\032\004\030\0010\031X\016¢\006\016\n\000\032\004\b\032\020\033\"\004\b\034\020\035R\036\020\036\032\004\030\0010\nX\016¢\006\020\n\002\020#\032\004\b\037\020 \"\004\b!\020\"R\036\020$\032\004\030\0010\nX\016¢\006\020\n\002\020#\032\004\b%\020 \"\004\b&\020\"R\032\020'\032\0020\023X\016¢\006\016\n\000\032\004\b(\020\025\"\004\b)\020\027R\034\020*\032\004\030\0010\004X\016¢\006\016\n\000\032\004\b+\020\006\"\004\b,\020\bR\034\020-\032\004\030\0010\004X\016¢\006\016\n\000\032\004\b.\020\006\"\004\b/\020\b¨\006C"}, d2 = {"Lcom/angcyo/tablayout/DslTabBorder;", "Lcom/angcyo/tablayout/DslGradientDrawable;", "()V", "borderBackgroundDrawable", "Landroid/graphics/drawable/Drawable;", "getBorderBackgroundDrawable", "()Landroid/graphics/drawable/Drawable;", "setBorderBackgroundDrawable", "(Landroid/graphics/drawable/Drawable;)V", "borderBackgroundHeightOffset", "", "getBorderBackgroundHeightOffset", "()I", "setBorderBackgroundHeightOffset", "(I)V", "borderBackgroundWidthOffset", "getBorderBackgroundWidthOffset", "setBorderBackgroundWidthOffset", "borderDrawItemBackground", "", "getBorderDrawItemBackground", "()Z", "setBorderDrawItemBackground", "(Z)V", "borderItemBackgroundGradientColors", "", "getBorderItemBackgroundGradientColors", "()[I", "setBorderItemBackgroundGradientColors", "([I)V", "borderItemBackgroundSolidColor", "getBorderItemBackgroundSolidColor", "()Ljava/lang/Integer;", "setBorderItemBackgroundSolidColor", "(Ljava/lang/Integer;)V", "Ljava/lang/Integer;", "borderItemBackgroundSolidDisableColor", "getBorderItemBackgroundSolidDisableColor", "setBorderItemBackgroundSolidDisableColor", "borderKeepItemRadius", "getBorderKeepItemRadius", "setBorderKeepItemRadius", "itemDeselectBgDrawable", "getItemDeselectBgDrawable", "setItemDeselectBgDrawable", "itemSelectBgDrawable", "getItemSelectBgDrawable", "setItemSelectBgDrawable", "draw", "", "canvas", "Landroid/graphics/Canvas;", "drawBorderBackground", "initAttribute", "context", "Landroid/content/Context;", "attributeSet", "Landroid/util/AttributeSet;", "updateBorderBackgroundSolidColor", "borderBackgroundColor", "updateItemBackground", "tabLayout", "Lcom/angcyo/tablayout/DslTabLayout;", "itemView", "Landroid/view/View;", "index", "select", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public class DslTabBorder extends DslGradientDrawable {
  private Drawable borderBackgroundDrawable;
  
  private int borderBackgroundHeightOffset;
  
  private int borderBackgroundWidthOffset;
  
  private boolean borderDrawItemBackground = true;
  
  private int[] borderItemBackgroundGradientColors;
  
  private Integer borderItemBackgroundSolidColor;
  
  private Integer borderItemBackgroundSolidDisableColor;
  
  private boolean borderKeepItemRadius;
  
  private Drawable itemDeselectBgDrawable;
  
  private Drawable itemSelectBgDrawable;
  
  public void draw(Canvas paramCanvas) {
    Intrinsics.checkNotNullParameter(paramCanvas, "canvas");
    super.draw(paramCanvas);
    Drawable drawable = getOriginDrawable();
    if (drawable != null) {
      drawable.setBounds(getPaddingLeft(), getPaddingBottom(), getViewWidth() - getPaddingRight(), getViewHeight() - getPaddingBottom());
      drawable.draw(paramCanvas);
    } 
  }
  
  public final void drawBorderBackground(Canvas paramCanvas) {
    Intrinsics.checkNotNullParameter(paramCanvas, "canvas");
    super.draw(paramCanvas);
    Drawable drawable = this.borderBackgroundDrawable;
    if (drawable != null) {
      drawable.setBounds(getPaddingLeft(), getPaddingBottom(), getViewWidth() - getPaddingRight(), getViewHeight() - getPaddingBottom());
      drawable.draw(paramCanvas);
    } 
  }
  
  public final Drawable getBorderBackgroundDrawable() {
    return this.borderBackgroundDrawable;
  }
  
  public final int getBorderBackgroundHeightOffset() {
    return this.borderBackgroundHeightOffset;
  }
  
  public final int getBorderBackgroundWidthOffset() {
    return this.borderBackgroundWidthOffset;
  }
  
  public final boolean getBorderDrawItemBackground() {
    return this.borderDrawItemBackground;
  }
  
  public final int[] getBorderItemBackgroundGradientColors() {
    return this.borderItemBackgroundGradientColors;
  }
  
  public final Integer getBorderItemBackgroundSolidColor() {
    return this.borderItemBackgroundSolidColor;
  }
  
  public final Integer getBorderItemBackgroundSolidDisableColor() {
    return this.borderItemBackgroundSolidDisableColor;
  }
  
  public final boolean getBorderKeepItemRadius() {
    return this.borderKeepItemRadius;
  }
  
  public final Drawable getItemDeselectBgDrawable() {
    return this.itemDeselectBgDrawable;
  }
  
  public final Drawable getItemSelectBgDrawable() {
    return this.itemSelectBgDrawable;
  }
  
  public void initAttribute(Context paramContext, AttributeSet paramAttributeSet) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.DslTabLayout);
    Intrinsics.checkNotNullExpressionValue(typedArray, "obtainStyledAttributes(...)");
    int i = typedArray.getColor(R.styleable.DslTabLayout_tab_border_solid_color, getGradientSolidColor());
    setGradientStrokeColor(typedArray.getColor(R.styleable.DslTabLayout_tab_border_stroke_color, getGradientStrokeColor()));
    setGradientStrokeWidth(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_border_stroke_width, LibExKt.getDpi() * 2));
    cornerRadius(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_border_radius_size, 0));
    setOriginDrawable(typedArray.getDrawable(R.styleable.DslTabLayout_tab_border_drawable));
    this.borderDrawItemBackground = typedArray.getBoolean(R.styleable.DslTabLayout_tab_border_draw_item_background, this.borderDrawItemBackground);
    this.borderKeepItemRadius = typedArray.getBoolean(R.styleable.DslTabLayout_tab_border_keep_item_radius, this.borderKeepItemRadius);
    this.borderBackgroundWidthOffset = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_border_item_background_width_offset, this.borderBackgroundWidthOffset);
    this.borderBackgroundHeightOffset = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_border_item_background_height_offset, this.borderBackgroundHeightOffset);
    if (typedArray.hasValue(R.styleable.DslTabLayout_tab_border_item_background_solid_color))
      this.borderItemBackgroundSolidColor = Integer.valueOf(typedArray.getColor(R.styleable.DslTabLayout_tab_border_item_background_solid_color, getGradientStrokeColor())); 
    if (typedArray.hasValue(R.styleable.DslTabLayout_tab_border_item_background_solid_disable_color)) {
      int j;
      int k = R.styleable.DslTabLayout_tab_border_item_background_solid_disable_color;
      Integer integer = this.borderItemBackgroundSolidColor;
      if (integer != null) {
        j = integer.intValue();
      } else {
        j = getGradientStrokeColor();
      } 
      this.borderItemBackgroundSolidDisableColor = Integer.valueOf(typedArray.getColor(k, j));
    } 
    if (typedArray.hasValue(R.styleable.DslTabLayout_tab_border_item_background_gradient_start_color) || typedArray.hasValue(R.styleable.DslTabLayout_tab_border_item_background_gradient_end_color))
      this.borderItemBackgroundGradientColors = new int[] { typedArray.getColor(R.styleable.DslTabLayout_tab_border_item_background_gradient_start_color, getGradientStrokeColor()), typedArray.getColor(R.styleable.DslTabLayout_tab_border_item_background_gradient_end_color, getGradientStrokeColor()) }; 
    typedArray.recycle();
    if (getOriginDrawable() == null) {
      updateBorderBackgroundSolidColor(i);
      updateOriginDrawable();
    } 
  }
  
  public final void setBorderBackgroundDrawable(Drawable paramDrawable) {
    this.borderBackgroundDrawable = paramDrawable;
  }
  
  public final void setBorderBackgroundHeightOffset(int paramInt) {
    this.borderBackgroundHeightOffset = paramInt;
  }
  
  public final void setBorderBackgroundWidthOffset(int paramInt) {
    this.borderBackgroundWidthOffset = paramInt;
  }
  
  public final void setBorderDrawItemBackground(boolean paramBoolean) {
    this.borderDrawItemBackground = paramBoolean;
  }
  
  public final void setBorderItemBackgroundGradientColors(int[] paramArrayOfint) {
    this.borderItemBackgroundGradientColors = paramArrayOfint;
  }
  
  public final void setBorderItemBackgroundSolidColor(Integer paramInteger) {
    this.borderItemBackgroundSolidColor = paramInteger;
  }
  
  public final void setBorderItemBackgroundSolidDisableColor(Integer paramInteger) {
    this.borderItemBackgroundSolidDisableColor = paramInteger;
  }
  
  public final void setBorderKeepItemRadius(boolean paramBoolean) {
    this.borderKeepItemRadius = paramBoolean;
  }
  
  public final void setItemDeselectBgDrawable(Drawable paramDrawable) {
    this.itemDeselectBgDrawable = paramDrawable;
  }
  
  public final void setItemSelectBgDrawable(Drawable paramDrawable) {
    this.itemSelectBgDrawable = paramDrawable;
  }
  
  public void updateBorderBackgroundSolidColor(int paramInt) {
    this.borderBackgroundDrawable = (new DslGradientDrawable()).configDrawable(new DslTabBorder$updateBorderBackgroundSolidColor$1(this)).getOriginDrawable();
  }
  
  public void updateItemBackground(DslTabLayout paramDslTabLayout, View paramView, int paramInt, boolean paramBoolean) {
    Intrinsics.checkNotNullParameter(paramDslTabLayout, "tabLayout");
    Intrinsics.checkNotNullParameter(paramView, "itemView");
    if (!this.borderDrawItemBackground)
      return; 
    if (paramBoolean) {
      boolean bool = false;
      if (paramInt == 0) {
        paramBoolean = true;
      } else {
        paramBoolean = false;
      } 
      if (paramInt == paramDslTabLayout.getDslSelector().getVisibleViewList().size() - 1)
        bool = true; 
      DslGradientDrawable dslGradientDrawable = (new DslGradientDrawable()).configDrawable(new DslTabBorder$updateItemBackground$drawable$1(paramDslTabLayout, paramBoolean, bool));
      this.itemSelectBgDrawable = dslGradientDrawable;
      ViewCompat.setBackground(paramView, dslGradientDrawable);
    } else {
      ViewCompat.setBackground(paramView, this.itemDeselectBgDrawable);
    } 
  }
  
  @Metadata(d1 = {"\000\f\n\000\n\002\020\002\n\002\030\002\n\000\020\000\032\0020\001*\0020\002H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "Lcom/angcyo/tablayout/DslGradientDrawable;", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabBorder$updateBorderBackgroundSolidColor$1 extends Lambda implements Function1<DslGradientDrawable, Unit> {
    final int $borderBackgroundColor;
    
    final DslTabBorder this$0;
    
    DslTabBorder$updateBorderBackgroundSolidColor$1(DslTabBorder param1DslTabBorder) {
      super(1);
    }
    
    public final void invoke(DslGradientDrawable param1DslGradientDrawable) {
      Intrinsics.checkNotNullParameter(param1DslGradientDrawable, "$this$configDrawable");
      param1DslGradientDrawable.setGradientSolidColor(this.$borderBackgroundColor);
      param1DslGradientDrawable.setGradientRadii(DslTabBorder.this.getGradientRadii());
    }
  }
  
  @Metadata(d1 = {"\000\f\n\000\n\002\020\002\n\002\030\002\n\000\020\000\032\0020\001*\0020\002H\n¢\006\002\b\003"}, d2 = {"<anonymous>", "", "Lcom/angcyo/tablayout/DslGradientDrawable;", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabBorder$updateItemBackground$drawable$1 extends Lambda implements Function1<DslGradientDrawable, Unit> {
    final boolean $isFirst;
    
    final boolean $isLast;
    
    final DslTabLayout $tabLayout;
    
    final DslTabBorder this$0;
    
    DslTabBorder$updateItemBackground$drawable$1(DslTabLayout param1DslTabLayout, boolean param1Boolean1, boolean param1Boolean2) {
      super(1);
    }
    
    public final void invoke(DslGradientDrawable param1DslGradientDrawable) {
      int i;
      Intrinsics.checkNotNullParameter(param1DslGradientDrawable, "$this$configDrawable");
      param1DslGradientDrawable.setGradientWidthOffset(DslTabBorder.this.getBorderBackgroundWidthOffset());
      param1DslGradientDrawable.setGradientHeightOffset(DslTabBorder.this.getBorderBackgroundHeightOffset());
      Integer integer = DslTabBorder.this.getBorderItemBackgroundSolidColor();
      if (integer != null) {
        i = integer.intValue();
      } else {
        i = DslTabBorder.this.getGradientStrokeColor();
      } 
      param1DslGradientDrawable.setGradientSolidColor(i);
      if (!this.$tabLayout.getItemEnableSelector() && DslTabBorder.this.getBorderItemBackgroundSolidDisableColor() != null) {
        integer = DslTabBorder.this.getBorderItemBackgroundSolidDisableColor();
        Intrinsics.checkNotNull(integer);
        param1DslGradientDrawable.setGradientSolidColor(integer.intValue());
      } 
      param1DslGradientDrawable.setGradientColors(DslTabBorder.this.getBorderItemBackgroundGradientColors());
      if ((this.$isFirst && this.$isLast) || DslTabBorder.this.getBorderKeepItemRadius()) {
        param1DslGradientDrawable.setGradientRadii(DslTabBorder.this.getGradientRadii());
      } else if (this.$isFirst) {
        if (this.$tabLayout.isHorizontal()) {
          if (this.$tabLayout.isLayoutRtl()) {
            param1DslGradientDrawable.setGradientRadii(new float[] { 0.0F, 0.0F, this.this$0.getGradientRadii()[2], this.this$0.getGradientRadii()[3], this.this$0.getGradientRadii()[4], this.this$0.getGradientRadii()[5], 0.0F, 0.0F });
          } else {
            param1DslGradientDrawable.setGradientRadii(new float[] { this.this$0.getGradientRadii()[0], this.this$0.getGradientRadii()[1], 0.0F, 0.0F, 0.0F, 0.0F, this.this$0.getGradientRadii()[6], this.this$0.getGradientRadii()[7] });
          } 
        } else {
          param1DslGradientDrawable.setGradientRadii(new float[] { this.this$0.getGradientRadii()[0], this.this$0.getGradientRadii()[1], this.this$0.getGradientRadii()[2], this.this$0.getGradientRadii()[3], 0.0F, 0.0F, 0.0F, 0.0F });
        } 
      } else if (this.$isLast) {
        if (this.$tabLayout.isHorizontal()) {
          if (this.$tabLayout.isLayoutRtl()) {
            param1DslGradientDrawable.setGradientRadii(new float[] { this.this$0.getGradientRadii()[0], this.this$0.getGradientRadii()[1], 0.0F, 0.0F, 0.0F, 0.0F, this.this$0.getGradientRadii()[6], this.this$0.getGradientRadii()[7] });
          } else {
            param1DslGradientDrawable.setGradientRadii(new float[] { 0.0F, 0.0F, this.this$0.getGradientRadii()[2], this.this$0.getGradientRadii()[3], this.this$0.getGradientRadii()[4], this.this$0.getGradientRadii()[5], 0.0F, 0.0F });
          } 
        } else {
          param1DslGradientDrawable.setGradientRadii(new float[] { 0.0F, 0.0F, 0.0F, 0.0F, this.this$0.getGradientRadii()[4], this.this$0.getGradientRadii()[5], this.this$0.getGradientRadii()[6], this.this$0.getGradientRadii()[7] });
        } 
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\DslTabBorder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */