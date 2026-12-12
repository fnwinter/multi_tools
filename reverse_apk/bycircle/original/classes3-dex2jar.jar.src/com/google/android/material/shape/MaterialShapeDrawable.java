package com.google.android.material.shape;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Region;
import android.graphics.Xfermode;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Looper;
import android.util.AttributeSet;
import android.util.Log;
import androidx.core.graphics.drawable.TintAwareDrawable;
import androidx.core.util.ObjectsCompat;
import androidx.dynamicanimation.animation.FloatPropertyCompat;
import androidx.dynamicanimation.animation.SpringAnimation;
import androidx.dynamicanimation.animation.SpringForce;
import com.google.android.material.R;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.drawable.DrawableUtils;
import com.google.android.material.elevation.ElevationOverlayProvider;
import com.google.android.material.math.MathUtils;
import com.google.android.material.shadow.ShadowRenderer;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.BitSet;

public class MaterialShapeDrawable extends Drawable implements TintAwareDrawable, Shapeable {
  private static final SpringAnimatedCornerSizeProperty[] CORNER_SIZES_IN_PX;
  
  static final ShapeAppearanceModel DEFAULT_INTERPOLATION_START_SHAPE_APPEARANCE_MODEL;
  
  public static final int SHADOW_COMPAT_MODE_ALWAYS = 2;
  
  public static final int SHADOW_COMPAT_MODE_DEFAULT = 0;
  
  public static final int SHADOW_COMPAT_MODE_NEVER = 1;
  
  private static final float SHADOW_OFFSET_MULTIPLIER = 0.25F;
  
  private static final float SHADOW_RADIUS_MULTIPLIER = 0.75F;
  
  private static final String TAG = "MaterialShapeDrawable";
  
  private static final Paint clearPaint;
  
  private boolean boundsIsEmpty;
  
  private final BitSet containsIncompatibleShadowOp;
  
  private final ShapePath.ShadowCompatOperation[] cornerShadowOperation;
  
  SpringAnimation[] cornerSpringAnimations;
  
  private SpringForce cornerSpringForce;
  
  private MaterialShapeDrawableState drawableState;
  
  private final ShapePath.ShadowCompatOperation[] edgeShadowOperation;
  
  private final Paint fillPaint;
  
  private final RectF insetRectF;
  
  private final Matrix matrix;
  
  private OnCornerSizeChangeListener onCornerSizeChangeListener;
  
  private final Path path;
  
  private final RectF pathBounds;
  
  private boolean pathDirty;
  
  private final Path pathInsetByStroke;
  
  private final ShapeAppearancePathProvider pathProvider;
  
  private final ShapeAppearancePathProvider.PathListener pathShadowListener;
  
  private final RectF rectF;
  
  private int resolvedTintColor;
  
  private final Region scratchRegion;
  
  private boolean shadowBitmapDrawingEnable;
  
  private final ShadowRenderer shadowRenderer;
  
  private float[] springAnimatedCornerSizes;
  
  private float[] springAnimatedStrokeCornerSizes;
  
  private final ShapeAppearanceModel.CornerSizeUnaryOperator strokeInsetCornerSizeUnaryOperator;
  
  private final Paint strokePaint;
  
  private boolean strokePathDirty;
  
  private ShapeAppearanceModel strokeShapeAppearanceModel;
  
  private PorterDuffColorFilter strokeTintFilter;
  
  private PorterDuffColorFilter tintFilter;
  
  private final Region transparentRegion;
  
  static {
    ShapeAppearanceModel.Builder builder = ShapeAppearanceModel.builder();
    byte b = 0;
    DEFAULT_INTERPOLATION_START_SHAPE_APPEARANCE_MODEL = builder.setAllCorners(0, 0.0F).build();
    Paint paint = new Paint(1);
    clearPaint = paint;
    paint.setColor(-1);
    paint.setXfermode((Xfermode)new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
    CORNER_SIZES_IN_PX = new SpringAnimatedCornerSizeProperty[4];
    while (true) {
      SpringAnimatedCornerSizeProperty[] arrayOfSpringAnimatedCornerSizeProperty = CORNER_SIZES_IN_PX;
      if (b < arrayOfSpringAnimatedCornerSizeProperty.length) {
        arrayOfSpringAnimatedCornerSizeProperty[b] = new SpringAnimatedCornerSizeProperty(b);
        b++;
        continue;
      } 
      break;
    } 
  }
  
  public MaterialShapeDrawable() {
    this(new ShapeAppearanceModel());
  }
  
  public MaterialShapeDrawable(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    this(ShapeAppearanceModel.builder(paramContext, paramAttributeSet, paramInt1, paramInt2).build());
  }
  
  protected MaterialShapeDrawable(MaterialShapeDrawableState paramMaterialShapeDrawableState) {
    ShapeAppearancePathProvider shapeAppearancePathProvider;
    this.strokeInsetCornerSizeUnaryOperator = new ShapeAppearanceModel.CornerSizeUnaryOperator() {
        final MaterialShapeDrawable this$0;
        
        public CornerSize apply(CornerSize param1CornerSize) {
          if (!(param1CornerSize instanceof RelativeCornerSize))
            param1CornerSize = new AdjustedCornerSize(-MaterialShapeDrawable.this.getStrokeInsetLength(), param1CornerSize); 
          return param1CornerSize;
        }
      };
    this.cornerShadowOperation = new ShapePath.ShadowCompatOperation[4];
    this.edgeShadowOperation = new ShapePath.ShadowCompatOperation[4];
    this.containsIncompatibleShadowOp = new BitSet(8);
    this.matrix = new Matrix();
    this.path = new Path();
    this.pathInsetByStroke = new Path();
    this.rectF = new RectF();
    this.insetRectF = new RectF();
    this.transparentRegion = new Region();
    this.scratchRegion = new Region();
    Paint paint1 = new Paint(1);
    this.fillPaint = paint1;
    Paint paint2 = new Paint(1);
    this.strokePaint = paint2;
    this.shadowRenderer = new ShadowRenderer();
    if (Looper.getMainLooper().getThread() == Thread.currentThread()) {
      shapeAppearancePathProvider = ShapeAppearancePathProvider.getInstance();
    } else {
      shapeAppearancePathProvider = new ShapeAppearancePathProvider();
    } 
    this.pathProvider = shapeAppearancePathProvider;
    this.pathBounds = new RectF();
    this.shadowBitmapDrawingEnable = true;
    this.boundsIsEmpty = true;
    this.cornerSpringAnimations = new SpringAnimation[4];
    this.drawableState = paramMaterialShapeDrawableState;
    paint2.setStyle(Paint.Style.STROKE);
    paint1.setStyle(Paint.Style.FILL);
    updateTintFilter();
    updateColorsForState(getState());
    this.pathShadowListener = new ShapeAppearancePathProvider.PathListener() {
        final MaterialShapeDrawable this$0;
        
        public void onCornerPathCreated(ShapePath param1ShapePath, Matrix param1Matrix, int param1Int) {
          MaterialShapeDrawable.this.containsIncompatibleShadowOp.set(param1Int, param1ShapePath.containsIncompatibleShadowOp());
          MaterialShapeDrawable.this.cornerShadowOperation[param1Int] = param1ShapePath.createShadowCompatOperation(param1Matrix);
        }
        
        public void onEdgePathCreated(ShapePath param1ShapePath, Matrix param1Matrix, int param1Int) {
          MaterialShapeDrawable.this.containsIncompatibleShadowOp.set(param1Int + 4, param1ShapePath.containsIncompatibleShadowOp());
          MaterialShapeDrawable.this.edgeShadowOperation[param1Int] = param1ShapePath.createShadowCompatOperation(param1Matrix);
        }
      };
  }
  
  public MaterialShapeDrawable(ShapeAppearanceModel paramShapeAppearanceModel) {
    this(new MaterialShapeDrawableState(paramShapeAppearanceModel, null));
  }
  
  @Deprecated
  public MaterialShapeDrawable(ShapePathModel paramShapePathModel) {
    this(paramShapePathModel);
  }
  
  private PorterDuffColorFilter calculatePaintColorTintFilter(Paint paramPaint, boolean paramBoolean) {
    if (paramBoolean) {
      int j = paramPaint.getColor();
      int i = compositeElevationOverlayIfNeeded(j);
      this.resolvedTintColor = i;
      if (i != j)
        return new PorterDuffColorFilter(i, PorterDuff.Mode.SRC_IN); 
    } 
    return null;
  }
  
  private void calculatePath(RectF paramRectF, Path paramPath) {
    calculatePathForSize(paramRectF, paramPath);
    if (this.drawableState.scale != 1.0F) {
      this.matrix.reset();
      this.matrix.setScale(this.drawableState.scale, this.drawableState.scale, paramRectF.width() / 2.0F, paramRectF.height() / 2.0F);
      paramPath.transform(this.matrix);
    } 
    paramPath.computeBounds(this.pathBounds, true);
  }
  
  private float calculateRoundRectCornerSize(RectF paramRectF, ShapeAppearanceModel paramShapeAppearanceModel, float[] paramArrayOffloat) {
    if (paramArrayOffloat == null) {
      if (paramShapeAppearanceModel.isRoundRect(paramRectF))
        return paramShapeAppearanceModel.getTopLeftCornerSize().getCornerSize(paramRectF); 
    } else if (MathUtils.areAllElementsEqual(paramArrayOffloat) && paramShapeAppearanceModel.hasRoundedCorners()) {
      return paramArrayOffloat[0];
    } 
    return -1.0F;
  }
  
  private void calculateStrokePath() {
    updateStrokeShapeAppearanceModels();
    this.pathProvider.calculatePath(this.strokeShapeAppearanceModel, this.springAnimatedStrokeCornerSizes, this.drawableState.interpolation, getBoundsInsetByStroke(), null, this.pathInsetByStroke);
  }
  
  private PorterDuffColorFilter calculateTintColorTintFilter(ColorStateList paramColorStateList, PorterDuff.Mode paramMode, boolean paramBoolean) {
    int j = paramColorStateList.getColorForState(getState(), 0);
    int i = j;
    if (paramBoolean)
      i = compositeElevationOverlayIfNeeded(j); 
    this.resolvedTintColor = i;
    return new PorterDuffColorFilter(i, paramMode);
  }
  
  private PorterDuffColorFilter calculateTintFilter(ColorStateList paramColorStateList, PorterDuff.Mode paramMode, Paint paramPaint, boolean paramBoolean) {
    return (paramColorStateList == null || paramMode == null) ? calculatePaintColorTintFilter(paramPaint, paramBoolean) : calculateTintColorTintFilter(paramColorStateList, paramMode, paramBoolean);
  }
  
  public static MaterialShapeDrawable createWithElevationOverlay(Context paramContext) {
    return createWithElevationOverlay(paramContext, 0.0F);
  }
  
  public static MaterialShapeDrawable createWithElevationOverlay(Context paramContext, float paramFloat) {
    return createWithElevationOverlay(paramContext, paramFloat, (ColorStateList)null);
  }
  
  public static MaterialShapeDrawable createWithElevationOverlay(Context paramContext, float paramFloat, ColorStateList paramColorStateList) {
    ColorStateList colorStateList = paramColorStateList;
    if (paramColorStateList == null)
      colorStateList = ColorStateList.valueOf(MaterialColors.getColor(paramContext, R.attr.colorSurface, "MaterialShapeDrawable")); 
    MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable();
    materialShapeDrawable.initializeElevationOverlay(paramContext);
    materialShapeDrawable.setFillColor(colorStateList);
    materialShapeDrawable.setElevation(paramFloat);
    return materialShapeDrawable;
  }
  
  private void drawCompatShadow(Canvas paramCanvas) {
    if (this.containsIncompatibleShadowOp.cardinality() > 0)
      Log.w(TAG, "Compatibility shadow requested but can't be drawn for all operations in this shape."); 
    if (this.drawableState.shadowCompatOffset != 0)
      paramCanvas.drawPath(this.path, this.shadowRenderer.getShadowPaint()); 
    int i;
    for (i = 0; i < 4; i++) {
      this.cornerShadowOperation[i].draw(this.shadowRenderer, this.drawableState.shadowCompatRadius, paramCanvas);
      this.edgeShadowOperation[i].draw(this.shadowRenderer, this.drawableState.shadowCompatRadius, paramCanvas);
    } 
    if (this.shadowBitmapDrawingEnable) {
      i = getShadowOffsetX();
      int j = getShadowOffsetY();
      paramCanvas.translate(-i, -j);
      paramCanvas.drawPath(this.path, clearPaint);
      paramCanvas.translate(i, j);
    } 
  }
  
  private void drawFillShape(Canvas paramCanvas) {
    drawShape(paramCanvas, this.fillPaint, this.path, this.drawableState.shapeAppearanceModel, this.springAnimatedCornerSizes, getBoundsAsRectF());
  }
  
  private void drawShape(Canvas paramCanvas, Paint paramPaint, Path paramPath, ShapeAppearanceModel paramShapeAppearanceModel, float[] paramArrayOffloat, RectF paramRectF) {
    float f = calculateRoundRectCornerSize(paramRectF, paramShapeAppearanceModel, paramArrayOffloat);
    if (f >= 0.0F) {
      f *= this.drawableState.interpolation;
      paramCanvas.drawRoundRect(paramRectF, f, f, paramPaint);
    } else {
      paramCanvas.drawPath(paramPath, paramPaint);
    } 
  }
  
  private RectF getBoundsInsetByStroke() {
    this.insetRectF.set(getBoundsAsRectF());
    float f = getStrokeInsetLength();
    this.insetRectF.inset(f, f);
    return this.insetRectF;
  }
  
  private float getStrokeInsetLength() {
    return hasStroke() ? (this.strokePaint.getStrokeWidth() / 2.0F) : 0.0F;
  }
  
  private boolean hasCompatShadow() {
    int i = this.drawableState.shadowCompatMode;
    boolean bool = true;
    if (i != 1 && this.drawableState.shadowCompatRadius > 0) {
      boolean bool1 = bool;
      if (this.drawableState.shadowCompatMode != 2) {
        if (requiresCompatShadow())
          return bool; 
      } else {
        return bool1;
      } 
    } 
    return false;
  }
  
  private boolean hasFill() {
    return (this.drawableState.paintStyle == Paint.Style.FILL_AND_STROKE || this.drawableState.paintStyle == Paint.Style.FILL);
  }
  
  private boolean hasStroke() {
    boolean bool;
    if ((this.drawableState.paintStyle == Paint.Style.FILL_AND_STROKE || this.drawableState.paintStyle == Paint.Style.STROKE) && this.strokePaint.getStrokeWidth() > 0.0F) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void invalidateSelfIgnoreShape() {
    super.invalidateSelf();
  }
  
  private void maybeDrawCompatShadow(Canvas paramCanvas) {
    if (!hasCompatShadow())
      return; 
    paramCanvas.save();
    prepareCanvasForShadow(paramCanvas);
    if (!this.shadowBitmapDrawingEnable) {
      drawCompatShadow(paramCanvas);
      paramCanvas.restore();
      return;
    } 
    int i = (int)(this.pathBounds.width() - getBounds().width());
    int j = (int)(this.pathBounds.height() - getBounds().height());
    if (i >= 0 && j >= 0) {
      Bitmap bitmap = Bitmap.createBitmap((int)this.pathBounds.width() + this.drawableState.shadowCompatRadius * 2 + i, (int)this.pathBounds.height() + this.drawableState.shadowCompatRadius * 2 + j, Bitmap.Config.ARGB_8888);
      Canvas canvas = new Canvas(bitmap);
      float f2 = ((getBounds()).left - this.drawableState.shadowCompatRadius - i);
      float f1 = ((getBounds()).top - this.drawableState.shadowCompatRadius - j);
      canvas.translate(-f2, -f1);
      drawCompatShadow(canvas);
      paramCanvas.drawBitmap(bitmap, f2, f1, null);
      bitmap.recycle();
      paramCanvas.restore();
      return;
    } 
    throw new IllegalStateException("Invalid shadow bounds. Check that the treatments result in a valid path.");
  }
  
  private static int modulateAlpha(int paramInt1, int paramInt2) {
    return paramInt1 * (paramInt2 + (paramInt2 >>> 7)) >>> 8;
  }
  
  private void prepareCanvasForShadow(Canvas paramCanvas) {
    int i = getShadowOffsetX();
    int j = getShadowOffsetY();
    paramCanvas.translate(i, j);
  }
  
  private boolean updateColorsForState(int[] paramArrayOfint) {
    // Byte code:
    //   0: aload_0
    //   1: getfield drawableState : Lcom/google/android/material/shape/MaterialShapeDrawable$MaterialShapeDrawableState;
    //   4: getfield fillColor : Landroid/content/res/ColorStateList;
    //   7: astore #6
    //   9: iconst_1
    //   10: istore #5
    //   12: aload #6
    //   14: ifnull -> 57
    //   17: aload_0
    //   18: getfield fillPaint : Landroid/graphics/Paint;
    //   21: invokevirtual getColor : ()I
    //   24: istore_2
    //   25: aload_0
    //   26: getfield drawableState : Lcom/google/android/material/shape/MaterialShapeDrawable$MaterialShapeDrawableState;
    //   29: getfield fillColor : Landroid/content/res/ColorStateList;
    //   32: aload_1
    //   33: iload_2
    //   34: invokevirtual getColorForState : ([II)I
    //   37: istore_3
    //   38: iload_2
    //   39: iload_3
    //   40: if_icmpeq -> 57
    //   43: aload_0
    //   44: getfield fillPaint : Landroid/graphics/Paint;
    //   47: iload_3
    //   48: invokevirtual setColor : (I)V
    //   51: iconst_1
    //   52: istore #4
    //   54: goto -> 60
    //   57: iconst_0
    //   58: istore #4
    //   60: aload_0
    //   61: getfield drawableState : Lcom/google/android/material/shape/MaterialShapeDrawable$MaterialShapeDrawableState;
    //   64: getfield strokeColor : Landroid/content/res/ColorStateList;
    //   67: ifnull -> 111
    //   70: aload_0
    //   71: getfield strokePaint : Landroid/graphics/Paint;
    //   74: invokevirtual getColor : ()I
    //   77: istore_2
    //   78: aload_0
    //   79: getfield drawableState : Lcom/google/android/material/shape/MaterialShapeDrawable$MaterialShapeDrawableState;
    //   82: getfield strokeColor : Landroid/content/res/ColorStateList;
    //   85: aload_1
    //   86: iload_2
    //   87: invokevirtual getColorForState : ([II)I
    //   90: istore_3
    //   91: iload_2
    //   92: iload_3
    //   93: if_icmpeq -> 111
    //   96: aload_0
    //   97: getfield strokePaint : Landroid/graphics/Paint;
    //   100: iload_3
    //   101: invokevirtual setColor : (I)V
    //   104: iload #5
    //   106: istore #4
    //   108: goto -> 111
    //   111: iload #4
    //   113: ireturn
  }
  
  private void updateShape(int[] paramArrayOfint) {
    updateShape(paramArrayOfint, false);
  }
  
  private void updateShape(int[] paramArrayOfint, boolean paramBoolean) {
    RectF rectF = getBoundsAsRectF();
    if (this.drawableState.stateListShapeAppearanceModel != null && !rectF.isEmpty()) {
      SpringForce springForce = this.cornerSpringForce;
      boolean bool = false;
      if (springForce == null) {
        bool1 = true;
      } else {
        bool1 = false;
      } 
      boolean bool2 = paramBoolean | bool1;
      if (this.springAnimatedCornerSizes == null)
        this.springAnimatedCornerSizes = new float[4]; 
      ShapeAppearanceModel shapeAppearanceModel = this.drawableState.stateListShapeAppearanceModel.getShapeForState(paramArrayOfint);
      for (boolean bool1 = bool; bool1 < 4; bool1++) {
        float f = this.pathProvider.getCornerSizeForIndex(bool1, shapeAppearanceModel).getCornerSize(rectF);
        if (bool2)
          this.springAnimatedCornerSizes[bool1] = f; 
        SpringAnimation springAnimation = this.cornerSpringAnimations[bool1];
        if (springAnimation != null) {
          springAnimation.animateToFinalPosition(f);
          if (bool2)
            this.cornerSpringAnimations[bool1].skipToEnd(); 
        } 
      } 
      if (bool2)
        invalidateSelf(); 
    } 
  }
  
  private void updateStrokeShapeAppearanceModels() {
    this.strokeShapeAppearanceModel = getShapeAppearanceModel().withTransformedCornerSizes(this.strokeInsetCornerSizeUnaryOperator);
    float[] arrayOfFloat = this.springAnimatedCornerSizes;
    if (arrayOfFloat == null) {
      this.springAnimatedStrokeCornerSizes = null;
    } else {
      if (this.springAnimatedStrokeCornerSizes == null)
        this.springAnimatedStrokeCornerSizes = new float[arrayOfFloat.length]; 
      float f = getStrokeInsetLength();
      byte b = 0;
      while (true) {
        arrayOfFloat = this.springAnimatedCornerSizes;
        if (b < arrayOfFloat.length) {
          this.springAnimatedStrokeCornerSizes[b] = Math.max(0.0F, arrayOfFloat[b] - f);
          b++;
          continue;
        } 
        break;
      } 
    } 
  }
  
  private boolean updateTintFilter() {
    PorterDuffColorFilter porterDuffColorFilter2 = this.tintFilter;
    PorterDuffColorFilter porterDuffColorFilter1 = this.strokeTintFilter;
    ColorStateList colorStateList = this.drawableState.tintList;
    PorterDuff.Mode mode = this.drawableState.tintMode;
    Paint paint = this.fillPaint;
    boolean bool2 = true;
    this.tintFilter = calculateTintFilter(colorStateList, mode, paint, true);
    this.strokeTintFilter = calculateTintFilter(this.drawableState.strokeTintList, this.drawableState.tintMode, this.strokePaint, false);
    if (this.drawableState.useTintColorForShadow)
      this.shadowRenderer.setShadowColor(this.drawableState.tintList.getColorForState(getState(), 0)); 
    boolean bool1 = bool2;
    if (ObjectsCompat.equals(porterDuffColorFilter2, this.tintFilter))
      if (!ObjectsCompat.equals(porterDuffColorFilter1, this.strokeTintFilter)) {
        bool1 = bool2;
      } else {
        bool1 = false;
      }  
    return bool1;
  }
  
  private void updateZ() {
    float f = getZ();
    this.drawableState.shadowCompatRadius = (int)Math.ceil((0.75F * f));
    this.drawableState.shadowCompatOffset = (int)Math.ceil((f * 0.25F));
    updateTintFilter();
    invalidateSelfIgnoreShape();
  }
  
  protected final void calculatePathForSize(RectF paramRectF, Path paramPath) {
    this.pathProvider.calculatePath(this.drawableState.shapeAppearanceModel, this.springAnimatedCornerSizes, this.drawableState.interpolation, paramRectF, this.pathShadowListener, paramPath);
  }
  
  protected int compositeElevationOverlayIfNeeded(int paramInt) {
    float f1 = getZ();
    float f2 = getParentAbsoluteElevation();
    int i = paramInt;
    if (this.drawableState.elevationOverlayProvider != null)
      i = this.drawableState.elevationOverlayProvider.compositeOverlayIfNeeded(paramInt, f1 + f2); 
    return i;
  }
  
  public void draw(Canvas paramCanvas) {
    this.fillPaint.setColorFilter((ColorFilter)this.tintFilter);
    int j = this.fillPaint.getAlpha();
    this.fillPaint.setAlpha(modulateAlpha(j, this.drawableState.alpha));
    this.strokePaint.setColorFilter((ColorFilter)this.strokeTintFilter);
    this.strokePaint.setStrokeWidth(this.drawableState.strokeWidth);
    int i = this.strokePaint.getAlpha();
    this.strokePaint.setAlpha(modulateAlpha(i, this.drawableState.alpha));
    if (hasFill()) {
      if (this.pathDirty) {
        calculatePath(getBoundsAsRectF(), this.path);
        this.pathDirty = false;
      } 
      maybeDrawCompatShadow(paramCanvas);
      drawFillShape(paramCanvas);
    } 
    if (hasStroke()) {
      if (this.strokePathDirty) {
        calculateStrokePath();
        this.strokePathDirty = false;
      } 
      drawStrokeShape(paramCanvas);
    } 
    this.fillPaint.setAlpha(j);
    this.strokePaint.setAlpha(i);
  }
  
  protected void drawShape(Canvas paramCanvas, Paint paramPaint, Path paramPath, RectF paramRectF) {
    drawShape(paramCanvas, paramPaint, paramPath, this.drawableState.shapeAppearanceModel, this.springAnimatedCornerSizes, paramRectF);
  }
  
  protected void drawStrokeShape(Canvas paramCanvas) {
    drawShape(paramCanvas, this.strokePaint, this.pathInsetByStroke, this.strokeShapeAppearanceModel, this.springAnimatedStrokeCornerSizes, getBoundsInsetByStroke());
  }
  
  public int getAlpha() {
    return this.drawableState.alpha;
  }
  
  public float getBottomLeftCornerResolvedSize() {
    float[] arrayOfFloat = this.springAnimatedCornerSizes;
    return (arrayOfFloat != null) ? arrayOfFloat[2] : this.drawableState.shapeAppearanceModel.getBottomLeftCornerSize().getCornerSize(getBoundsAsRectF());
  }
  
  public float getBottomRightCornerResolvedSize() {
    float[] arrayOfFloat = this.springAnimatedCornerSizes;
    return (arrayOfFloat != null) ? arrayOfFloat[1] : this.drawableState.shapeAppearanceModel.getBottomRightCornerSize().getCornerSize(getBoundsAsRectF());
  }
  
  protected RectF getBoundsAsRectF() {
    this.rectF.set(getBounds());
    return this.rectF;
  }
  
  public Drawable.ConstantState getConstantState() {
    return this.drawableState;
  }
  
  public float getCornerSizeDiffX() {
    float[] arrayOfFloat = this.springAnimatedCornerSizes;
    if (arrayOfFloat != null) {
      float f3 = arrayOfFloat[3] + arrayOfFloat[2] - arrayOfFloat[1];
      float f4 = arrayOfFloat[0];
      return (f3 - f4) / 2.0F;
    } 
    RectF rectF = getBoundsAsRectF();
    float f1 = this.pathProvider.getCornerSizeForIndex(3, getShapeAppearanceModel()).getCornerSize(rectF) + this.pathProvider.getCornerSizeForIndex(2, getShapeAppearanceModel()).getCornerSize(rectF) - this.pathProvider.getCornerSizeForIndex(1, getShapeAppearanceModel()).getCornerSize(rectF);
    float f2 = this.pathProvider.getCornerSizeForIndex(0, getShapeAppearanceModel()).getCornerSize(rectF);
    return (f1 - f2) / 2.0F;
  }
  
  public SpringForce getCornerSpringForce() {
    return this.cornerSpringForce;
  }
  
  public float getElevation() {
    return this.drawableState.elevation;
  }
  
  public ColorStateList getFillColor() {
    return this.drawableState.fillColor;
  }
  
  public float getInterpolation() {
    return this.drawableState.interpolation;
  }
  
  public int getOpacity() {
    return -3;
  }
  
  public void getOutline(Outline paramOutline) {
    if (this.drawableState.shadowCompatMode == 2)
      return; 
    RectF rectF = getBoundsAsRectF();
    if (rectF.isEmpty())
      return; 
    float f = calculateRoundRectCornerSize(rectF, this.drawableState.shapeAppearanceModel, this.springAnimatedCornerSizes);
    if (f >= 0.0F) {
      paramOutline.setRoundRect(getBounds(), f * this.drawableState.interpolation);
    } else {
      if (this.pathDirty) {
        calculatePath(rectF, this.path);
        this.pathDirty = false;
      } 
      DrawableUtils.setOutlineToPath(paramOutline, this.path);
    } 
  }
  
  public boolean getPadding(Rect paramRect) {
    if (this.drawableState.padding != null) {
      paramRect.set(this.drawableState.padding);
      return true;
    } 
    return super.getPadding(paramRect);
  }
  
  public Paint.Style getPaintStyle() {
    return this.drawableState.paintStyle;
  }
  
  public float getParentAbsoluteElevation() {
    return this.drawableState.parentAbsoluteElevation;
  }
  
  @Deprecated
  public void getPathForSize(int paramInt1, int paramInt2, Path paramPath) {
    calculatePathForSize(new RectF(0.0F, 0.0F, paramInt1, paramInt2), paramPath);
  }
  
  public int getResolvedTintColor() {
    return this.resolvedTintColor;
  }
  
  public float getScale() {
    return this.drawableState.scale;
  }
  
  public int getShadowCompatRotation() {
    return this.drawableState.shadowCompatRotation;
  }
  
  public int getShadowCompatibilityMode() {
    return this.drawableState.shadowCompatMode;
  }
  
  @Deprecated
  public int getShadowElevation() {
    return (int)getElevation();
  }
  
  public int getShadowOffsetX() {
    return (int)(this.drawableState.shadowCompatOffset * Math.sin(Math.toRadians(this.drawableState.shadowCompatRotation)));
  }
  
  public int getShadowOffsetY() {
    return (int)(this.drawableState.shadowCompatOffset * Math.cos(Math.toRadians(this.drawableState.shadowCompatRotation)));
  }
  
  public int getShadowRadius() {
    return this.drawableState.shadowCompatRadius;
  }
  
  public int getShadowVerticalOffset() {
    return this.drawableState.shadowCompatOffset;
  }
  
  public ShapeAppearanceModel getShapeAppearanceModel() {
    return this.drawableState.shapeAppearanceModel;
  }
  
  @Deprecated
  public ShapePathModel getShapedViewModel() {
    ShapeAppearanceModel shapeAppearanceModel = getShapeAppearanceModel();
    if (shapeAppearanceModel instanceof ShapePathModel) {
      shapeAppearanceModel = shapeAppearanceModel;
    } else {
      shapeAppearanceModel = null;
    } 
    return (ShapePathModel)shapeAppearanceModel;
  }
  
  public StateListShapeAppearanceModel getStateListShapeAppearanceModel() {
    return this.drawableState.stateListShapeAppearanceModel;
  }
  
  public ColorStateList getStrokeColor() {
    return this.drawableState.strokeColor;
  }
  
  public ColorStateList getStrokeTintList() {
    return this.drawableState.strokeTintList;
  }
  
  public float getStrokeWidth() {
    return this.drawableState.strokeWidth;
  }
  
  public ColorStateList getTintList() {
    return this.drawableState.tintList;
  }
  
  public float getTopLeftCornerResolvedSize() {
    float[] arrayOfFloat = this.springAnimatedCornerSizes;
    return (arrayOfFloat != null) ? arrayOfFloat[3] : this.drawableState.shapeAppearanceModel.getTopLeftCornerSize().getCornerSize(getBoundsAsRectF());
  }
  
  public float getTopRightCornerResolvedSize() {
    float[] arrayOfFloat = this.springAnimatedCornerSizes;
    return (arrayOfFloat != null) ? arrayOfFloat[0] : this.drawableState.shapeAppearanceModel.getTopRightCornerSize().getCornerSize(getBoundsAsRectF());
  }
  
  public float getTranslationZ() {
    return this.drawableState.translationZ;
  }
  
  public Region getTransparentRegion() {
    Rect rect = getBounds();
    this.transparentRegion.set(rect);
    calculatePath(getBoundsAsRectF(), this.path);
    this.scratchRegion.setPath(this.path, this.transparentRegion);
    this.transparentRegion.op(this.scratchRegion, Region.Op.DIFFERENCE);
    return this.transparentRegion;
  }
  
  public float getZ() {
    return getElevation() + getTranslationZ();
  }
  
  public void initializeElevationOverlay(Context paramContext) {
    this.drawableState.elevationOverlayProvider = new ElevationOverlayProvider(paramContext);
    updateZ();
  }
  
  public void invalidateSelf() {
    this.pathDirty = true;
    this.strokePathDirty = true;
    super.invalidateSelf();
  }
  
  public boolean isElevationOverlayEnabled() {
    boolean bool;
    if (this.drawableState.elevationOverlayProvider != null && this.drawableState.elevationOverlayProvider.isThemeElevationOverlayEnabled()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isElevationOverlayInitialized() {
    boolean bool;
    if (this.drawableState.elevationOverlayProvider != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isPointInTransparentRegion(int paramInt1, int paramInt2) {
    return getTransparentRegion().contains(paramInt1, paramInt2);
  }
  
  public boolean isRoundRect() {
    if (!this.drawableState.shapeAppearanceModel.isRoundRect(getBoundsAsRectF())) {
      float[] arrayOfFloat = this.springAnimatedCornerSizes;
      return (arrayOfFloat != null && MathUtils.areAllElementsEqual(arrayOfFloat) && this.drawableState.shapeAppearanceModel.hasRoundedCorners());
    } 
    return true;
  }
  
  @Deprecated
  public boolean isShadowEnabled() {
    return (this.drawableState.shadowCompatMode == 0 || this.drawableState.shadowCompatMode == 2);
  }
  
  public boolean isStateful() {
    return (super.isStateful() || (this.drawableState.tintList != null && this.drawableState.tintList.isStateful()) || (this.drawableState.strokeTintList != null && this.drawableState.strokeTintList.isStateful()) || (this.drawableState.strokeColor != null && this.drawableState.strokeColor.isStateful()) || (this.drawableState.fillColor != null && this.drawableState.fillColor.isStateful()) || (this.drawableState.stateListShapeAppearanceModel != null && this.drawableState.stateListShapeAppearanceModel.isStateful()));
  }
  
  public Drawable mutate() {
    this.drawableState = new MaterialShapeDrawableState(this.drawableState);
    return this;
  }
  
  protected void onBoundsChange(Rect paramRect) {
    this.pathDirty = true;
    this.strokePathDirty = true;
    super.onBoundsChange(paramRect);
    if (this.drawableState.stateListShapeAppearanceModel != null && !paramRect.isEmpty())
      updateShape(getState(), this.boundsIsEmpty); 
    this.boundsIsEmpty = paramRect.isEmpty();
  }
  
  protected boolean onStateChange(int[] paramArrayOfint) {
    if (this.drawableState.stateListShapeAppearanceModel != null)
      updateShape(paramArrayOfint); 
    boolean bool1 = updateColorsForState(paramArrayOfint);
    boolean bool2 = updateTintFilter();
    if (bool1 || bool2) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    if (bool1)
      invalidateSelf(); 
    return bool1;
  }
  
  public boolean requiresCompatShadow() {
    boolean bool;
    if (!isRoundRect() && !this.path.isConvex() && Build.VERSION.SDK_INT < 29) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void setAlpha(int paramInt) {
    if (this.drawableState.alpha != paramInt) {
      this.drawableState.alpha = paramInt;
      invalidateSelfIgnoreShape();
    } 
  }
  
  public void setColorFilter(ColorFilter paramColorFilter) {
    this.drawableState.colorFilter = paramColorFilter;
    invalidateSelfIgnoreShape();
  }
  
  public void setCornerSize(float paramFloat) {
    setShapeAppearanceModel(this.drawableState.shapeAppearanceModel.withCornerSize(paramFloat));
  }
  
  public void setCornerSize(CornerSize paramCornerSize) {
    setShapeAppearanceModel(this.drawableState.shapeAppearanceModel.withCornerSize(paramCornerSize));
  }
  
  public void setCornerSpringForce(SpringForce paramSpringForce) {
    if (this.cornerSpringForce != paramSpringForce) {
      this.cornerSpringForce = paramSpringForce;
      byte b = 0;
      while (true) {
        SpringAnimation[] arrayOfSpringAnimation = this.cornerSpringAnimations;
        if (b < arrayOfSpringAnimation.length) {
          if (arrayOfSpringAnimation[b] == null)
            arrayOfSpringAnimation[b] = new SpringAnimation(this, CORNER_SIZES_IN_PX[b]); 
          this.cornerSpringAnimations[b].setSpring((new SpringForce()).setDampingRatio(paramSpringForce.getDampingRatio()).setStiffness(paramSpringForce.getStiffness()));
          b++;
          continue;
        } 
        updateShape(getState(), true);
        invalidateSelf();
        break;
      } 
    } 
  }
  
  public void setEdgeIntersectionCheckEnable(boolean paramBoolean) {
    this.pathProvider.setEdgeIntersectionCheckEnable(paramBoolean);
  }
  
  public void setElevation(float paramFloat) {
    if (this.drawableState.elevation != paramFloat) {
      this.drawableState.elevation = paramFloat;
      updateZ();
    } 
  }
  
  public void setFillColor(ColorStateList paramColorStateList) {
    if (this.drawableState.fillColor != paramColorStateList) {
      this.drawableState.fillColor = paramColorStateList;
      onStateChange(getState());
    } 
  }
  
  public void setInterpolation(float paramFloat) {
    if (this.drawableState.interpolation != paramFloat) {
      this.drawableState.interpolation = paramFloat;
      this.pathDirty = true;
      this.strokePathDirty = true;
      invalidateSelf();
    } 
  }
  
  public void setOnCornerSizeChangeListener(OnCornerSizeChangeListener paramOnCornerSizeChangeListener) {
    this.onCornerSizeChangeListener = paramOnCornerSizeChangeListener;
  }
  
  public void setPadding(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    if (this.drawableState.padding == null)
      this.drawableState.padding = new Rect(); 
    this.drawableState.padding.set(paramInt1, paramInt2, paramInt3, paramInt4);
    invalidateSelf();
  }
  
  public void setPaintStyle(Paint.Style paramStyle) {
    this.drawableState.paintStyle = paramStyle;
    invalidateSelfIgnoreShape();
  }
  
  public void setParentAbsoluteElevation(float paramFloat) {
    if (this.drawableState.parentAbsoluteElevation != paramFloat) {
      this.drawableState.parentAbsoluteElevation = paramFloat;
      updateZ();
    } 
  }
  
  public void setScale(float paramFloat) {
    if (this.drawableState.scale != paramFloat) {
      this.drawableState.scale = paramFloat;
      invalidateSelf();
    } 
  }
  
  public void setShadowBitmapDrawingEnable(boolean paramBoolean) {
    this.shadowBitmapDrawingEnable = paramBoolean;
  }
  
  public void setShadowColor(int paramInt) {
    this.shadowRenderer.setShadowColor(paramInt);
    this.drawableState.useTintColorForShadow = false;
    invalidateSelfIgnoreShape();
  }
  
  public void setShadowCompatRotation(int paramInt) {
    if (this.drawableState.shadowCompatRotation != paramInt) {
      this.drawableState.shadowCompatRotation = paramInt;
      invalidateSelfIgnoreShape();
    } 
  }
  
  public void setShadowCompatibilityMode(int paramInt) {
    if (this.drawableState.shadowCompatMode != paramInt) {
      this.drawableState.shadowCompatMode = paramInt;
      invalidateSelfIgnoreShape();
    } 
  }
  
  @Deprecated
  public void setShadowElevation(int paramInt) {
    setElevation(paramInt);
  }
  
  @Deprecated
  public void setShadowEnabled(boolean paramBoolean) {
    setShadowCompatibilityMode(paramBoolean ^ true);
  }
  
  @Deprecated
  public void setShadowRadius(int paramInt) {
    this.drawableState.shadowCompatRadius = paramInt;
  }
  
  public void setShadowVerticalOffset(int paramInt) {
    if (this.drawableState.shadowCompatOffset != paramInt) {
      this.drawableState.shadowCompatOffset = paramInt;
      invalidateSelfIgnoreShape();
    } 
  }
  
  public void setShapeAppearanceModel(ShapeAppearanceModel paramShapeAppearanceModel) {
    this.drawableState.shapeAppearanceModel = paramShapeAppearanceModel;
    this.drawableState.stateListShapeAppearanceModel = null;
    this.springAnimatedCornerSizes = null;
    this.springAnimatedStrokeCornerSizes = null;
    invalidateSelf();
  }
  
  @Deprecated
  public void setShapedViewModel(ShapePathModel paramShapePathModel) {
    setShapeAppearanceModel(paramShapePathModel);
  }
  
  public void setStateListShapeAppearanceModel(StateListShapeAppearanceModel paramStateListShapeAppearanceModel) {
    if (this.drawableState.stateListShapeAppearanceModel != paramStateListShapeAppearanceModel) {
      this.drawableState.stateListShapeAppearanceModel = paramStateListShapeAppearanceModel;
      updateShape(getState(), true);
      invalidateSelf();
    } 
  }
  
  public void setStroke(float paramFloat, int paramInt) {
    setStrokeWidth(paramFloat);
    setStrokeColor(ColorStateList.valueOf(paramInt));
  }
  
  public void setStroke(float paramFloat, ColorStateList paramColorStateList) {
    setStrokeWidth(paramFloat);
    setStrokeColor(paramColorStateList);
  }
  
  public void setStrokeColor(ColorStateList paramColorStateList) {
    if (this.drawableState.strokeColor != paramColorStateList) {
      this.drawableState.strokeColor = paramColorStateList;
      onStateChange(getState());
    } 
  }
  
  public void setStrokeTint(int paramInt) {
    setStrokeTint(ColorStateList.valueOf(paramInt));
  }
  
  public void setStrokeTint(ColorStateList paramColorStateList) {
    this.drawableState.strokeTintList = paramColorStateList;
    updateTintFilter();
    invalidateSelfIgnoreShape();
  }
  
  public void setStrokeWidth(float paramFloat) {
    this.drawableState.strokeWidth = paramFloat;
    invalidateSelf();
  }
  
  public void setTint(int paramInt) {
    setTintList(ColorStateList.valueOf(paramInt));
  }
  
  public void setTintList(ColorStateList paramColorStateList) {
    this.drawableState.tintList = paramColorStateList;
    updateTintFilter();
    invalidateSelfIgnoreShape();
  }
  
  public void setTintMode(PorterDuff.Mode paramMode) {
    if (this.drawableState.tintMode != paramMode) {
      this.drawableState.tintMode = paramMode;
      updateTintFilter();
      invalidateSelfIgnoreShape();
    } 
  }
  
  public void setTranslationZ(float paramFloat) {
    if (this.drawableState.translationZ != paramFloat) {
      this.drawableState.translationZ = paramFloat;
      updateZ();
    } 
  }
  
  public void setUseTintColorForShadow(boolean paramBoolean) {
    if (this.drawableState.useTintColorForShadow != paramBoolean) {
      this.drawableState.useTintColorForShadow = paramBoolean;
      invalidateSelf();
    } 
  }
  
  public void setZ(float paramFloat) {
    setTranslationZ(paramFloat - getElevation());
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface CompatibilityShadowMode {}
  
  protected static class MaterialShapeDrawableState extends Drawable.ConstantState {
    int alpha = 255;
    
    ColorFilter colorFilter;
    
    float elevation = 0.0F;
    
    ElevationOverlayProvider elevationOverlayProvider;
    
    ColorStateList fillColor = null;
    
    float interpolation = 1.0F;
    
    Rect padding = null;
    
    Paint.Style paintStyle = Paint.Style.FILL_AND_STROKE;
    
    float parentAbsoluteElevation = 0.0F;
    
    float scale = 1.0F;
    
    int shadowCompatMode = 0;
    
    int shadowCompatOffset = 0;
    
    int shadowCompatRadius = 0;
    
    int shadowCompatRotation = 0;
    
    ShapeAppearanceModel shapeAppearanceModel;
    
    StateListShapeAppearanceModel stateListShapeAppearanceModel;
    
    ColorStateList strokeColor = null;
    
    ColorStateList strokeTintList = null;
    
    float strokeWidth;
    
    ColorStateList tintList = null;
    
    PorterDuff.Mode tintMode = PorterDuff.Mode.SRC_IN;
    
    float translationZ = 0.0F;
    
    boolean useTintColorForShadow = false;
    
    public MaterialShapeDrawableState(MaterialShapeDrawableState param1MaterialShapeDrawableState) {
      this.shapeAppearanceModel = param1MaterialShapeDrawableState.shapeAppearanceModel;
      this.stateListShapeAppearanceModel = param1MaterialShapeDrawableState.stateListShapeAppearanceModel;
      this.elevationOverlayProvider = param1MaterialShapeDrawableState.elevationOverlayProvider;
      this.strokeWidth = param1MaterialShapeDrawableState.strokeWidth;
      this.colorFilter = param1MaterialShapeDrawableState.colorFilter;
      this.fillColor = param1MaterialShapeDrawableState.fillColor;
      this.strokeColor = param1MaterialShapeDrawableState.strokeColor;
      this.tintMode = param1MaterialShapeDrawableState.tintMode;
      this.tintList = param1MaterialShapeDrawableState.tintList;
      this.alpha = param1MaterialShapeDrawableState.alpha;
      this.scale = param1MaterialShapeDrawableState.scale;
      this.shadowCompatOffset = param1MaterialShapeDrawableState.shadowCompatOffset;
      this.shadowCompatMode = param1MaterialShapeDrawableState.shadowCompatMode;
      this.useTintColorForShadow = param1MaterialShapeDrawableState.useTintColorForShadow;
      this.interpolation = param1MaterialShapeDrawableState.interpolation;
      this.parentAbsoluteElevation = param1MaterialShapeDrawableState.parentAbsoluteElevation;
      this.elevation = param1MaterialShapeDrawableState.elevation;
      this.translationZ = param1MaterialShapeDrawableState.translationZ;
      this.shadowCompatRadius = param1MaterialShapeDrawableState.shadowCompatRadius;
      this.shadowCompatRotation = param1MaterialShapeDrawableState.shadowCompatRotation;
      this.strokeTintList = param1MaterialShapeDrawableState.strokeTintList;
      this.paintStyle = param1MaterialShapeDrawableState.paintStyle;
      if (param1MaterialShapeDrawableState.padding != null)
        this.padding = new Rect(param1MaterialShapeDrawableState.padding); 
    }
    
    public MaterialShapeDrawableState(ShapeAppearanceModel param1ShapeAppearanceModel, ElevationOverlayProvider param1ElevationOverlayProvider) {
      this.shapeAppearanceModel = param1ShapeAppearanceModel;
      this.elevationOverlayProvider = param1ElevationOverlayProvider;
    }
    
    public int getChangingConfigurations() {
      return 0;
    }
    
    public Drawable newDrawable() {
      MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable(this);
      MaterialShapeDrawable.access$602(materialShapeDrawable, true);
      MaterialShapeDrawable.access$702(materialShapeDrawable, true);
      return materialShapeDrawable;
    }
  }
  
  public static interface OnCornerSizeChangeListener {
    void onCornerSizeChange(float param1Float);
  }
  
  private static class SpringAnimatedCornerSizeProperty extends FloatPropertyCompat<MaterialShapeDrawable> {
    private final int index;
    
    SpringAnimatedCornerSizeProperty(int param1Int) {
      super("cornerSizeAtIndex" + param1Int);
      this.index = param1Int;
    }
    
    public float getValue(MaterialShapeDrawable param1MaterialShapeDrawable) {
      float f;
      if (param1MaterialShapeDrawable.springAnimatedCornerSizes != null) {
        f = param1MaterialShapeDrawable.springAnimatedCornerSizes[this.index];
      } else {
        f = 0.0F;
      } 
      return f;
    }
    
    public void setValue(MaterialShapeDrawable param1MaterialShapeDrawable, float param1Float) {
      if (param1MaterialShapeDrawable.springAnimatedCornerSizes != null && param1MaterialShapeDrawable.springAnimatedCornerSizes[this.index] != param1Float) {
        param1MaterialShapeDrawable.springAnimatedCornerSizes[this.index] = param1Float;
        if (param1MaterialShapeDrawable.onCornerSizeChangeListener != null)
          param1MaterialShapeDrawable.onCornerSizeChangeListener.onCornerSizeChange(param1MaterialShapeDrawable.getCornerSizeDiffX()); 
        param1MaterialShapeDrawable.invalidateSelf();
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\shape\MaterialShapeDrawable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */