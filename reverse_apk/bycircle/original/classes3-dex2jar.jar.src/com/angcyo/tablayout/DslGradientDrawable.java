package com.angcyo.tablayout;

import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import java.util.Arrays;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

@Metadata(d1 = {"\000z\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\007\n\002\b\b\n\002\020\025\n\002\b\005\n\002\020\024\n\002\b\013\n\002\020\b\n\002\b\005\n\002\030\002\n\002\b\037\n\002\030\002\n\002\b\006\n\002\020\016\n\000\n\002\020\002\n\002\b\005\n\002\030\002\n\002\030\002\n\002\b\f\n\002\030\002\n\002\b\003\n\002\020\013\n\002\b\002\n\002\030\002\n\002\b\004\n\002\030\002\n\000\n\002\030\002\n\000\b\026\030\0002\0020\001B\005¢\006\002\020\002J\022\020J\032\004\030\0010\r2\b\020K\032\004\030\0010LJ\026\020M\032\0020N2\006\020O\032\0020\0232\006\020P\032\0020\004J\026\020M\032\0020N2\006\020O\032\0020\0232\006\020P\032\0020\037J\030\020M\032\0020N2\006\020O\032\0020\0232\b\020Q\032\004\030\0010LJ!\020R\032\0020\0002\027\020S\032\023\022\004\022\0020\000\022\004\022\0020N0T¢\006\002\bUH\026J\016\020V\032\0020N2\006\020Q\032\0020\023J\016\020W\032\0020N2\006\020Q\032\0020\004J\016\020X\032\0020N2\006\020Q\032\0020\004J\016\020Y\032\0020N2\006\020Q\032\0020\004J\016\020Z\032\0020N2\006\020Q\032\0020\004J\016\020[\032\0020N2\006\020Q\032\0020\004J.\020[\032\0020N2\b\b\002\020\\\032\0020\0042\b\b\002\020]\032\0020\0042\b\b\002\020^\032\0020\0042\b\b\002\020_\032\0020\004J\020\020`\032\0020N2\006\020a\032\0020bH\026J\016\020c\032\0020N2\006\020P\032\0020\004J\016\020c\032\0020N2\006\020P\032\0020\037J\b\020d\032\0020\rH\026J\b\020e\032\0020fH\026J\022\020g\032\0020N2\b\020h\032\004\030\0010iH\026J\020\020j\032\0020f2\006\020k\032\0020\rH\026J\022\020l\032\0020N2\b\020m\032\004\030\0010nH\026J\n\020o\032\004\030\0010pH\026R\032\020\003\032\0020\004X\016¢\006\016\n\000\032\004\b\005\020\006\"\004\b\007\020\bR\032\020\t\032\0020\004X\016¢\006\016\n\000\032\004\b\n\020\006\"\004\b\013\020\bR\034\020\f\032\004\030\0010\rX\016¢\006\016\n\000\032\004\b\016\020\017\"\004\b\020\020\021R\034\020\022\032\004\030\0010\023X\016¢\006\016\n\000\032\004\b\024\020\025\"\004\b\026\020\027R\032\020\030\032\0020\004X\016¢\006\016\n\000\032\004\b\031\020\006\"\004\b\032\020\bR\032\020\033\032\0020\004X\016¢\006\016\n\000\032\004\b\034\020\006\"\004\b\035\020\bR\032\020\036\032\0020\037X\016¢\006\016\n\000\032\004\b \020!\"\004\b\"\020#R\032\020$\032\0020%X\016¢\006\016\n\000\032\004\b&\020'\"\004\b(\020)R\032\020*\032\0020\023X\016¢\006\016\n\000\032\004\b+\020\025\"\004\b,\020\027R\032\020-\032\0020\004X\016¢\006\016\n\000\032\004\b.\020\006\"\004\b/\020\bR \0200\032\0020\037X\016¢\006\024\n\000\022\004\b1\020\002\032\004\b2\020!\"\004\b3\020#R\032\0204\032\0020\037X\016¢\006\016\n\000\032\004\b5\020!\"\004\b6\020#R\032\0207\032\0020\037X\016¢\006\016\n\000\032\004\b8\020!\"\004\b9\020#R\032\020:\032\0020\037X\016¢\006\016\n\000\032\004\b;\020!\"\004\b<\020#R \020=\032\0020\037X\016¢\006\024\n\000\022\004\b>\020\002\032\004\b?\020!\"\004\b@\020#R\032\020A\032\0020\037X\016¢\006\016\n\000\032\004\bB\020!\"\004\bC\020#R\034\020D\032\004\030\0010EX\016¢\006\016\n\000\032\004\bF\020G\"\004\bH\020I¨\006q"}, d2 = {"Lcom/angcyo/tablayout/DslGradientDrawable;", "Lcom/angcyo/tablayout/AbsDslDrawable;", "()V", "gradientCenterX", "", "getGradientCenterX", "()F", "setGradientCenterX", "(F)V", "gradientCenterY", "getGradientCenterY", "setGradientCenterY", "gradientColors", "", "getGradientColors", "()[I", "setGradientColors", "([I)V", "gradientColorsOffsets", "", "getGradientColorsOffsets", "()[F", "setGradientColorsOffsets", "([F)V", "gradientDashGap", "getGradientDashGap", "setGradientDashGap", "gradientDashWidth", "getGradientDashWidth", "setGradientDashWidth", "gradientHeightOffset", "", "getGradientHeightOffset", "()I", "setGradientHeightOffset", "(I)V", "gradientOrientation", "Landroid/graphics/drawable/GradientDrawable$Orientation;", "getGradientOrientation", "()Landroid/graphics/drawable/GradientDrawable$Orientation;", "setGradientOrientation", "(Landroid/graphics/drawable/GradientDrawable$Orientation;)V", "gradientRadii", "getGradientRadii", "setGradientRadii", "gradientRadius", "getGradientRadius", "setGradientRadius", "gradientShape", "getGradientShape$annotations", "getGradientShape", "setGradientShape", "gradientSolidColor", "getGradientSolidColor", "setGradientSolidColor", "gradientStrokeColor", "getGradientStrokeColor", "setGradientStrokeColor", "gradientStrokeWidth", "getGradientStrokeWidth", "setGradientStrokeWidth", "gradientType", "getGradientType$annotations", "getGradientType", "setGradientType", "gradientWidthOffset", "getGradientWidthOffset", "setGradientWidthOffset", "originDrawable", "Landroid/graphics/drawable/Drawable;", "getOriginDrawable", "()Landroid/graphics/drawable/Drawable;", "setOriginDrawable", "(Landroid/graphics/drawable/Drawable;)V", "_fillColor", "colors", "", "_fillRadii", "", "array", "radius", "radii", "configDrawable", "config", "Lkotlin/Function1;", "Lkotlin/ExtensionFunctionType;", "cornerRadii", "cornerRadiiBottom", "cornerRadiiLeft", "cornerRadiiRight", "cornerRadiiTop", "cornerRadius", "leftTop", "rightTop", "rightBottom", "leftBottom", "draw", "canvas", "Landroid/graphics/Canvas;", "fillRadii", "getState", "isValidConfig", "", "setColorFilter", "colorFilter", "Landroid/graphics/ColorFilter;", "setState", "stateSet", "setTintList", "tint", "Landroid/content/res/ColorStateList;", "updateOriginDrawable", "Landroid/graphics/drawable/GradientDrawable;", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public class DslGradientDrawable extends AbsDslDrawable {
  private float gradientCenterX = 0.5F;
  
  private float gradientCenterY = 0.5F;
  
  private int[] gradientColors;
  
  private float[] gradientColorsOffsets;
  
  private float gradientDashGap;
  
  private float gradientDashWidth;
  
  private int gradientHeightOffset;
  
  private GradientDrawable.Orientation gradientOrientation = GradientDrawable.Orientation.LEFT_RIGHT;
  
  private float[] gradientRadii = new float[] { 0.0F, 0.0F, 0.0F, 0.0F, 0.0F, 0.0F, 0.0F, 0.0F };
  
  private float gradientRadius = 0.5F;
  
  private int gradientShape;
  
  private int gradientSolidColor;
  
  private int gradientStrokeColor;
  
  private int gradientStrokeWidth;
  
  private int gradientType;
  
  private int gradientWidthOffset;
  
  private Drawable originDrawable;
  
  public final int[] _fillColor(String paramString) {
    CharSequence charSequence = paramString;
    if (charSequence == null || charSequence.length() == 0)
      return null; 
    List<String> list = StringsKt.split$default(charSequence, new String[] { "," }, false, 0, 6, null);
    int i = list.size();
    int[] arrayOfInt = new int[i];
    for (byte b = 0; b < i; b++) {
      int j;
      charSequence = list.get(b);
      if (StringsKt.startsWith$default((String)charSequence, "#", false, 2, null)) {
        j = Color.parseColor((String)charSequence);
      } else {
        j = Integer.parseInt((String)charSequence);
      } 
      arrayOfInt[b] = j;
    } 
    return arrayOfInt;
  }
  
  public final void _fillRadii(float[] paramArrayOffloat, float paramFloat) {
    Intrinsics.checkNotNullParameter(paramArrayOffloat, "array");
    Arrays.fill(paramArrayOffloat, paramFloat);
  }
  
  public final void _fillRadii(float[] paramArrayOffloat, int paramInt) {
    Intrinsics.checkNotNullParameter(paramArrayOffloat, "array");
    _fillRadii(paramArrayOffloat, paramInt);
  }
  
  public final void _fillRadii(float[] paramArrayOffloat, String paramString) {
    Intrinsics.checkNotNullParameter(paramArrayOffloat, "array");
    CharSequence charSequence = paramString;
    if (charSequence == null || charSequence.length() == 0)
      return; 
    byte b = 0;
    List list = StringsKt.split$default(charSequence, new String[] { "," }, false, 0, 6, null);
    if (list.size() == 8) {
      float f = (Resources.getSystem().getDisplayMetrics()).density;
      int i = list.size();
      while (b < i) {
        paramArrayOffloat[b] = Float.parseFloat((String)list.get(b)) * f;
        b++;
      } 
      return;
    } 
    throw new IllegalArgumentException("radii 需要8个值.");
  }
  
  public DslGradientDrawable configDrawable(Function1<? super DslGradientDrawable, Unit> paramFunction1) {
    Intrinsics.checkNotNullParameter(paramFunction1, "config");
    paramFunction1.invoke(this);
    updateOriginDrawable();
    return this;
  }
  
  public final void cornerRadii(float[] paramArrayOffloat) {
    Intrinsics.checkNotNullParameter(paramArrayOffloat, "radii");
    this.gradientRadii = paramArrayOffloat;
  }
  
  public final void cornerRadiiBottom(float paramFloat) {
    float[] arrayOfFloat = this.gradientRadii;
    arrayOfFloat[4] = paramFloat;
    arrayOfFloat[5] = paramFloat;
    arrayOfFloat[6] = paramFloat;
    arrayOfFloat[7] = paramFloat;
  }
  
  public final void cornerRadiiLeft(float paramFloat) {
    float[] arrayOfFloat = this.gradientRadii;
    arrayOfFloat[0] = paramFloat;
    arrayOfFloat[1] = paramFloat;
    arrayOfFloat[6] = paramFloat;
    arrayOfFloat[7] = paramFloat;
  }
  
  public final void cornerRadiiRight(float paramFloat) {
    float[] arrayOfFloat = this.gradientRadii;
    arrayOfFloat[2] = paramFloat;
    arrayOfFloat[3] = paramFloat;
    arrayOfFloat[4] = paramFloat;
    arrayOfFloat[5] = paramFloat;
  }
  
  public final void cornerRadiiTop(float paramFloat) {
    float[] arrayOfFloat = this.gradientRadii;
    arrayOfFloat[0] = paramFloat;
    arrayOfFloat[1] = paramFloat;
    arrayOfFloat[2] = paramFloat;
    arrayOfFloat[3] = paramFloat;
  }
  
  public final void cornerRadius(float paramFloat) {
    Arrays.fill(this.gradientRadii, paramFloat);
  }
  
  public final void cornerRadius(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    float[] arrayOfFloat = this.gradientRadii;
    arrayOfFloat[0] = paramFloat1;
    arrayOfFloat[1] = paramFloat1;
    arrayOfFloat[2] = paramFloat2;
    arrayOfFloat[3] = paramFloat2;
    arrayOfFloat[4] = paramFloat3;
    arrayOfFloat[5] = paramFloat3;
    arrayOfFloat[6] = paramFloat4;
    arrayOfFloat[7] = paramFloat4;
  }
  
  public void draw(Canvas paramCanvas) {
    Intrinsics.checkNotNullParameter(paramCanvas, "canvas");
    super.draw(paramCanvas);
    Drawable drawable = this.originDrawable;
    if (drawable != null) {
      drawable.setBounds((getBounds()).left - this.gradientWidthOffset / 2, (getBounds()).top - this.gradientHeightOffset / 2, (getBounds()).right + this.gradientWidthOffset / 2, (getBounds()).bottom + this.gradientHeightOffset / 2);
      drawable.draw(paramCanvas);
    } 
  }
  
  public final void fillRadii(float paramFloat) {
    Arrays.fill(this.gradientRadii, paramFloat);
  }
  
  public final void fillRadii(int paramInt) {
    _fillRadii(this.gradientRadii, paramInt);
  }
  
  public final float getGradientCenterX() {
    return this.gradientCenterX;
  }
  
  public final float getGradientCenterY() {
    return this.gradientCenterY;
  }
  
  public final int[] getGradientColors() {
    return this.gradientColors;
  }
  
  public final float[] getGradientColorsOffsets() {
    return this.gradientColorsOffsets;
  }
  
  public final float getGradientDashGap() {
    return this.gradientDashGap;
  }
  
  public final float getGradientDashWidth() {
    return this.gradientDashWidth;
  }
  
  public final int getGradientHeightOffset() {
    return this.gradientHeightOffset;
  }
  
  public final GradientDrawable.Orientation getGradientOrientation() {
    return this.gradientOrientation;
  }
  
  public final float[] getGradientRadii() {
    return this.gradientRadii;
  }
  
  public final float getGradientRadius() {
    return this.gradientRadius;
  }
  
  public final int getGradientShape() {
    return this.gradientShape;
  }
  
  public final int getGradientSolidColor() {
    return this.gradientSolidColor;
  }
  
  public final int getGradientStrokeColor() {
    return this.gradientStrokeColor;
  }
  
  public final int getGradientStrokeWidth() {
    return this.gradientStrokeWidth;
  }
  
  public final int getGradientType() {
    return this.gradientType;
  }
  
  public final int getGradientWidthOffset() {
    return this.gradientWidthOffset;
  }
  
  public final Drawable getOriginDrawable() {
    return this.originDrawable;
  }
  
  public int[] getState() {
    int[] arrayOfInt;
    Drawable drawable1 = this.originDrawable;
    if (drawable1 != null) {
      int[] arrayOfInt1 = drawable1.getState();
    } else {
      drawable1 = null;
    } 
    Drawable drawable2 = drawable1;
    if (drawable1 == null) {
      arrayOfInt = super.getState();
      Intrinsics.checkNotNullExpressionValue(arrayOfInt, "getState(...)");
    } 
    return arrayOfInt;
  }
  
  public boolean isValidConfig() {
    return (this.gradientSolidColor != 0 || this.gradientStrokeColor != 0 || this.gradientColors != null);
  }
  
  public void setColorFilter(ColorFilter paramColorFilter) {
    super.setColorFilter(paramColorFilter);
    Drawable drawable = this.originDrawable;
    if (drawable != null)
      drawable.setColorFilter(paramColorFilter); 
  }
  
  public final void setGradientCenterX(float paramFloat) {
    this.gradientCenterX = paramFloat;
  }
  
  public final void setGradientCenterY(float paramFloat) {
    this.gradientCenterY = paramFloat;
  }
  
  public final void setGradientColors(int[] paramArrayOfint) {
    this.gradientColors = paramArrayOfint;
  }
  
  public final void setGradientColorsOffsets(float[] paramArrayOffloat) {
    this.gradientColorsOffsets = paramArrayOffloat;
  }
  
  public final void setGradientDashGap(float paramFloat) {
    this.gradientDashGap = paramFloat;
  }
  
  public final void setGradientDashWidth(float paramFloat) {
    this.gradientDashWidth = paramFloat;
  }
  
  public final void setGradientHeightOffset(int paramInt) {
    this.gradientHeightOffset = paramInt;
  }
  
  public final void setGradientOrientation(GradientDrawable.Orientation paramOrientation) {
    Intrinsics.checkNotNullParameter(paramOrientation, "<set-?>");
    this.gradientOrientation = paramOrientation;
  }
  
  public final void setGradientRadii(float[] paramArrayOffloat) {
    Intrinsics.checkNotNullParameter(paramArrayOffloat, "<set-?>");
    this.gradientRadii = paramArrayOffloat;
  }
  
  public final void setGradientRadius(float paramFloat) {
    this.gradientRadius = paramFloat;
  }
  
  public final void setGradientShape(int paramInt) {
    this.gradientShape = paramInt;
  }
  
  public final void setGradientSolidColor(int paramInt) {
    this.gradientSolidColor = paramInt;
  }
  
  public final void setGradientStrokeColor(int paramInt) {
    this.gradientStrokeColor = paramInt;
  }
  
  public final void setGradientStrokeWidth(int paramInt) {
    this.gradientStrokeWidth = paramInt;
  }
  
  public final void setGradientType(int paramInt) {
    this.gradientType = paramInt;
  }
  
  public final void setGradientWidthOffset(int paramInt) {
    this.gradientWidthOffset = paramInt;
  }
  
  public final void setOriginDrawable(Drawable paramDrawable) {
    this.originDrawable = paramDrawable;
  }
  
  public boolean setState(int[] paramArrayOfint) {
    boolean bool;
    Intrinsics.checkNotNullParameter(paramArrayOfint, "stateSet");
    Drawable drawable = this.originDrawable;
    if (drawable != null) {
      bool = drawable.setState(paramArrayOfint);
    } else {
      bool = super.setState(paramArrayOfint);
    } 
    return bool;
  }
  
  public void setTintList(ColorStateList paramColorStateList) {
    super.setTintList(paramColorStateList);
    Drawable drawable = this.originDrawable;
    if (drawable != null)
      drawable.setTintList(paramColorStateList); 
  }
  
  public GradientDrawable updateOriginDrawable() {
    GradientDrawable gradientDrawable;
    Drawable drawable = this.originDrawable;
    if (drawable == null) {
      gradientDrawable = new GradientDrawable();
    } else if (gradientDrawable instanceof GradientDrawable) {
      Intrinsics.checkNotNull(gradientDrawable, "null cannot be cast to non-null type android.graphics.drawable.GradientDrawable");
      gradientDrawable = gradientDrawable;
    } else {
      gradientDrawable = null;
    } 
    if (gradientDrawable != null) {
      gradientDrawable.setBounds(getBounds());
      gradientDrawable.setShape(this.gradientShape);
      gradientDrawable.setStroke(this.gradientStrokeWidth, this.gradientStrokeColor, this.gradientDashWidth, this.gradientDashGap);
      gradientDrawable.setColor(this.gradientSolidColor);
      gradientDrawable.setCornerRadii(this.gradientRadii);
      if (this.gradientColors != null) {
        gradientDrawable.setGradientCenter(this.gradientCenterX, this.gradientCenterY);
        gradientDrawable.setGradientRadius(this.gradientRadius);
        gradientDrawable.setGradientType(this.gradientType);
        gradientDrawable.setOrientation(this.gradientOrientation);
        if (Build.VERSION.SDK_INT >= 29) {
          gradientDrawable.setColors(this.gradientColors, this.gradientColorsOffsets);
        } else {
          gradientDrawable.setColors(this.gradientColors);
        } 
      } 
      this.originDrawable = (Drawable)gradientDrawable;
      gradientDrawable.invalidateSelf();
    } 
    return gradientDrawable;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\DslGradientDrawable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */