package com.angcyo.tablayout;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import java.util.Arrays;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;
import kotlin.jvm.internal.Ref;

@Metadata(d1 = {"\000j\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\020\b\n\002\b\n\n\002\020\013\n\002\b\021\n\002\030\002\n\002\b)\n\002\020\007\n\002\b\n\n\002\020\002\n\000\n\002\030\002\n\002\b\017\n\002\030\002\n\002\b\r\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\002\030\002\n\002\b\006\n\002\030\002\n\002\b\002\b\026\030\000 \0012\0020\001:\002\001B\r\022\006\020\002\032\0020\003¢\006\002\020\004J\016\020U\032\0020\0062\006\020V\032\0020\006J\020\020W\032\0020X2\006\020Y\032\0020ZH\026J\016\020[\032\0020X2\006\020Y\032\0020ZJ>\020\\\032\0020X2\006\020]\032\0020#2\006\020Y\032\0020Z2\006\020^\032\0020\0062\006\020_\032\0020\0062\006\020`\032\0020\0062\006\020a\032\0020\0062\006\020b\032\0020MJF\020c\032\0020X2\006\020]\032\0020#2\006\020Y\032\0020Z2\006\020^\032\0020\0062\006\020_\032\0020\0062\006\020`\032\0020\0062\006\020a\032\0020\0062\006\020d\032\0020\0062\006\020b\032\0020MJF\020e\032\0020X2\006\020]\032\0020#2\006\020Y\032\0020Z2\006\020^\032\0020\0062\006\020_\032\0020\0062\006\020`\032\0020\0062\006\020a\032\0020\0062\006\020f\032\0020\0062\006\020b\032\0020MJ\016\020g\032\0020X2\006\020Y\032\0020ZJ\020\020h\032\0020\0062\006\020i\032\0020jH\026J\020\020k\032\0020\0062\006\020i\032\0020jH\026J\020\020l\032\0020\0062\006\020i\032\0020jH\026J\020\020m\032\0020\0062\006\020i\032\0020jH\026J\020\020n\032\0020\0062\006\020i\032\0020jH\026J\020\020o\032\0020\0062\006\020i\032\0020jH\026J\032\020p\032\0020\0062\006\020V\032\0020\0062\b\b\002\020q\032\0020\006H\026J\032\020r\032\0020\0062\006\020V\032\0020\0062\b\b\002\020q\032\0020\006H\026J\020\020s\032\0020\0062\006\020V\032\0020\006H\026J\020\020t\032\0020\0062\006\020V\032\0020\006H\026J\022\020u\032\004\030\0010j2\006\020i\032\0020jH\026J\032\020v\032\0020X2\006\020w\032\0020x2\b\020y\032\004\030\0010zH\026JK\020{\032\0020X2\006\020V\032\0020\00629\020|\0325\022\023\022\0210j¢\006\f\b~\022\b\b\022\004\b\b(i\022\026\022\024\030\0010j¢\006\r\b~\022\t\b\022\005\b\b(\001\022\004\022\0020X0}H\026J\037\020\001\032\004\030\0010#2\t\020\001\032\004\030\0010#2\007\020\001\032\0020\006H\026J\f\020\001\032\005\030\0010\001H\026R\021\020\005\032\0020\0068F¢\006\006\032\004\b\007\020\bR\032\020\t\032\0020\006X\016¢\006\016\n\000\032\004\b\n\020\b\"\004\b\013\020\fR\032\020\r\032\0020\006X\016¢\006\016\n\000\032\004\b\016\020\b\"\004\b\017\020\fR\032\020\020\032\0020\021X\016¢\006\016\n\000\032\004\b\022\020\023\"\004\b\024\020\025R\032\020\026\032\0020\021X\016¢\006\016\n\000\032\004\b\027\020\023\"\004\b\030\020\025R$\020\032\032\0020\0062\006\020\031\032\0020\006@FX\016¢\006\016\n\000\032\004\b\033\020\b\"\004\b\034\020\fR\032\020\035\032\0020\006X\016¢\006\016\n\000\032\004\b\036\020\b\"\004\b\037\020\fR\032\020 \032\0020\006X\016¢\006\016\n\000\032\004\b!\020\b\"\004\b\"\020\fR(\020$\032\004\030\0010#2\b\020\031\032\004\030\0010#@FX\016¢\006\016\n\000\032\004\b%\020&\"\004\b'\020(R\032\020)\032\0020\021X\016¢\006\016\n\000\032\004\b*\020\023\"\004\b+\020\025R\032\020,\032\0020\021X\016¢\006\016\n\000\032\004\b-\020\023\"\004\b.\020\025R\032\020/\032\0020\021X\016¢\006\016\n\000\032\004\b0\020\023\"\004\b1\020\025R\032\0202\032\0020\006X\016¢\006\016\n\000\032\004\b3\020\b\"\004\b4\020\fR\032\0205\032\0020\006X\016¢\006\016\n\000\032\004\b6\020\b\"\004\b7\020\fR\032\0208\032\0020\006X\016¢\006\016\n\000\032\004\b9\020\b\"\004\b:\020\fR\032\020;\032\0020\006X\016¢\006\016\n\000\032\004\b<\020\b\"\004\b=\020\fR\032\020>\032\0020\006X\016¢\006\016\n\000\032\004\b?\020\b\"\004\b@\020\fR\032\020A\032\0020\006X\016¢\006\016\n\000\032\004\bB\020\b\"\004\bC\020\fR\032\020D\032\0020\006X\016¢\006\016\n\000\032\004\bE\020\b\"\004\bF\020\fR\032\020G\032\0020\006X\016¢\006\016\n\000\032\004\bH\020\b\"\004\bI\020\fR\032\020J\032\0020\006X\016¢\006\016\n\000\032\004\bK\020\b\"\004\bL\020\fR$\020N\032\0020M2\006\020\031\032\0020M@FX\016¢\006\016\n\000\032\004\bO\020P\"\004\bQ\020RR\021\020\002\032\0020\003¢\006\b\n\000\032\004\bS\020T¨\006\001"}, d2 = {"Lcom/angcyo/tablayout/DslTabIndicator;", "Lcom/angcyo/tablayout/DslGradientDrawable;", "tabLayout", "Lcom/angcyo/tablayout/DslTabLayout;", "(Lcom/angcyo/tablayout/DslTabLayout;)V", "_indicatorDrawStyle", "", "get_indicatorDrawStyle", "()I", "_targetIndex", "get_targetIndex", "set_targetIndex", "(I)V", "currentIndex", "getCurrentIndex", "setCurrentIndex", "ignoreChildPadding", "", "getIgnoreChildPadding", "()Z", "setIgnoreChildPadding", "(Z)V", "indicatorAnim", "getIndicatorAnim", "setIndicatorAnim", "value", "indicatorColor", "getIndicatorColor", "setIndicatorColor", "indicatorContentId", "getIndicatorContentId", "setIndicatorContentId", "indicatorContentIndex", "getIndicatorContentIndex", "setIndicatorContentIndex", "Landroid/graphics/drawable/Drawable;", "indicatorDrawable", "getIndicatorDrawable", "()Landroid/graphics/drawable/Drawable;", "setIndicatorDrawable", "(Landroid/graphics/drawable/Drawable;)V", "indicatorEnableFlash", "getIndicatorEnableFlash", "setIndicatorEnableFlash", "indicatorEnableFlashClip", "getIndicatorEnableFlashClip", "setIndicatorEnableFlashClip", "indicatorEnableFlow", "getIndicatorEnableFlow", "setIndicatorEnableFlow", "indicatorFlowStep", "getIndicatorFlowStep", "setIndicatorFlowStep", "indicatorGravity", "getIndicatorGravity", "setIndicatorGravity", "indicatorHeight", "getIndicatorHeight", "setIndicatorHeight", "indicatorHeightOffset", "getIndicatorHeightOffset", "setIndicatorHeightOffset", "indicatorStyle", "getIndicatorStyle", "setIndicatorStyle", "indicatorWidth", "getIndicatorWidth", "setIndicatorWidth", "indicatorWidthOffset", "getIndicatorWidthOffset", "setIndicatorWidthOffset", "indicatorXOffset", "getIndicatorXOffset", "setIndicatorXOffset", "indicatorYOffset", "getIndicatorYOffset", "setIndicatorYOffset", "", "positionOffset", "getPositionOffset", "()F", "setPositionOffset", "(F)V", "getTabLayout", "()Lcom/angcyo/tablayout/DslTabLayout;", "_childConvexHeight", "index", "draw", "", "canvas", "Landroid/graphics/Canvas;", "drawHorizontal", "drawIndicator", "indicator", "l", "t", "r", "b", "offset", "drawIndicatorClipHorizontal", "endWidth", "drawIndicatorClipVertical", "endHeight", "drawVertical", "getChildTargetHeight", "childView", "Landroid/view/View;", "getChildTargetPaddingBottom", "getChildTargetPaddingLeft", "getChildTargetPaddingRight", "getChildTargetPaddingTop", "getChildTargetWidth", "getChildTargetX", "gravity", "getChildTargetY", "getIndicatorDrawHeight", "getIndicatorDrawWidth", "indicatorContentView", "initAttribute", "context", "Landroid/content/Context;", "attributeSet", "Landroid/util/AttributeSet;", "targetChildView", "onChildView", "Lkotlin/Function2;", "Lkotlin/ParameterName;", "name", "contentChildView", "tintDrawableColor", "drawable", "color", "updateOriginDrawable", "Landroid/graphics/drawable/GradientDrawable;", "Companion", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public class DslTabIndicator extends DslGradientDrawable {
  public static final Companion Companion = new Companion(null);
  
  public static final int INDICATOR_GRAVITY_CENTER = 4;
  
  public static final int INDICATOR_GRAVITY_END = 2;
  
  public static final int INDICATOR_GRAVITY_START = 1;
  
  public static final int INDICATOR_STYLE_BOTTOM = 2;
  
  public static final int INDICATOR_STYLE_CENTER = 4;
  
  public static final int INDICATOR_STYLE_FOREGROUND = 4096;
  
  public static final int INDICATOR_STYLE_NONE = 0;
  
  public static final int INDICATOR_STYLE_TOP = 1;
  
  public static final int NO_COLOR = -2;
  
  private int _targetIndex;
  
  private int currentIndex;
  
  private boolean ignoreChildPadding;
  
  private boolean indicatorAnim;
  
  private int indicatorColor;
  
  private int indicatorContentId;
  
  private int indicatorContentIndex;
  
  private Drawable indicatorDrawable;
  
  private boolean indicatorEnableFlash;
  
  private boolean indicatorEnableFlashClip;
  
  private boolean indicatorEnableFlow;
  
  private int indicatorFlowStep;
  
  private int indicatorGravity;
  
  private int indicatorHeight;
  
  private int indicatorHeightOffset;
  
  private int indicatorStyle;
  
  private int indicatorWidth;
  
  private int indicatorWidthOffset;
  
  private int indicatorXOffset;
  
  private int indicatorYOffset;
  
  private float positionOffset;
  
  private final DslTabLayout tabLayout;
  
  public DslTabIndicator(DslTabLayout paramDslTabLayout) {
    this.tabLayout = paramDslTabLayout;
    this.indicatorGravity = 4;
    this.indicatorEnableFlashClip = true;
    this.indicatorFlowStep = 1;
    this.indicatorColor = -2;
    this.indicatorContentIndex = -1;
    this.indicatorContentId = -1;
    this.indicatorAnim = true;
    this.ignoreChildPadding = true;
    setCallback((Drawable.Callback)paramDslTabLayout);
    this.currentIndex = -1;
    this._targetIndex = -1;
  }
  
  public final int _childConvexHeight(int paramInt) {
    if (getAttachView() instanceof ViewGroup) {
      View view = getAttachView();
      Intrinsics.checkNotNull(view, "null cannot be cast to non-null type android.view.ViewGroup");
      ViewGroup.LayoutParams layoutParams = ((ViewGroup)view).getChildAt(paramInt).getLayoutParams();
      if (layoutParams instanceof DslTabLayout.LayoutParams) {
        DslTabLayout.LayoutParams layoutParams1 = (DslTabLayout.LayoutParams)layoutParams;
      } else {
        layoutParams = null;
      } 
      if (layoutParams != null)
        return layoutParams.getLayoutConvexHeight(); 
    } 
    return 0;
  }
  
  public void draw(Canvas paramCanvas) {
    Intrinsics.checkNotNullParameter(paramCanvas, "canvas");
    if (isVisible() && get_indicatorDrawStyle() != 0 && this.indicatorDrawable != null)
      if (this.tabLayout.isHorizontal()) {
        drawHorizontal(paramCanvas);
      } else {
        drawVertical(paramCanvas);
      }  
  }
  
  public final void drawHorizontal(Canvas paramCanvas) {
    Intrinsics.checkNotNullParameter(paramCanvas, "canvas");
    int m = this.tabLayout.getDslSelector().getVisibleViewList().size();
    int i = this.currentIndex;
    int j = this._targetIndex;
    int k = i;
    if (j >= 0) {
      k = i;
      if (j < m)
        k = Math.max(0, i); 
    } 
    if (k >= 0 && k < m) {
      int i1;
      int i4;
      j = getChildTargetX$default(this, k, 0, 2, (Object)null);
      i = getIndicatorDrawWidth(k);
      int i7 = getIndicatorDrawHeight(k);
      int i3 = j - i / 2 + this.indicatorXOffset;
      int n = getChildTargetX$default(this, this._targetIndex, 0, 2, (Object)null);
      int i2 = getIndicatorDrawWidth(this._targetIndex);
      int i6 = n - i2 / 2 + this.indicatorXOffset;
      n = this._targetIndex;
      if (n >= 0 && n < m && n != k) {
        int i8 = getIndicatorDrawHeight(n);
        if (this.indicatorEnableFlash) {
          float f1 = i;
          float f3 = true;
          float f2 = this.positionOffset;
          i1 = (int)(f1 * (f3 - f2));
          n = (int)(i2 * f2);
          j = j - i1 / 2 + this.indicatorXOffset;
          int i10 = i;
        } else {
          if (this.indicatorEnableFlow && Math.abs(this._targetIndex - k) <= this.indicatorFlowStep) {
            if (this._targetIndex > k) {
              n = i6 - i3;
              float f1 = this.positionOffset;
              if (f1 >= 0.5D) {
                j = (int)(i3 + n * (f1 - 0.5D) / 0.5F);
              } else {
                j = i3;
              } 
              n += i2;
            } else {
              j = i3 - i6;
              n = j + i;
              float f1 = this.positionOffset;
              if (f1 >= 0.5D) {
                j = i6;
              } else {
                j = (int)(i3 - j * f1 / 0.5F);
              } 
            } 
            float f = this.positionOffset;
            if (f >= 0.5D) {
              i1 = (int)(n - (n - i2) * (f - 0.5D) / 0.5F);
            } else {
              i1 = (int)(i + (n - i) * f / 0.5F);
            } 
            n = i;
          } else {
            float f;
            n = i;
            if (this._targetIndex > k) {
              f = i3 + (i6 - i3) * this.positionOffset;
            } else {
              f = i3 - (i3 - i6) * this.positionOffset;
            } 
            j = (int)f;
            i1 = (int)(n + (i2 - n) * this.positionOffset);
          } 
          n = i;
          n = i2;
        } 
        i4 = i;
        int i9 = (int)((i8 - i7) * this.positionOffset);
        i8 = n;
        i4 = j;
        n = i9;
        j = i8;
      } else {
        i1 = i;
        n = 0;
        i4 = i3;
        j = i2;
      } 
      int i5 = i;
      i = get_indicatorDrawStyle();
      if (i != 1) {
        if (i != 2) {
          i = getPaddingTop() + getViewDrawHeight() / 2 - i7 / 2 + this.indicatorYOffset - n + (this.tabLayout.get_maxConvexHeight() - _childConvexHeight(k)) / 2;
        } else {
          i = getViewHeight() - i7 - this.indicatorYOffset;
        } 
      } else {
        i = this.indicatorYOffset;
      } 
      Drawable drawable = this.indicatorDrawable;
      if (drawable != null)
        if (this.indicatorEnableFlash) {
          if (this.indicatorEnableFlashClip) {
            drawIndicatorClipHorizontal(drawable, paramCanvas, i3, i, i3 + i5, i + i7 + n, i1, true - this.positionOffset);
          } else {
            drawIndicator(drawable, paramCanvas, i4, i, i4 + i1, i + i7 + n, true - this.positionOffset);
          } 
          i1 = this._targetIndex;
          if (i1 >= 0 && i1 < m)
            if (this.indicatorEnableFlashClip) {
              drawIndicatorClipHorizontal(drawable, paramCanvas, i6, i, i6 + i2, i7 + i + n, j, this.positionOffset);
            } else {
              drawIndicator(drawable, paramCanvas, i6, i, i6 + j, i7 + i + n, this.positionOffset);
            }  
        } else {
          drawIndicator(drawable, paramCanvas, i4, i, i4 + i1, i7 + i + n, true - this.positionOffset);
        }  
    } 
  }
  
  public final void drawIndicator(Drawable paramDrawable, Canvas paramCanvas, int paramInt1, int paramInt2, int paramInt3, int paramInt4, float paramFloat) {
    Intrinsics.checkNotNullParameter(paramDrawable, "indicator");
    Intrinsics.checkNotNullParameter(paramCanvas, "canvas");
    if (paramDrawable instanceof ITabIndicatorDraw) {
      paramDrawable.setBounds(paramInt1, paramInt2, paramInt3, paramInt4);
      ((ITabIndicatorDraw)paramDrawable).onDrawTabIndicator(this, paramCanvas, paramFloat);
    } else {
      paramDrawable.setBounds(0, 0, paramInt3 - paramInt1, paramInt4 - paramInt2);
      paramInt3 = paramCanvas.save();
      paramFloat = paramInt1;
      float f = paramInt2;
      try {
        paramCanvas.translate(paramFloat, f);
        paramDrawable.draw(paramCanvas);
        return;
      } finally {
        paramCanvas.restoreToCount(paramInt3);
      } 
    } 
  }
  
  public final void drawIndicatorClipHorizontal(Drawable paramDrawable, Canvas paramCanvas, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, float paramFloat) {
    Intrinsics.checkNotNullParameter(paramDrawable, "indicator");
    Intrinsics.checkNotNullParameter(paramCanvas, "canvas");
    paramCanvas.save();
    paramInt5 = (paramInt3 - paramInt1 - paramInt5) / 2;
    paramCanvas.clipRect(paramInt1 + paramInt5, paramInt2, paramInt3 - paramInt5, paramInt4);
    paramDrawable.setBounds(paramInt1, paramInt2, paramInt3, paramInt4);
    if (paramDrawable instanceof ITabIndicatorDraw) {
      ((ITabIndicatorDraw)paramDrawable).onDrawTabIndicator(this, paramCanvas, paramFloat);
    } else {
      paramDrawable.draw(paramCanvas);
    } 
    paramCanvas.restore();
  }
  
  public final void drawIndicatorClipVertical(Drawable paramDrawable, Canvas paramCanvas, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, float paramFloat) {
    Intrinsics.checkNotNullParameter(paramDrawable, "indicator");
    Intrinsics.checkNotNullParameter(paramCanvas, "canvas");
    paramCanvas.save();
    paramInt5 = (paramInt4 - paramInt2 - paramInt5) / 2;
    paramCanvas.clipRect(paramInt1, paramInt2 + paramInt5, paramInt3, paramInt4 - paramInt5);
    paramDrawable.setBounds(paramInt1, paramInt2, paramInt3, paramInt4);
    if (paramDrawable instanceof ITabIndicatorDraw) {
      ((ITabIndicatorDraw)paramDrawable).onDrawTabIndicator(this, paramCanvas, paramFloat);
    } else {
      paramDrawable.draw(paramCanvas);
    } 
    paramCanvas.restore();
  }
  
  public final void drawVertical(Canvas paramCanvas) {
    Intrinsics.checkNotNullParameter(paramCanvas, "canvas");
    int m = this.tabLayout.getDslSelector().getVisibleViewList().size();
    int i = this.currentIndex;
    int j = this._targetIndex;
    int k = i;
    if (j >= 0) {
      k = i;
      if (j < m)
        k = Math.max(0, i); 
    } 
    if (k >= 0 && k < m) {
      byte b;
      int i4;
      int i5;
      int n = getChildTargetY$default(this, k, 0, 2, (Object)null);
      int i7 = getIndicatorDrawWidth(k);
      int i6 = getIndicatorDrawHeight(k);
      int i3 = n - i6 / 2 + this.indicatorYOffset;
      int i1 = getChildTargetY$default(this, this._targetIndex, 0, 2, (Object)null);
      int i2 = getIndicatorDrawHeight(this._targetIndex);
      j = i1 - i2 / 2 + this.indicatorYOffset;
      i = this._targetIndex;
      if (i >= 0 && i < m && i != k) {
        i4 = getIndicatorDrawWidth(i);
        if (this.indicatorEnableFlash) {
          float f2 = i6;
          float f1 = true;
          float f3 = this.positionOffset;
          i = (int)(f2 * (f1 - f3));
          b = (int)(i2 * f3);
          int i10 = i / 2;
          int i9 = this.indicatorXOffset;
          n = n - i10 + i9;
          i1 = i1 - b / 2 + i9;
        } else {
          if (this.indicatorEnableFlow && Math.abs(this._targetIndex - k) <= this.indicatorFlowStep) {
            if (this._targetIndex > k) {
              i = j - i3;
              n = i + i2;
              float f1 = this.positionOffset;
              if (f1 >= 0.5D) {
                i = (int)(i3 + i * (f1 - 0.5D) / 0.5F);
              } else {
                i = i3;
              } 
            } else {
              i = i3 - j;
              n = i + i6;
              float f1 = this.positionOffset;
              if (f1 >= 0.5D) {
                i = j;
              } else {
                i = (int)(i3 - i * f1 / 0.5F);
              } 
            } 
            float f = this.positionOffset;
            if (f >= 0.5D) {
              n = (int)(n - (n - i2) * (f - 0.5D) / 0.5F);
            } else {
              n = (int)(i6 + (n - i6) * f / 0.5F);
            } 
            i1 = n;
            n = i;
            i = i1;
          } else {
            float f;
            if (this._targetIndex > k) {
              f = i3 + (j - i3) * this.positionOffset;
            } else {
              f = i3 - (i3 - j) * this.positionOffset;
            } 
            n = (int)f;
            i = (int)(i6 + (i2 - i6) * this.positionOffset);
          } 
          b = i2;
          i1 = j;
        } 
        i4 = (int)((i4 - i7) * this.positionOffset);
        int i8 = b;
        b = i4;
        i4 = n;
        i5 = i;
        n = i1;
        i1 = i8;
      } else {
        b = 0;
        i5 = i6;
        i4 = i3;
        i1 = i2;
        n = j;
      } 
      i = get_indicatorDrawStyle();
      if (i != 1) {
        if (i != 2) {
          i = getPaddingLeft() + this.indicatorXOffset + getViewDrawWidth() / 2 - i7 / 2 - (this.tabLayout.get_maxConvexHeight() - _childConvexHeight(k)) / 2;
        } else {
          i = getViewWidth() - i7 - this.indicatorXOffset;
        } 
      } else {
        i = this.indicatorXOffset;
      } 
      Drawable drawable = this.indicatorDrawable;
      if (drawable != null)
        if (this.indicatorEnableFlash) {
          if (this.indicatorEnableFlashClip) {
            drawIndicatorClipVertical(drawable, paramCanvas, i, i3, i + i7 + b, i3 + i6, i5, true - this.positionOffset);
          } else {
            drawIndicator(drawable, paramCanvas, i, i4, i + i7 + b, i4 + i5, true - this.positionOffset);
          } 
          i3 = this._targetIndex;
          if (i3 >= 0 && i3 < m)
            if (this.indicatorEnableFlashClip) {
              drawIndicatorClipVertical(drawable, paramCanvas, i, j, i + i7 + b, j + i2, i1, this.positionOffset);
            } else {
              drawIndicator(drawable, paramCanvas, i, n, i + i7 + b, n + i1, this.positionOffset);
            }  
        } else {
          drawIndicator(drawable, paramCanvas, i, i4, i + i7 + b, i4 + i5, true - this.positionOffset);
        }  
    } 
  }
  
  public int getChildTargetHeight(View paramView) {
    int i;
    Intrinsics.checkNotNullParameter(paramView, "childView");
    if (this.ignoreChildPadding) {
      i = LibExKt.getViewDrawHeight(paramView);
    } else {
      i = paramView.getMeasuredHeight();
    } 
    return i;
  }
  
  public int getChildTargetPaddingBottom(View paramView) {
    boolean bool;
    Intrinsics.checkNotNullParameter(paramView, "childView");
    if (this.ignoreChildPadding) {
      bool = paramView.getPaddingBottom();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public int getChildTargetPaddingLeft(View paramView) {
    boolean bool;
    Intrinsics.checkNotNullParameter(paramView, "childView");
    if (this.ignoreChildPadding) {
      bool = paramView.getPaddingLeft();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public int getChildTargetPaddingRight(View paramView) {
    boolean bool;
    Intrinsics.checkNotNullParameter(paramView, "childView");
    if (this.ignoreChildPadding) {
      bool = paramView.getPaddingRight();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public int getChildTargetPaddingTop(View paramView) {
    boolean bool;
    Intrinsics.checkNotNullParameter(paramView, "childView");
    if (this.ignoreChildPadding) {
      bool = paramView.getPaddingTop();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public int getChildTargetWidth(View paramView) {
    int i;
    Intrinsics.checkNotNullParameter(paramView, "childView");
    if (this.ignoreChildPadding) {
      i = LibExKt.getViewDrawWidth(paramView);
    } else {
      i = paramView.getMeasuredWidth();
    } 
    return i;
  }
  
  public int getChildTargetX(int paramInt1, int paramInt2) {
    boolean bool;
    Ref.IntRef intRef = new Ref.IntRef();
    if (paramInt1 > 0) {
      bool = this.tabLayout.getMaxWidth();
    } else {
      bool = false;
    } 
    intRef.element = bool;
    targetChildView(paramInt1, new DslTabIndicator$getChildTargetX$1(paramInt2, this));
    return intRef.element;
  }
  
  public int getChildTargetY(int paramInt1, int paramInt2) {
    boolean bool;
    Ref.IntRef intRef = new Ref.IntRef();
    if (paramInt1 > 0) {
      bool = this.tabLayout.getMaxHeight();
    } else {
      bool = false;
    } 
    intRef.element = bool;
    targetChildView(paramInt1, new DslTabIndicator$getChildTargetY$1(paramInt2, this));
    return intRef.element;
  }
  
  public final int getCurrentIndex() {
    return this.currentIndex;
  }
  
  public final boolean getIgnoreChildPadding() {
    return this.ignoreChildPadding;
  }
  
  public final boolean getIndicatorAnim() {
    return this.indicatorAnim;
  }
  
  public final int getIndicatorColor() {
    return this.indicatorColor;
  }
  
  public final int getIndicatorContentId() {
    return this.indicatorContentId;
  }
  
  public final int getIndicatorContentIndex() {
    return this.indicatorContentIndex;
  }
  
  public int getIndicatorDrawHeight(int paramInt) {
    int i = this.indicatorHeight;
    if (i != -2) {
      if (i != -1) {
        paramInt = i;
      } else {
        View view = (View)CollectionsKt.getOrNull(this.tabLayout.getDslSelector().getVisibleViewList(), paramInt);
        paramInt = i;
        if (view != null)
          paramInt = view.getMeasuredHeight(); 
      } 
    } else {
      View view = (View)CollectionsKt.getOrNull(this.tabLayout.getDslSelector().getVisibleViewList(), paramInt);
      paramInt = i;
      if (view != null) {
        View view1 = indicatorContentView(view);
        if (view1 != null)
          view = view1; 
        paramInt = getChildTargetHeight(view);
      } 
    } 
    return paramInt + this.indicatorHeightOffset;
  }
  
  public int getIndicatorDrawWidth(int paramInt) {
    int i = this.indicatorWidth;
    if (i != -2) {
      if (i != -1) {
        paramInt = i;
      } else {
        View view = (View)CollectionsKt.getOrNull(this.tabLayout.getDslSelector().getVisibleViewList(), paramInt);
        paramInt = i;
        if (view != null)
          paramInt = view.getMeasuredWidth(); 
      } 
    } else {
      View view = (View)CollectionsKt.getOrNull(this.tabLayout.getDslSelector().getVisibleViewList(), paramInt);
      paramInt = i;
      if (view != null) {
        View view1 = indicatorContentView(view);
        if (view1 != null)
          view = view1; 
        paramInt = getChildTargetWidth(view);
      } 
    } 
    return paramInt + this.indicatorWidthOffset;
  }
  
  public final Drawable getIndicatorDrawable() {
    return this.indicatorDrawable;
  }
  
  public final boolean getIndicatorEnableFlash() {
    return this.indicatorEnableFlash;
  }
  
  public final boolean getIndicatorEnableFlashClip() {
    return this.indicatorEnableFlashClip;
  }
  
  public final boolean getIndicatorEnableFlow() {
    return this.indicatorEnableFlow;
  }
  
  public final int getIndicatorFlowStep() {
    return this.indicatorFlowStep;
  }
  
  public final int getIndicatorGravity() {
    return this.indicatorGravity;
  }
  
  public final int getIndicatorHeight() {
    return this.indicatorHeight;
  }
  
  public final int getIndicatorHeightOffset() {
    return this.indicatorHeightOffset;
  }
  
  public final int getIndicatorStyle() {
    return this.indicatorStyle;
  }
  
  public final int getIndicatorWidth() {
    return this.indicatorWidth;
  }
  
  public final int getIndicatorWidthOffset() {
    return this.indicatorWidthOffset;
  }
  
  public final int getIndicatorXOffset() {
    return this.indicatorXOffset;
  }
  
  public final int getIndicatorYOffset() {
    return this.indicatorYOffset;
  }
  
  public final float getPositionOffset() {
    return this.positionOffset;
  }
  
  public final DslTabLayout getTabLayout() {
    return this.tabLayout;
  }
  
  public final int get_indicatorDrawStyle() {
    return LibExKt.remove(this.indicatorStyle, 4096);
  }
  
  public final int get_targetIndex() {
    return this._targetIndex;
  }
  
  public View indicatorContentView(View paramView) {
    int i;
    Intrinsics.checkNotNullParameter(paramView, "childView");
    ViewGroup.LayoutParams layoutParams1 = paramView.getLayoutParams();
    Intrinsics.checkNotNull(layoutParams1, "null cannot be cast to non-null type com.angcyo.tablayout.DslTabLayout.LayoutParams");
    DslTabLayout.LayoutParams layoutParams = (DslTabLayout.LayoutParams)layoutParams1;
    if (layoutParams.getIndicatorContentId() != -1) {
      i = layoutParams.getIndicatorContentId();
    } else {
      i = this.indicatorContentId;
    } 
    if (i != -1)
      return paramView.findViewById(i); 
    if (layoutParams.getIndicatorContentIndex() >= 0) {
      i = layoutParams.getIndicatorContentIndex();
    } else {
      i = this.indicatorContentIndex;
    } 
    if (i >= 0 && paramView instanceof ViewGroup && i >= 0 && i < ((ViewGroup)paramView).getChildCount()) {
      paramView = ((ViewGroup)paramView).getChildAt(i);
    } else {
      paramView = null;
    } 
    return paramView;
  }
  
  public void initAttribute(Context paramContext, AttributeSet paramAttributeSet) {
    int[] arrayOfInt;
    Intrinsics.checkNotNullParameter(paramContext, "context");
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.DslTabLayout);
    Intrinsics.checkNotNullExpressionValue(typedArray, "obtainStyledAttributes(...)");
    setIndicatorDrawable(typedArray.getDrawable(R.styleable.DslTabLayout_tab_indicator_drawable));
    setIndicatorColor(typedArray.getColor(R.styleable.DslTabLayout_tab_indicator_color, this.indicatorColor));
    int j = R.styleable.DslTabLayout_tab_indicator_style;
    if (this.tabLayout.isHorizontal()) {
      i = 2;
    } else {
      i = 1;
    } 
    this.indicatorStyle = typedArray.getInt(j, i);
    this.indicatorGravity = typedArray.getInt(R.styleable.DslTabLayout_tab_indicator_gravity, this.indicatorGravity);
    boolean bool = LibExKt.have(this.indicatorStyle, 4096);
    j = -1;
    if (bool) {
      int k = R.styleable.DslTabLayout_tab_indicator_width;
      if (this.tabLayout.isHorizontal()) {
        i = -1;
      } else {
        i = LibExKt.getDpi() * 3;
      } 
      this.indicatorWidth = typedArray.getLayoutDimension(k, i);
      k = R.styleable.DslTabLayout_tab_indicator_height;
      i = j;
      if (this.tabLayout.isHorizontal())
        i = LibExKt.getDpi() * 3; 
      this.indicatorHeight = typedArray.getLayoutDimension(k, i);
      j = R.styleable.DslTabLayout_tab_indicator_x_offset;
      if (this.tabLayout.isHorizontal()) {
        i = 0;
      } else {
        i = LibExKt.getDpi() * 2;
      } 
      this.indicatorXOffset = typedArray.getDimensionPixelOffset(j, i);
      j = R.styleable.DslTabLayout_tab_indicator_y_offset;
      if (this.tabLayout.isHorizontal()) {
        i = LibExKt.getDpi() * 2;
      } else {
        i = 0;
      } 
      this.indicatorYOffset = typedArray.getDimensionPixelOffset(j, i);
    } else {
      if (this.tabLayout.isHorizontal()) {
        this.indicatorWidth = -1;
        this.indicatorHeight = -1;
      } else {
        this.indicatorHeight = -1;
        this.indicatorWidth = -1;
      } 
      this.indicatorWidth = typedArray.getLayoutDimension(R.styleable.DslTabLayout_tab_indicator_width, this.indicatorWidth);
      this.indicatorHeight = typedArray.getLayoutDimension(R.styleable.DslTabLayout_tab_indicator_height, this.indicatorHeight);
      this.indicatorXOffset = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_indicator_x_offset, this.indicatorXOffset);
      this.indicatorYOffset = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_indicator_y_offset, this.indicatorYOffset);
    } 
    this.ignoreChildPadding = typedArray.getBoolean(R.styleable.DslTabLayout_tab_indicator_ignore_child_padding, LibExKt.have(this.indicatorStyle, 4) ^ true);
    this.indicatorFlowStep = typedArray.getInt(R.styleable.DslTabLayout_tab_indicator_flow_step, this.indicatorFlowStep);
    this.indicatorEnableFlow = typedArray.getBoolean(R.styleable.DslTabLayout_tab_indicator_enable_flow, this.indicatorEnableFlow);
    this.indicatorEnableFlash = typedArray.getBoolean(R.styleable.DslTabLayout_tab_indicator_enable_flash, this.indicatorEnableFlash);
    this.indicatorEnableFlashClip = typedArray.getBoolean(R.styleable.DslTabLayout_tab_indicator_enable_flash_clip, this.indicatorEnableFlashClip);
    this.indicatorWidthOffset = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_indicator_width_offset, this.indicatorWidthOffset);
    this.indicatorHeightOffset = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_indicator_height_offset, this.indicatorHeightOffset);
    this.indicatorContentIndex = typedArray.getInt(R.styleable.DslTabLayout_tab_indicator_content_index, this.indicatorContentIndex);
    this.indicatorContentId = typedArray.getResourceId(R.styleable.DslTabLayout_tab_indicator_content_id, this.indicatorContentId);
    this.indicatorAnim = typedArray.getBoolean(R.styleable.DslTabLayout_tab_indicator_anim, this.indicatorAnim);
    setGradientShape(typedArray.getInt(R.styleable.DslTabLayout_tab_indicator_shape, getGradientShape()));
    setGradientSolidColor(typedArray.getColor(R.styleable.DslTabLayout_tab_indicator_solid_color, getGradientSolidColor()));
    setGradientStrokeColor(typedArray.getColor(R.styleable.DslTabLayout_tab_indicator_stroke_color, getGradientStrokeColor()));
    setGradientStrokeWidth(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_indicator_stroke_width, getGradientStrokeWidth()));
    setGradientDashWidth(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_indicator_dash_width, (int)getGradientDashWidth()));
    setGradientDashGap(typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_indicator_dash_gap, (int)getGradientDashGap()));
    int i = typedArray.getDimensionPixelOffset(R.styleable.DslTabLayout_tab_indicator_radius, 0);
    if (i > 0) {
      Arrays.fill(getGradientRadii(), i);
    } else {
      String str = typedArray.getString(R.styleable.DslTabLayout_tab_indicator_radii);
      if (str != null)
        _fillRadii(getGradientRadii(), str); 
    } 
    String str2 = typedArray.getString(R.styleable.DslTabLayout_tab_indicator_gradient_colors);
    String str1 = str2;
    if (str1 == null || str1.length() == 0) {
      j = typedArray.getColor(R.styleable.DslTabLayout_tab_indicator_gradient_start_color, 0);
      i = typedArray.getColor(R.styleable.DslTabLayout_tab_indicator_gradient_end_color, 0);
      if (j != i) {
        arrayOfInt = new int[] { j, i };
      } else {
        arrayOfInt = getGradientColors();
      } 
    } else {
      int[] arrayOfInt1 = _fillColor(str2);
      arrayOfInt = arrayOfInt1;
      if (arrayOfInt1 == null)
        arrayOfInt = getGradientColors(); 
    } 
    setGradientColors(arrayOfInt);
    typedArray.recycle();
    if (this.indicatorDrawable == null && isValidConfig())
      updateOriginDrawable(); 
  }
  
  public final void setCurrentIndex(int paramInt) {
    this.currentIndex = paramInt;
  }
  
  public final void setIgnoreChildPadding(boolean paramBoolean) {
    this.ignoreChildPadding = paramBoolean;
  }
  
  public final void setIndicatorAnim(boolean paramBoolean) {
    this.indicatorAnim = paramBoolean;
  }
  
  public final void setIndicatorColor(int paramInt) {
    this.indicatorColor = paramInt;
    setIndicatorDrawable(this.indicatorDrawable);
  }
  
  public final void setIndicatorContentId(int paramInt) {
    this.indicatorContentId = paramInt;
  }
  
  public final void setIndicatorContentIndex(int paramInt) {
    this.indicatorContentIndex = paramInt;
  }
  
  public final void setIndicatorDrawable(Drawable paramDrawable) {
    this.indicatorDrawable = tintDrawableColor(paramDrawable, this.indicatorColor);
  }
  
  public final void setIndicatorEnableFlash(boolean paramBoolean) {
    this.indicatorEnableFlash = paramBoolean;
  }
  
  public final void setIndicatorEnableFlashClip(boolean paramBoolean) {
    this.indicatorEnableFlashClip = paramBoolean;
  }
  
  public final void setIndicatorEnableFlow(boolean paramBoolean) {
    this.indicatorEnableFlow = paramBoolean;
  }
  
  public final void setIndicatorFlowStep(int paramInt) {
    this.indicatorFlowStep = paramInt;
  }
  
  public final void setIndicatorGravity(int paramInt) {
    this.indicatorGravity = paramInt;
  }
  
  public final void setIndicatorHeight(int paramInt) {
    this.indicatorHeight = paramInt;
  }
  
  public final void setIndicatorHeightOffset(int paramInt) {
    this.indicatorHeightOffset = paramInt;
  }
  
  public final void setIndicatorStyle(int paramInt) {
    this.indicatorStyle = paramInt;
  }
  
  public final void setIndicatorWidth(int paramInt) {
    this.indicatorWidth = paramInt;
  }
  
  public final void setIndicatorWidthOffset(int paramInt) {
    this.indicatorWidthOffset = paramInt;
  }
  
  public final void setIndicatorXOffset(int paramInt) {
    this.indicatorXOffset = paramInt;
  }
  
  public final void setIndicatorYOffset(int paramInt) {
    this.indicatorYOffset = paramInt;
  }
  
  public final void setPositionOffset(float paramFloat) {
    this.positionOffset = paramFloat;
    invalidateSelf();
  }
  
  public final void set_targetIndex(int paramInt) {
    this._targetIndex = paramInt;
  }
  
  public void targetChildView(int paramInt, Function2<? super View, ? super View, Unit> paramFunction2) {
    Intrinsics.checkNotNullParameter(paramFunction2, "onChildView");
    View view = (View)CollectionsKt.getOrNull(this.tabLayout.getDslSelector().getVisibleViewList(), paramInt);
    if (view != null)
      paramFunction2.invoke(view, indicatorContentView(view)); 
  }
  
  public Drawable tintDrawableColor(Drawable paramDrawable, int paramInt) {
    Drawable drawable = paramDrawable;
    if (paramDrawable != null)
      if (paramInt == -2) {
        drawable = paramDrawable;
      } else {
        drawable = LibExKt.tintDrawableColor(paramDrawable, paramInt);
      }  
    return drawable;
  }
  
  public GradientDrawable updateOriginDrawable() {
    GradientDrawable gradientDrawable = super.updateOriginDrawable();
    setIndicatorDrawable(getOriginDrawable());
    return gradientDrawable;
  }
  
  @Metadata(d1 = {"\000\024\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\b\n\002\b\t\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002R\016\020\003\032\0020\004XT¢\006\002\n\000R\016\020\005\032\0020\004XT¢\006\002\n\000R\016\020\006\032\0020\004XT¢\006\002\n\000R\016\020\007\032\0020\004XT¢\006\002\n\000R\016\020\b\032\0020\004XT¢\006\002\n\000R\016\020\t\032\0020\004XT¢\006\002\n\000R\016\020\n\032\0020\004XT¢\006\002\n\000R\016\020\013\032\0020\004XT¢\006\002\n\000R\016\020\f\032\0020\004XT¢\006\002\n\000¨\006\r"}, d2 = {"Lcom/angcyo/tablayout/DslTabIndicator$Companion;", "", "()V", "INDICATOR_GRAVITY_CENTER", "", "INDICATOR_GRAVITY_END", "INDICATOR_GRAVITY_START", "INDICATOR_STYLE_BOTTOM", "INDICATOR_STYLE_CENTER", "INDICATOR_STYLE_FOREGROUND", "INDICATOR_STYLE_NONE", "INDICATOR_STYLE_TOP", "NO_COLOR", "TabLayout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
  }
  
  @Metadata(d1 = {"\000\020\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002\020\000\032\0020\0012\006\020\002\032\0020\0032\b\020\004\032\004\030\0010\003H\n¢\006\002\b\005"}, d2 = {"<anonymous>", "", "childView", "Landroid/view/View;", "contentChildView", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabIndicator$getChildTargetX$1 extends Lambda implements Function2<View, View, Unit> {
    final int $gravity;
    
    final Ref.IntRef $result;
    
    final DslTabIndicator this$0;
    
    DslTabIndicator$getChildTargetX$1(int param1Int, DslTabIndicator param1DslTabIndicator) {
      super(2);
    }
    
    public final void invoke(View param1View1, View param1View2) {
      int i;
      Intrinsics.checkNotNullParameter(param1View1, "childView");
      Ref.IntRef intRef = this.$result;
      if (param1View2 == null) {
        i = this.$gravity;
        if (i != 1) {
          if (i != 2) {
            i = param1View1.getLeft() + DslTabIndicator.this.getChildTargetPaddingLeft(param1View1) + DslTabIndicator.this.getChildTargetWidth(param1View1) / 2;
          } else {
            i = param1View1.getRight();
          } 
        } else {
          i = param1View1.getLeft();
        } 
      } else {
        int j;
        i = this.$gravity;
        if (i != 1) {
          if (i != 2) {
            i = param1View1.getLeft() + param1View2.getLeft() + DslTabIndicator.this.getChildTargetPaddingLeft(param1View2);
            j = DslTabIndicator.this.getChildTargetWidth(param1View2) / 2;
          } else {
            i = param1View1.getLeft();
            j = param1View2.getRight();
          } 
        } else {
          i = param1View1.getLeft();
          j = param1View2.getLeft();
        } 
        i = j + i;
      } 
      intRef.element = i;
    }
  }
  
  @Metadata(d1 = {"\000\020\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002\020\000\032\0020\0012\006\020\002\032\0020\0032\b\020\004\032\004\030\0010\003H\n¢\006\002\b\005"}, d2 = {"<anonymous>", "", "childView", "Landroid/view/View;", "contentChildView", "invoke"}, k = 3, mv = {1, 9, 0}, xi = 48)
  static final class DslTabIndicator$getChildTargetY$1 extends Lambda implements Function2<View, View, Unit> {
    final int $gravity;
    
    final Ref.IntRef $result;
    
    final DslTabIndicator this$0;
    
    DslTabIndicator$getChildTargetY$1(int param1Int, DslTabIndicator param1DslTabIndicator) {
      super(2);
    }
    
    public final void invoke(View param1View1, View param1View2) {
      int j;
      Intrinsics.checkNotNullParameter(param1View1, "childView");
      Ref.IntRef intRef = this.$result;
      if (param1View2 == null) {
        i = this.$gravity;
        if (i != 1) {
          if (i != 2) {
            j = param1View1.getTop() + DslTabIndicator.this.getChildTargetPaddingTop(param1View1);
            i = DslTabIndicator.this.getChildTargetHeight(param1View1) / 2;
          } else {
            i = param1View1.getBottom();
            intRef.element = i;
          } 
        } else {
          i = param1View1.getTop();
          intRef.element = i;
        } 
      } else {
        i = this.$gravity;
        if (i != 1) {
          if (i != 2) {
            j = param1View1.getTop() + param1View2.getTop() + DslTabIndicator.this.getChildTargetPaddingTop(param1View2);
            i = DslTabIndicator.this.getChildTargetHeight(param1View2) / 2;
          } else {
            j = param1View1.getTop();
            i = param1View1.getBottom();
            i = j + i;
          } 
        } else {
          j = param1View1.getTop();
          i = param1View2.getTop();
        } 
        i += j;
        intRef.element = i;
      } 
      int i = j + i;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\DslTabIndicator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */