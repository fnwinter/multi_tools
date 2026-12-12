package com.angcyo.tablayout;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.BlendMode;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.text.TextPaint;
import android.util.AttributeSet;
import android.view.View;
import androidx.core.view.ViewCompat;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;

@Metadata(d1 = {"\000\001\n\002\030\002\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\003\n\002\020\b\n\002\b\005\n\002\020\013\n\002\b\013\n\002\030\002\n\002\b\r\n\002\020\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\t\n\002\030\002\n\000\n\002\030\002\n\002\b\b\n\002\020\025\n\002\b\017\n\002\020\007\n\002\b\004\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\002\n\002\030\002\n\002\b\002\b&\030\000 f2\0020\001:\001fB\005¢\006\002\020\002J\020\020/\032\002002\006\0201\032\00202H\026J\b\0203\032\0020\020H\026J\n\0204\032\004\030\00105H\026J\020\0206\032\002002\006\0207\032\0020\bH\026J\b\0208\032\0020\020H\026J\b\0209\032\0020\020H\026J\b\020:\032\0020\020H\026J\b\020;\032\0020\020H\026J\b\020<\032\0020\020H\026J\034\020=\032\002002\006\020>\032\0020?2\n\b\002\020@\032\004\030\0010AH\026J\b\020B\032\0020\026H\026J\b\020C\032\0020\001H\026J\020\020D\032\002002\006\020E\032\0020\bH\024J\020\020F\032\0020\0262\006\020G\032\0020\020H\024J\020\020H\032\0020\0262\006\020I\032\0020JH\024J\020\020K\032\002002\006\020L\032\0020\020H\026J\020\020M\032\002002\006\020E\032\0020\bH\026J(\020M\032\002002\006\020N\032\0020\0202\006\020O\032\0020\0202\006\020P\032\0020\0202\006\020Q\032\0020\020H\026J\022\020R\032\002002\b\020S\032\004\030\00105H\026J\020\020T\032\002002\006\020U\032\0020\026H\026J\020\020V\032\002002\006\020W\032\0020\026H\026J\030\020X\032\002002\006\020Y\032\0020Z2\006\020[\032\0020ZH\026J(\020\\\032\002002\006\020N\032\0020\0202\006\020O\032\0020\0202\006\020P\032\0020\0202\006\020Q\032\0020\020H\026J\022\020]\032\002002\b\020^\032\004\030\0010_H\026J\022\020`\032\002002\b\020a\032\004\030\0010bH\026J\022\020c\032\002002\b\020d\032\004\030\0010eH\026R\023\020\003\032\004\030\0010\0048F¢\006\006\032\004\b\005\020\006R\021\020\007\032\0020\b¢\006\b\n\000\032\004\b\t\020\nR\021\020\013\032\0020\f¢\006\b\n\000\032\004\b\r\020\016R\032\020\017\032\0020\020X\016¢\006\016\n\000\032\004\b\021\020\022\"\004\b\023\020\024R\021\020\025\032\0020\0268F¢\006\006\032\004\b\025\020\027R\021\020\030\032\0020\0268F¢\006\006\032\004\b\030\020\027R\021\020\031\032\0020\0208F¢\006\006\032\004\b\032\020\022R\021\020\033\032\0020\0208F¢\006\006\032\004\b\034\020\022R\021\020\035\032\0020\0208F¢\006\006\032\004\b\036\020\022R\021\020\037\032\0020\0208F¢\006\006\032\004\b \020\022R\033\020!\032\0020\"8FX\002¢\006\f\n\004\b%\020&\032\004\b#\020$R\021\020'\032\0020\0208F¢\006\006\032\004\b(\020\022R\021\020)\032\0020\0208F¢\006\006\032\004\b*\020\022R\021\020+\032\0020\0208F¢\006\006\032\004\b,\020\022R\021\020-\032\0020\0208F¢\006\006\032\004\b.\020\022¨\006g"}, d2 = {"Lcom/angcyo/tablayout/AbsDslDrawable;", "Landroid/graphics/drawable/Drawable;", "()V", "attachView", "Landroid/view/View;", "getAttachView", "()Landroid/view/View;", "drawRect", "Landroid/graphics/Rect;", "getDrawRect", "()Landroid/graphics/Rect;", "drawRectF", "Landroid/graphics/RectF;", "getDrawRectF", "()Landroid/graphics/RectF;", "drawType", "", "getDrawType", "()I", "setDrawType", "(I)V", "isInEditMode", "", "()Z", "isViewRtl", "paddingBottom", "getPaddingBottom", "paddingLeft", "getPaddingLeft", "paddingRight", "getPaddingRight", "paddingTop", "getPaddingTop", "textPaint", "Landroid/text/TextPaint;", "getTextPaint", "()Landroid/text/TextPaint;", "textPaint$delegate", "Lkotlin/Lazy;", "viewDrawHeight", "getViewDrawHeight", "viewDrawWidth", "getViewDrawWidth", "viewHeight", "getViewHeight", "viewWidth", "getViewWidth", "draw", "", "canvas", "Landroid/graphics/Canvas;", "getAlpha", "getColorFilter", "Landroid/graphics/ColorFilter;", "getHotspotBounds", "outRect", "getIntrinsicHeight", "getIntrinsicWidth", "getMinimumHeight", "getMinimumWidth", "getOpacity", "initAttribute", "context", "Landroid/content/Context;", "attributeSet", "Landroid/util/AttributeSet;", "isFilterBitmap", "mutate", "onBoundsChange", "bounds", "onLevelChange", "level", "onStateChange", "state", "", "setAlpha", "alpha", "setBounds", "left", "top", "right", "bottom", "setColorFilter", "colorFilter", "setDither", "dither", "setFilterBitmap", "filter", "setHotspot", "x", "", "y", "setHotspotBounds", "setTintBlendMode", "blendMode", "Landroid/graphics/BlendMode;", "setTintList", "tint", "Landroid/content/res/ColorStateList;", "setTintMode", "tintMode", "Landroid/graphics/PorterDuff$Mode;", "Companion", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public abstract class AbsDslDrawable extends Drawable {
  public static final Companion Companion = new Companion(null);
  
  public static final int DRAW_TYPE_DRAW_AFTER = 1;
  
  public static final int DRAW_TYPE_DRAW_BEFORE = 2;
  
  public static final int DRAW_TYPE_DRAW_NONE = 0;
  
  public static final int DRAW_TYPE_ON_DRAW_AFTER = 4;
  
  public static final int DRAW_TYPE_ON_DRAW_BEFORE = 8;
  
  private final Rect drawRect = new Rect();
  
  private final RectF drawRectF = new RectF();
  
  private int drawType = 4;
  
  private final Lazy textPaint$delegate = LazyKt.lazy(AbsDslDrawable$textPaint$2.INSTANCE);
  
  public void draw(Canvas paramCanvas) {
    Intrinsics.checkNotNullParameter(paramCanvas, "canvas");
  }
  
  public int getAlpha() {
    return getTextPaint().getAlpha();
  }
  
  public final View getAttachView() {
    boolean bool = getCallback() instanceof View;
    View view2 = null;
    View view1 = view2;
    if (bool) {
      Drawable.Callback callback = getCallback();
      view1 = view2;
      if (callback instanceof View)
        view1 = (View)callback; 
    } 
    return view1;
  }
  
  public ColorFilter getColorFilter() {
    return getTextPaint().getColorFilter();
  }
  
  public final Rect getDrawRect() {
    return this.drawRect;
  }
  
  public final RectF getDrawRectF() {
    return this.drawRectF;
  }
  
  public final int getDrawType() {
    return this.drawType;
  }
  
  public void getHotspotBounds(Rect paramRect) {
    Intrinsics.checkNotNullParameter(paramRect, "outRect");
    super.getHotspotBounds(paramRect);
  }
  
  public int getIntrinsicHeight() {
    return super.getIntrinsicHeight();
  }
  
  public int getIntrinsicWidth() {
    return super.getIntrinsicWidth();
  }
  
  public int getMinimumHeight() {
    return super.getMinimumHeight();
  }
  
  public int getMinimumWidth() {
    return super.getMinimumWidth();
  }
  
  public int getOpacity() {
    byte b;
    if (getAlpha() < 255) {
      b = -3;
    } else {
      b = -1;
    } 
    return b;
  }
  
  public final int getPaddingBottom() {
    boolean bool;
    View view = getAttachView();
    if (view != null) {
      bool = view.getPaddingBottom();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public final int getPaddingLeft() {
    boolean bool;
    View view = getAttachView();
    if (view != null) {
      bool = view.getPaddingLeft();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public final int getPaddingRight() {
    boolean bool;
    View view = getAttachView();
    if (view != null) {
      bool = view.getPaddingRight();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public final int getPaddingTop() {
    boolean bool;
    View view = getAttachView();
    if (view != null) {
      bool = view.getPaddingTop();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public final TextPaint getTextPaint() {
    return (TextPaint)this.textPaint$delegate.getValue();
  }
  
  public final int getViewDrawHeight() {
    return getViewHeight() - getPaddingTop() - getPaddingBottom();
  }
  
  public final int getViewDrawWidth() {
    return getViewWidth() - getPaddingLeft() - getPaddingRight();
  }
  
  public final int getViewHeight() {
    boolean bool;
    View view = getAttachView();
    if (view != null) {
      bool = view.getMeasuredHeight();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public final int getViewWidth() {
    boolean bool;
    View view = getAttachView();
    if (view != null) {
      bool = view.getMeasuredWidth();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void initAttribute(Context paramContext, AttributeSet paramAttributeSet) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
  }
  
  public boolean isFilterBitmap() {
    return getTextPaint().isFilterBitmap();
  }
  
  public final boolean isInEditMode() {
    boolean bool;
    View view = getAttachView();
    if (view != null) {
      bool = view.isInEditMode();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public final boolean isViewRtl() {
    if (getAttachView() != null) {
      View view = getAttachView();
      Intrinsics.checkNotNull(view);
      int i = ViewCompat.getLayoutDirection(view);
      boolean bool = true;
      if (i == 1)
        return bool; 
    } 
    return false;
  }
  
  public Drawable mutate() {
    Drawable drawable = super.mutate();
    Intrinsics.checkNotNullExpressionValue(drawable, "mutate(...)");
    return drawable;
  }
  
  protected void onBoundsChange(Rect paramRect) {
    Intrinsics.checkNotNullParameter(paramRect, "bounds");
    super.onBoundsChange(paramRect);
  }
  
  protected boolean onLevelChange(int paramInt) {
    return super.onLevelChange(paramInt);
  }
  
  protected boolean onStateChange(int[] paramArrayOfint) {
    Intrinsics.checkNotNullParameter(paramArrayOfint, "state");
    return super.onStateChange(paramArrayOfint);
  }
  
  public void setAlpha(int paramInt) {
    if (getTextPaint().getAlpha() != paramInt) {
      getTextPaint().setAlpha(paramInt);
      invalidateSelf();
    } 
  }
  
  public void setBounds(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.setBounds(paramInt1, paramInt2, paramInt3, paramInt4);
  }
  
  public void setBounds(Rect paramRect) {
    Intrinsics.checkNotNullParameter(paramRect, "bounds");
    super.setBounds(paramRect);
  }
  
  public void setColorFilter(ColorFilter paramColorFilter) {
    getTextPaint().setColorFilter(paramColorFilter);
    invalidateSelf();
  }
  
  public void setDither(boolean paramBoolean) {
    getTextPaint().setDither(paramBoolean);
    invalidateSelf();
  }
  
  public final void setDrawType(int paramInt) {
    this.drawType = paramInt;
  }
  
  public void setFilterBitmap(boolean paramBoolean) {
    getTextPaint().setFilterBitmap(paramBoolean);
    invalidateSelf();
  }
  
  public void setHotspot(float paramFloat1, float paramFloat2) {
    super.setHotspot(paramFloat1, paramFloat2);
  }
  
  public void setHotspotBounds(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.setHotspotBounds(paramInt1, paramInt2, paramInt3, paramInt4);
  }
  
  public void setTintBlendMode(BlendMode paramBlendMode) {
    super.setTintBlendMode(paramBlendMode);
  }
  
  public void setTintList(ColorStateList paramColorStateList) {
    super.setTintList(paramColorStateList);
  }
  
  public void setTintMode(PorterDuff.Mode paramMode) {
    super.setTintMode(paramMode);
  }
  
  @Metadata(d1 = {"\000\024\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\b\n\002\b\005\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002R\016\020\003\032\0020\004XT¢\006\002\n\000R\016\020\005\032\0020\004XT¢\006\002\n\000R\016\020\006\032\0020\004XT¢\006\002\n\000R\016\020\007\032\0020\004XT¢\006\002\n\000R\016\020\b\032\0020\004XT¢\006\002\n\000¨\006\t"}, d2 = {"Lcom/angcyo/tablayout/AbsDslDrawable$Companion;", "", "()V", "DRAW_TYPE_DRAW_AFTER", "", "DRAW_TYPE_DRAW_BEFORE", "DRAW_TYPE_DRAW_NONE", "DRAW_TYPE_ON_DRAW_AFTER", "DRAW_TYPE_ON_DRAW_BEFORE", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
  }
  
  @Metadata(d1 = {"\000\b\n\000\n\002\030\002\n\000\020\000\032\0020\001H\n¢\006\002\b\002"}, d2 = {"<anonymous>", "Landroid/text/TextPaint;", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class AbsDslDrawable$textPaint$2 extends Lambda implements Function0<TextPaint> {
    public static final AbsDslDrawable$textPaint$2 INSTANCE = new AbsDslDrawable$textPaint$2();
    
    AbsDslDrawable$textPaint$2() {
      super(0);
    }
    
    public final TextPaint invoke() {
      TextPaint textPaint = new TextPaint(1);
      textPaint.setFilterBitmap(true);
      textPaint.setStyle(Paint.Style.FILL);
      textPaint.setTextSize(12 * LibExKt.getDp());
      return textPaint;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\AbsDslDrawable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */