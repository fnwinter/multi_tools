package com.google.android.material.internal;

import android.animation.TimeInterpolator;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.Build;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import androidx.core.math.MathUtils;
import androidx.core.text.TextDirectionHeuristicCompat;
import androidx.core.text.TextDirectionHeuristicsCompat;
import androidx.core.util.Preconditions;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.resources.CancelableFontCallback;
import com.google.android.material.resources.TextAppearance;
import com.google.android.material.resources.TextAppearanceFontCallback;
import com.google.android.material.resources.TypefaceUtils;

public final class CollapsingTextHelper {
  private static final boolean DEBUG_DRAW = false;
  
  private static final Paint DEBUG_DRAW_PAINT;
  
  private static final String ELLIPSIS_NORMAL = "…";
  
  private static final float FADE_MODE_THRESHOLD_FRACTION_RELATIVE = 0.5F;
  
  private static final int ONE_LINE = 1;
  
  public static final int SEMITRANSPARENT_MAGENTA = 1090453759;
  
  private static final String TAG = "CollapsingTextHelper";
  
  private boolean alignBaselineAtBottom;
  
  private boolean boundsChanged;
  
  private final Rect collapsedBounds;
  
  private Rect collapsedBoundsForPlacement;
  
  private float collapsedDrawX;
  
  private float collapsedDrawY;
  
  private CancelableFontCallback collapsedFontCallback;
  
  private int collapsedHeight = -1;
  
  private float collapsedLetterSpacing;
  
  private int collapsedMaxLines = 1;
  
  private ColorStateList collapsedShadowColor;
  
  private float collapsedShadowDx;
  
  private float collapsedShadowDy;
  
  private float collapsedShadowRadius;
  
  private float collapsedTextBlend;
  
  private ColorStateList collapsedTextColor;
  
  private int collapsedTextGravity = 16;
  
  private float collapsedTextSize = 15.0F;
  
  private float collapsedTextWidth;
  
  private Typeface collapsedTypeface;
  
  private Typeface collapsedTypefaceBold;
  
  private Typeface collapsedTypefaceDefault;
  
  private final RectF currentBounds;
  
  private float currentDrawX;
  
  private float currentDrawY;
  
  private float currentLetterSpacing;
  
  private int currentMaxLines;
  
  private int currentOffsetY;
  
  private int currentShadowColor;
  
  private float currentShadowDx;
  
  private float currentShadowDy;
  
  private float currentShadowRadius;
  
  private float currentTextSize;
  
  private Typeface currentTypeface;
  
  private final Rect expandedBounds;
  
  private float expandedDrawX;
  
  private float expandedDrawY;
  
  private CancelableFontCallback expandedFontCallback;
  
  private float expandedFraction;
  
  private int expandedHeight = -1;
  
  private float expandedLetterSpacing;
  
  private int expandedLineCount;
  
  private int expandedMaxLines = 1;
  
  private ColorStateList expandedShadowColor;
  
  private float expandedShadowDx;
  
  private float expandedShadowDy;
  
  private float expandedShadowRadius;
  
  private float expandedTextBlend;
  
  private ColorStateList expandedTextColor;
  
  private int expandedTextGravity = 16;
  
  private float expandedTextSize = 15.0F;
  
  private Typeface expandedTypeface;
  
  private Typeface expandedTypefaceBold;
  
  private Typeface expandedTypefaceDefault;
  
  private boolean fadeModeEnabled;
  
  private float fadeModeStartFraction;
  
  private float fadeModeThresholdFraction;
  
  private int hyphenationFrequency = StaticLayoutBuilderCompat.DEFAULT_HYPHENATION_FREQUENCY;
  
  private boolean isRtl;
  
  private boolean isRtlTextDirectionHeuristicsEnabled = true;
  
  private float lineSpacingAdd = 0.0F;
  
  private float lineSpacingMultiplier = 1.0F;
  
  private TimeInterpolator positionInterpolator;
  
  private float scale;
  
  private int[] state;
  
  private StaticLayoutBuilderConfigurer staticLayoutBuilderConfigurer;
  
  private CharSequence text;
  
  private StaticLayout textLayout;
  
  private final TextPaint textPaint;
  
  private TimeInterpolator textSizeInterpolator;
  
  private CharSequence textToDraw;
  
  private CharSequence textToDrawCollapsed;
  
  private TextUtils.TruncateAt titleTextEllipsize = TextUtils.TruncateAt.END;
  
  private final TextPaint tmpPaint;
  
  private final View view;
  
  public CollapsingTextHelper(View paramView) {
    this.view = paramView;
    TextPaint textPaint = new TextPaint(129);
    this.textPaint = textPaint;
    this.tmpPaint = new TextPaint((Paint)textPaint);
    this.collapsedBounds = new Rect();
    this.expandedBounds = new Rect();
    this.currentBounds = new RectF();
    this.fadeModeThresholdFraction = calculateFadeModeThresholdFraction();
    maybeUpdateFontWeightAdjustment(paramView.getContext().getResources().getConfiguration());
  }
  
  private static int blendARGB(int paramInt1, int paramInt2, float paramFloat) {
    float f2 = 1.0F - paramFloat;
    float f5 = Color.alpha(paramInt1);
    float f7 = Color.alpha(paramInt2);
    float f8 = Color.red(paramInt1);
    float f6 = Color.red(paramInt2);
    float f3 = Color.green(paramInt1);
    float f1 = Color.green(paramInt2);
    float f9 = Color.blue(paramInt1);
    float f4 = Color.blue(paramInt2);
    return Color.argb(Math.round(f5 * f2 + f7 * paramFloat), Math.round(f8 * f2 + f6 * paramFloat), Math.round(f3 * f2 + f1 * paramFloat), Math.round(f9 * f2 + f4 * paramFloat));
  }
  
  private void calculateBaseOffsets(boolean paramBoolean) {
    float f1;
    float f2;
    calculateUsingTextSize(1.0F, paramBoolean);
    if (this.textToDraw != null && this.textLayout != null) {
      CharSequence charSequence1;
      if (shouldTruncateCollapsedToSingleLine()) {
        charSequence1 = TextUtils.ellipsize(this.textToDraw, this.textPaint, this.textLayout.getWidth(), this.titleTextEllipsize);
      } else {
        charSequence1 = this.textToDraw;
      } 
      this.textToDrawCollapsed = charSequence1;
    } 
    CharSequence charSequence = this.textToDrawCollapsed;
    float f3 = 0.0F;
    if (charSequence != null) {
      this.collapsedTextWidth = measureTextWidth(this.textPaint, charSequence);
    } else {
      this.collapsedTextWidth = 0.0F;
    } 
    int j = Gravity.getAbsoluteGravity(this.collapsedTextGravity, this.isRtl);
    Rect rect = this.collapsedBoundsForPlacement;
    if (rect == null)
      rect = this.collapsedBounds; 
    int i = j & 0x70;
    if (i != 48) {
      if (i != 80) {
        f1 = (this.textPaint.descent() - this.textPaint.ascent()) / 2.0F;
        this.collapsedDrawY = rect.centerY() - f1;
      } else {
        this.collapsedDrawY = rect.bottom + this.textPaint.ascent();
      } 
    } else {
      this.collapsedDrawY = rect.top;
    } 
    i = j & 0x800007;
    if (i != 1) {
      if (i != 5) {
        this.collapsedDrawX = rect.left;
      } else {
        this.collapsedDrawX = rect.right - this.collapsedTextWidth;
      } 
    } else {
      this.collapsedDrawX = rect.centerX() - this.collapsedTextWidth / 2.0F;
    } 
    if (this.collapsedTextWidth <= this.collapsedBounds.width()) {
      f1 = this.collapsedDrawX + Math.max(0.0F, this.collapsedBounds.left - this.collapsedDrawX);
      this.collapsedDrawX = f1;
      this.collapsedDrawX = f1 + Math.min(0.0F, this.collapsedBounds.right - this.collapsedDrawX + this.collapsedTextWidth);
    } 
    if (getCollapsedFullSingleLineHeight() <= this.collapsedBounds.height()) {
      f1 = this.collapsedDrawY + Math.max(0.0F, this.collapsedBounds.top - this.collapsedDrawY);
      this.collapsedDrawY = f1;
      this.collapsedDrawY = f1 + Math.min(0.0F, this.collapsedBounds.bottom - this.collapsedDrawY + getCollapsedTextHeight());
    } 
    calculateUsingTextSize(0.0F, paramBoolean);
    StaticLayout staticLayout = this.textLayout;
    if (staticLayout != null) {
      f2 = staticLayout.getHeight();
    } else {
      f2 = 0.0F;
    } 
    staticLayout = this.textLayout;
    if (staticLayout != null && this.expandedMaxLines > 1) {
      f1 = staticLayout.getWidth();
    } else {
      CharSequence charSequence1 = this.textToDraw;
      if (charSequence1 != null) {
        f1 = measureTextWidth(this.textPaint, charSequence1);
      } else {
        f1 = 0.0F;
      } 
    } 
    staticLayout = this.textLayout;
    if (staticLayout != null) {
      i = staticLayout.getLineCount();
    } else {
      i = 0;
    } 
    this.expandedLineCount = i;
    j = Gravity.getAbsoluteGravity(this.expandedTextGravity, this.isRtl);
    i = j & 0x70;
    if (i != 48) {
      if (i != 80) {
        f2 /= 2.0F;
        this.expandedDrawY = this.expandedBounds.centerY() - f2;
      } else {
        float f = this.expandedBounds.bottom;
        if (this.alignBaselineAtBottom)
          f3 = this.textPaint.descent(); 
        this.expandedDrawY = f - f2 + f3;
      } 
    } else {
      this.expandedDrawY = this.expandedBounds.top;
    } 
    i = j & 0x800007;
    if (i != 1) {
      if (i != 5) {
        this.expandedDrawX = this.expandedBounds.left;
      } else {
        this.expandedDrawX = this.expandedBounds.right - f1;
      } 
    } else {
      this.expandedDrawX = this.expandedBounds.centerX() - f1 / 2.0F;
    } 
    setInterpolatedTextSize(this.expandedFraction);
  }
  
  private void calculateCurrentOffsets() {
    calculateOffsets(this.expandedFraction);
  }
  
  private float calculateFadeModeTextAlpha(float paramFloat) {
    float f = this.fadeModeThresholdFraction;
    return (paramFloat <= f) ? AnimationUtils.lerp(1.0F, 0.0F, this.fadeModeStartFraction, f, paramFloat) : AnimationUtils.lerp(0.0F, 1.0F, f, 1.0F, paramFloat);
  }
  
  private float calculateFadeModeThresholdFraction() {
    float f = this.fadeModeStartFraction;
    return f + (1.0F - f) * 0.5F;
  }
  
  private boolean calculateIsRtl(CharSequence paramCharSequence) {
    boolean bool2 = isDefaultIsRtl();
    boolean bool1 = bool2;
    if (this.isRtlTextDirectionHeuristicsEnabled)
      bool1 = isTextDirectionHeuristicsIsRtl(paramCharSequence, bool2); 
    return bool1;
  }
  
  private void calculateOffsets(float paramFloat) {
    interpolateBounds(paramFloat);
    if (this.fadeModeEnabled) {
      if (paramFloat < this.fadeModeThresholdFraction) {
        this.currentDrawX = this.expandedDrawX;
        this.currentDrawY = this.expandedDrawY;
        setInterpolatedTextSize(0.0F);
        f1 = 0.0F;
      } else {
        this.currentDrawX = this.collapsedDrawX;
        this.currentDrawY = this.collapsedDrawY - Math.max(0, this.currentOffsetY);
        setInterpolatedTextSize(1.0F);
        f1 = 1.0F;
      } 
    } else {
      this.currentDrawX = lerp(this.expandedDrawX, this.collapsedDrawX, paramFloat, this.positionInterpolator);
      this.currentDrawY = lerp(this.expandedDrawY, this.collapsedDrawY, paramFloat, this.positionInterpolator);
      setInterpolatedTextSize(paramFloat);
      f1 = paramFloat;
    } 
    setCollapsedTextBlend(1.0F - lerp(0.0F, 1.0F, 1.0F - paramFloat, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
    setExpandedTextBlend(lerp(1.0F, 0.0F, paramFloat, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
    if (this.collapsedTextColor != this.expandedTextColor) {
      this.textPaint.setColor(blendARGB(getCurrentExpandedTextColor(), getCurrentCollapsedTextColor(), f1));
    } else {
      this.textPaint.setColor(getCurrentCollapsedTextColor());
    } 
    float f1 = this.collapsedLetterSpacing;
    float f2 = this.expandedLetterSpacing;
    if (f1 != f2) {
      this.textPaint.setLetterSpacing(lerp(f2, f1, paramFloat, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR));
    } else {
      this.textPaint.setLetterSpacing(f1);
    } 
    this.currentShadowRadius = lerp(this.expandedShadowRadius, this.collapsedShadowRadius, paramFloat, null);
    this.currentShadowDx = lerp(this.expandedShadowDx, this.collapsedShadowDx, paramFloat, null);
    this.currentShadowDy = lerp(this.expandedShadowDy, this.collapsedShadowDy, paramFloat, null);
    int i = blendARGB(getCurrentColor(this.expandedShadowColor), getCurrentColor(this.collapsedShadowColor), paramFloat);
    this.currentShadowColor = i;
    this.textPaint.setShadowLayer(this.currentShadowRadius, this.currentShadowDx, this.currentShadowDy, i);
    if (this.fadeModeEnabled) {
      i = this.textPaint.getAlpha();
      i = (int)(calculateFadeModeTextAlpha(paramFloat) * i);
      this.textPaint.setAlpha(i);
      if (Build.VERSION.SDK_INT >= 31) {
        TextPaint textPaint = this.textPaint;
        textPaint.setShadowLayer(this.currentShadowRadius, this.currentShadowDx, this.currentShadowDy, MaterialColors.compositeARGBWithAlpha(this.currentShadowColor, textPaint.getAlpha()));
      } 
    } 
    this.view.postInvalidateOnAnimation();
  }
  
  private void calculateUsingTextSize(float paramFloat) {
    calculateUsingTextSize(paramFloat, false);
  }
  
  private void calculateUsingTextSize(float paramFloat, boolean paramBoolean) {
    float f1;
    float f3;
    int i;
    Typeface typeface;
    if (this.text == null)
      return; 
    float f5 = this.collapsedBounds.width();
    float f2 = this.expandedBounds.width();
    float f4 = 1.0F;
    if (isClose(paramFloat, 1.0F)) {
      float f;
      if (shouldTruncateCollapsedToSingleLine()) {
        f = this.collapsedTextSize;
      } else {
        f = this.expandedTextSize;
      } 
      if (shouldTruncateCollapsedToSingleLine()) {
        f1 = this.collapsedLetterSpacing;
      } else {
        f1 = this.expandedLetterSpacing;
      } 
      if (shouldTruncateCollapsedToSingleLine()) {
        f3 = 1.0F;
      } else {
        f3 = lerp(this.expandedTextSize, this.collapsedTextSize, paramFloat, this.textSizeInterpolator) / this.expandedTextSize;
      } 
      this.scale = f3;
      if (shouldTruncateCollapsedToSingleLine())
        f2 = f5; 
      typeface = this.collapsedTypeface;
      f3 = f;
    } else {
      f3 = this.expandedTextSize;
      f1 = this.expandedLetterSpacing;
      typeface = this.expandedTypeface;
      if (isClose(paramFloat, 0.0F)) {
        this.scale = 1.0F;
      } else {
        this.scale = lerp(this.expandedTextSize, this.collapsedTextSize, paramFloat, this.textSizeInterpolator) / this.expandedTextSize;
      } 
      float f7 = this.collapsedTextSize / this.expandedTextSize;
      float f6 = f2;
      if (!paramBoolean)
        if (this.fadeModeEnabled) {
          f6 = f2;
        } else {
          f6 = f2;
          if (f2 * f7 > f5) {
            f6 = f2;
            if (shouldTruncateCollapsedToSingleLine())
              f6 = Math.min(f5 / f7, f2); 
          } 
        }  
      f2 = f6;
    } 
    if (paramFloat < 0.5F) {
      i = this.expandedMaxLines;
    } else {
      i = this.collapsedMaxLines;
    } 
    boolean bool = false;
    paramBoolean = false;
    if (f2 > 0.0F) {
      boolean bool1;
      boolean bool2;
      boolean bool3;
      boolean bool4;
      if (this.currentTextSize != f3) {
        bool = true;
      } else {
        bool = false;
      } 
      if (this.currentLetterSpacing != f1) {
        bool1 = true;
      } else {
        bool1 = false;
      } 
      if (this.currentTypeface != typeface) {
        bool2 = true;
      } else {
        bool2 = false;
      } 
      StaticLayout staticLayout = this.textLayout;
      if (staticLayout != null && f2 != staticLayout.getWidth()) {
        bool3 = true;
      } else {
        bool3 = false;
      } 
      if (this.currentMaxLines != i) {
        bool4 = true;
      } else {
        bool4 = false;
      } 
      if (bool || bool1 || bool3 || bool2 || bool4 || this.boundsChanged) {
        bool = true;
      } else {
        bool = false;
      } 
      this.currentTextSize = f3;
      this.currentLetterSpacing = f1;
      this.currentTypeface = typeface;
      this.boundsChanged = false;
      this.currentMaxLines = i;
      TextPaint textPaint = this.textPaint;
      if (this.scale != 1.0F)
        paramBoolean = true; 
      textPaint.setLinearText(paramBoolean);
    } 
    if (this.textToDraw == null || bool) {
      this.textPaint.setTextSize(this.currentTextSize);
      this.textPaint.setTypeface(this.currentTypeface);
      this.textPaint.setLetterSpacing(this.currentLetterSpacing);
      this.isRtl = calculateIsRtl(this.text);
      if (!shouldDrawMultiline())
        i = 1; 
      TextPaint textPaint = this.textPaint;
      CharSequence charSequence = this.text;
      if (shouldTruncateCollapsedToSingleLine()) {
        paramFloat = f4;
      } else {
        paramFloat = this.scale;
      } 
      StaticLayout staticLayout = createStaticLayout(i, textPaint, charSequence, f2 * paramFloat, this.isRtl);
      this.textLayout = staticLayout;
      this.textToDraw = staticLayout.getText();
    } 
  }
  
  private StaticLayout createStaticLayout(int paramInt, TextPaint paramTextPaint, CharSequence paramCharSequence, float paramFloat, boolean paramBoolean) {
    StaticLayout staticLayout;
    if (paramInt == 1) {
      try {
        Layout.Alignment alignment = Layout.Alignment.ALIGN_NORMAL;
        staticLayout = StaticLayoutBuilderCompat.obtain(paramCharSequence, paramTextPaint, (int)paramFloat).setEllipsize(this.titleTextEllipsize).setIsRtl(paramBoolean).setAlignment(alignment).setIncludePad(false).setMaxLines(paramInt).setLineSpacing(this.lineSpacingAdd, this.lineSpacingMultiplier).setHyphenationFrequency(this.hyphenationFrequency).setStaticLayoutBuilderConfigurer(this.staticLayoutBuilderConfigurer).build();
      } catch (StaticLayoutBuilderCompatException staticLayoutBuilderCompatException) {
        Log.e("CollapsingTextHelper", staticLayoutBuilderCompatException.getCause().getMessage(), staticLayoutBuilderCompatException);
        staticLayoutBuilderCompatException = null;
      } 
    } else {
      Layout.Alignment alignment = getMultilineTextLayoutAlignment();
      staticLayout = StaticLayoutBuilderCompat.obtain(paramCharSequence, (TextPaint)staticLayoutBuilderCompatException, (int)paramFloat).setEllipsize(this.titleTextEllipsize).setIsRtl(paramBoolean).setAlignment(alignment).setIncludePad(false).setMaxLines(paramInt).setLineSpacing(this.lineSpacingAdd, this.lineSpacingMultiplier).setHyphenationFrequency(this.hyphenationFrequency).setStaticLayoutBuilderConfigurer(this.staticLayoutBuilderConfigurer).build();
    } 
    return (StaticLayout)Preconditions.checkNotNull(staticLayout);
  }
  
  private void drawMultilineTransition(Canvas paramCanvas, float paramFloat1, float paramFloat2) {
    int i = this.textPaint.getAlpha();
    paramCanvas.translate(paramFloat1, paramFloat2);
    if (!this.fadeModeEnabled) {
      this.textPaint.setAlpha((int)(this.expandedTextBlend * i));
      if (Build.VERSION.SDK_INT >= 31) {
        TextPaint textPaint = this.textPaint;
        textPaint.setShadowLayer(this.currentShadowRadius, this.currentShadowDx, this.currentShadowDy, MaterialColors.compositeARGBWithAlpha(this.currentShadowColor, textPaint.getAlpha()));
      } 
      this.textLayout.draw(paramCanvas);
    } 
    if (!this.fadeModeEnabled)
      this.textPaint.setAlpha((int)(this.collapsedTextBlend * i)); 
    if (Build.VERSION.SDK_INT >= 31) {
      TextPaint textPaint = this.textPaint;
      textPaint.setShadowLayer(this.currentShadowRadius, this.currentShadowDx, this.currentShadowDy, MaterialColors.compositeARGBWithAlpha(this.currentShadowColor, textPaint.getAlpha()));
    } 
    int k = this.textLayout.getLineBaseline(0);
    CharSequence charSequence = this.textToDrawCollapsed;
    int j = charSequence.length();
    paramFloat1 = k;
    paramCanvas.drawText(charSequence, 0, j, 0.0F, paramFloat1, (Paint)this.textPaint);
    if (Build.VERSION.SDK_INT >= 31)
      this.textPaint.setShadowLayer(this.currentShadowRadius, this.currentShadowDx, this.currentShadowDy, this.currentShadowColor); 
    if (!this.fadeModeEnabled) {
      String str = this.textToDrawCollapsed.toString().trim();
      charSequence = str;
      if (str.endsWith("…"))
        charSequence = str.substring(0, str.length() - 1); 
      this.textPaint.setAlpha(i);
      paramCanvas.drawText((String)charSequence, 0, Math.min(this.textLayout.getLineEnd(0), charSequence.length()), 0.0F, paramFloat1, (Paint)this.textPaint);
    } 
  }
  
  private float getCollapsedTextLeftBound(int paramInt1, int paramInt2) {
    float f;
    if (paramInt2 == 17 || (paramInt2 & 0x7) == 1)
      return paramInt1 / 2.0F - this.collapsedTextWidth / 2.0F; 
    if ((paramInt2 & 0x800005) == 8388613 || (paramInt2 & 0x5) == 5) {
      if (this.isRtl) {
        f = this.collapsedBounds.left;
      } else {
        f = this.collapsedBounds.right - this.collapsedTextWidth;
      } 
      return f;
    } 
    if (this.isRtl) {
      f = this.collapsedBounds.right - this.collapsedTextWidth;
    } else {
      f = this.collapsedBounds.left;
    } 
    return f;
  }
  
  private float getCollapsedTextRightBound(RectF paramRectF, int paramInt1, int paramInt2) {
    float f;
    if (paramInt2 == 17 || (paramInt2 & 0x7) == 1)
      return paramInt1 / 2.0F + this.collapsedTextWidth / 2.0F; 
    if ((paramInt2 & 0x800005) == 8388613 || (paramInt2 & 0x5) == 5) {
      if (this.isRtl) {
        f = paramRectF.left + this.collapsedTextWidth;
      } else {
        f = this.collapsedBounds.right;
      } 
      return f;
    } 
    if (this.isRtl) {
      f = this.collapsedBounds.right;
    } else {
      f = paramRectF.left + this.collapsedTextWidth;
    } 
    return f;
  }
  
  private int getCurrentColor(ColorStateList paramColorStateList) {
    if (paramColorStateList == null)
      return 0; 
    int[] arrayOfInt = this.state;
    return (arrayOfInt != null) ? paramColorStateList.getColorForState(arrayOfInt, 0) : paramColorStateList.getDefaultColor();
  }
  
  private int getCurrentExpandedTextColor() {
    return getCurrentColor(this.expandedTextColor);
  }
  
  private Layout.Alignment getMultilineTextLayoutAlignment() {
    int i = Gravity.getAbsoluteGravity(this.expandedTextGravity, this.isRtl) & 0x7;
    if (i != 1) {
      Layout.Alignment alignment;
      if (i != 5) {
        if (this.isRtl) {
          alignment = Layout.Alignment.ALIGN_OPPOSITE;
        } else {
          alignment = Layout.Alignment.ALIGN_NORMAL;
        } 
        return alignment;
      } 
      if (this.isRtl) {
        alignment = Layout.Alignment.ALIGN_NORMAL;
      } else {
        alignment = Layout.Alignment.ALIGN_OPPOSITE;
      } 
      return alignment;
    } 
    return Layout.Alignment.ALIGN_CENTER;
  }
  
  private void getTextPaintCollapsed(TextPaint paramTextPaint) {
    paramTextPaint.setTextSize(this.collapsedTextSize);
    paramTextPaint.setTypeface(this.collapsedTypeface);
    paramTextPaint.setLetterSpacing(this.collapsedLetterSpacing);
  }
  
  private void getTextPaintExpanded(TextPaint paramTextPaint) {
    paramTextPaint.setTextSize(this.expandedTextSize);
    paramTextPaint.setTypeface(this.expandedTypeface);
    paramTextPaint.setLetterSpacing(this.expandedLetterSpacing);
  }
  
  private void interpolateBounds(float paramFloat) {
    if (this.fadeModeEnabled) {
      Rect rect;
      RectF rectF = this.currentBounds;
      if (paramFloat < this.fadeModeThresholdFraction) {
        rect = this.expandedBounds;
      } else {
        rect = this.collapsedBounds;
      } 
      rectF.set(rect);
    } else {
      this.currentBounds.left = lerp(this.expandedBounds.left, this.collapsedBounds.left, paramFloat, this.positionInterpolator);
      this.currentBounds.top = lerp(this.expandedDrawY, this.collapsedDrawY, paramFloat, this.positionInterpolator);
      this.currentBounds.right = lerp(this.expandedBounds.right, this.collapsedBounds.right, paramFloat, this.positionInterpolator);
      this.currentBounds.bottom = lerp(this.expandedBounds.bottom, this.collapsedBounds.bottom, paramFloat, this.positionInterpolator);
    } 
  }
  
  private static boolean isClose(float paramFloat1, float paramFloat2) {
    boolean bool;
    if (Math.abs(paramFloat1 - paramFloat2) < 1.0E-5F) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isDefaultIsRtl() {
    int i = this.view.getLayoutDirection();
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  private boolean isTextDirectionHeuristicsIsRtl(CharSequence paramCharSequence, boolean paramBoolean) {
    TextDirectionHeuristicCompat textDirectionHeuristicCompat;
    if (paramBoolean) {
      textDirectionHeuristicCompat = TextDirectionHeuristicsCompat.FIRSTSTRONG_RTL;
    } else {
      textDirectionHeuristicCompat = TextDirectionHeuristicsCompat.FIRSTSTRONG_LTR;
    } 
    return textDirectionHeuristicCompat.isRtl(paramCharSequence, 0, paramCharSequence.length());
  }
  
  private static float lerp(float paramFloat1, float paramFloat2, float paramFloat3, TimeInterpolator paramTimeInterpolator) {
    float f = paramFloat3;
    if (paramTimeInterpolator != null)
      f = paramTimeInterpolator.getInterpolation(paramFloat3); 
    return AnimationUtils.lerp(paramFloat1, paramFloat2, f);
  }
  
  private float measureTextWidth(TextPaint paramTextPaint, CharSequence paramCharSequence) {
    return paramTextPaint.measureText(paramCharSequence, 0, paramCharSequence.length());
  }
  
  private static boolean rectEquals(Rect paramRect, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    boolean bool;
    if (paramRect.left == paramInt1 && paramRect.top == paramInt2 && paramRect.right == paramInt3 && paramRect.bottom == paramInt4) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void setCollapsedTextBlend(float paramFloat) {
    this.collapsedTextBlend = paramFloat;
    this.view.postInvalidateOnAnimation();
  }
  
  private boolean setCollapsedTypefaceInternal(Typeface paramTypeface) {
    CancelableFontCallback cancelableFontCallback = this.collapsedFontCallback;
    if (cancelableFontCallback != null)
      cancelableFontCallback.cancel(); 
    if (this.collapsedTypefaceDefault != paramTypeface) {
      this.collapsedTypefaceDefault = paramTypeface;
      Typeface typeface = TypefaceUtils.maybeCopyWithFontWeightAdjustment(this.view.getContext().getResources().getConfiguration(), paramTypeface);
      this.collapsedTypefaceBold = typeface;
      paramTypeface = typeface;
      if (typeface == null)
        paramTypeface = this.collapsedTypefaceDefault; 
      this.collapsedTypeface = paramTypeface;
      return true;
    } 
    return false;
  }
  
  private void setExpandedTextBlend(float paramFloat) {
    this.expandedTextBlend = paramFloat;
    this.view.postInvalidateOnAnimation();
  }
  
  private boolean setExpandedTypefaceInternal(Typeface paramTypeface) {
    CancelableFontCallback cancelableFontCallback = this.expandedFontCallback;
    if (cancelableFontCallback != null)
      cancelableFontCallback.cancel(); 
    if (this.expandedTypefaceDefault != paramTypeface) {
      this.expandedTypefaceDefault = paramTypeface;
      Typeface typeface = TypefaceUtils.maybeCopyWithFontWeightAdjustment(this.view.getContext().getResources().getConfiguration(), paramTypeface);
      this.expandedTypefaceBold = typeface;
      paramTypeface = typeface;
      if (typeface == null)
        paramTypeface = this.expandedTypefaceDefault; 
      this.expandedTypeface = paramTypeface;
      return true;
    } 
    return false;
  }
  
  private void setInterpolatedTextSize(float paramFloat) {
    calculateUsingTextSize(paramFloat);
    this.view.postInvalidateOnAnimation();
  }
  
  private boolean shouldDrawMultiline() {
    int i = this.expandedMaxLines;
    boolean bool = true;
    if (i > 1 || this.collapsedMaxLines > 1) {
      boolean bool1 = bool;
      if (this.isRtl) {
        if (this.fadeModeEnabled)
          return bool; 
      } else {
        return bool1;
      } 
    } 
    return false;
  }
  
  private boolean shouldTruncateCollapsedToSingleLine() {
    int i = this.collapsedMaxLines;
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  public void draw(Canvas paramCanvas) {
    int i = paramCanvas.save();
    if (this.textToDraw != null && this.currentBounds.width() > 0.0F && this.currentBounds.height() > 0.0F) {
      this.textPaint.setTextSize(this.currentTextSize);
      float f1 = this.currentDrawX;
      float f2 = this.currentDrawY;
      float f3 = this.scale;
      if (f3 != 1.0F && !this.fadeModeEnabled)
        paramCanvas.scale(f3, f3, f1, f2); 
      if (shouldDrawMultiline() && shouldTruncateCollapsedToSingleLine() && (!this.fadeModeEnabled || this.expandedFraction > this.fadeModeThresholdFraction)) {
        drawMultilineTransition(paramCanvas, this.currentDrawX - this.textLayout.getLineStart(0), f2);
      } else {
        paramCanvas.translate(f1, f2);
        this.textLayout.draw(paramCanvas);
      } 
      paramCanvas.restoreToCount(i);
    } 
  }
  
  public float getCollapsedFullSingleLineHeight() {
    getTextPaintCollapsed(this.tmpPaint);
    return -this.tmpPaint.ascent() + this.tmpPaint.descent();
  }
  
  public float getCollapsedSingleLineHeight() {
    getTextPaintCollapsed(this.tmpPaint);
    return -this.tmpPaint.ascent();
  }
  
  public void getCollapsedTextBottomTextBounds(RectF paramRectF, int paramInt1, int paramInt2) {
    this.isRtl = calculateIsRtl(this.text);
    paramRectF.left = Math.max(getCollapsedTextLeftBound(paramInt1, paramInt2), this.collapsedBounds.left);
    paramRectF.top = this.collapsedBounds.top;
    paramRectF.right = Math.min(getCollapsedTextRightBound(paramRectF, paramInt1, paramInt2), this.collapsedBounds.right);
    paramRectF.bottom = this.collapsedBounds.top + getCollapsedTextHeight();
    if (this.textLayout != null && !shouldTruncateCollapsedToSingleLine()) {
      StaticLayout staticLayout = this.textLayout;
      float f = staticLayout.getLineWidth(staticLayout.getLineCount() - 1) * this.collapsedTextSize / this.expandedTextSize;
      if (this.isRtl) {
        paramRectF.left = paramRectF.right - f;
      } else {
        paramRectF.right = paramRectF.left + f;
      } 
    } 
  }
  
  public ColorStateList getCollapsedTextColor() {
    return this.collapsedTextColor;
  }
  
  public int getCollapsedTextGravity() {
    return this.collapsedTextGravity;
  }
  
  public float getCollapsedTextHeight() {
    float f;
    int i = this.collapsedHeight;
    if (i != -1) {
      f = i;
    } else {
      f = getCollapsedSingleLineHeight();
    } 
    return f;
  }
  
  public float getCollapsedTextSize() {
    return this.collapsedTextSize;
  }
  
  public Typeface getCollapsedTypeface() {
    Typeface typeface = this.collapsedTypeface;
    if (typeface == null)
      typeface = Typeface.DEFAULT; 
    return typeface;
  }
  
  public int getCurrentCollapsedTextColor() {
    return getCurrentColor(this.collapsedTextColor);
  }
  
  public int getExpandedLineCount() {
    return this.expandedLineCount;
  }
  
  public int getExpandedMaxLines() {
    return this.expandedMaxLines;
  }
  
  public ColorStateList getExpandedTextColor() {
    return this.expandedTextColor;
  }
  
  public float getExpandedTextFullSingleLineHeight() {
    getTextPaintExpanded(this.tmpPaint);
    return -this.tmpPaint.ascent() + this.tmpPaint.descent();
  }
  
  public int getExpandedTextGravity() {
    return this.expandedTextGravity;
  }
  
  public float getExpandedTextHeight() {
    float f;
    int i = this.expandedHeight;
    if (i != -1) {
      f = i;
    } else {
      f = getExpandedTextSingleLineHeight();
    } 
    return f;
  }
  
  public float getExpandedTextSingleLineHeight() {
    getTextPaintExpanded(this.tmpPaint);
    return -this.tmpPaint.ascent();
  }
  
  public float getExpandedTextSize() {
    return this.expandedTextSize;
  }
  
  public Typeface getExpandedTypeface() {
    Typeface typeface = this.expandedTypeface;
    if (typeface == null)
      typeface = Typeface.DEFAULT; 
    return typeface;
  }
  
  public float getExpansionFraction() {
    return this.expandedFraction;
  }
  
  public float getFadeModeThresholdFraction() {
    return this.fadeModeThresholdFraction;
  }
  
  public int getHyphenationFrequency() {
    return this.hyphenationFrequency;
  }
  
  public int getLineCount() {
    boolean bool;
    StaticLayout staticLayout = this.textLayout;
    if (staticLayout != null) {
      bool = staticLayout.getLineCount();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public float getLineSpacingAdd() {
    return this.textLayout.getSpacingAdd();
  }
  
  public float getLineSpacingMultiplier() {
    return this.textLayout.getSpacingMultiplier();
  }
  
  public TimeInterpolator getPositionInterpolator() {
    return this.positionInterpolator;
  }
  
  public CharSequence getText() {
    return this.text;
  }
  
  public TextUtils.TruncateAt getTitleTextEllipsize() {
    return this.titleTextEllipsize;
  }
  
  public boolean isRtlTextDirectionHeuristicsEnabled() {
    return this.isRtlTextDirectionHeuristicsEnabled;
  }
  
  public final boolean isStateful() {
    ColorStateList colorStateList = this.collapsedTextColor;
    if (colorStateList == null || !colorStateList.isStateful()) {
      colorStateList = this.expandedTextColor;
      return (colorStateList != null && colorStateList.isStateful());
    } 
    return true;
  }
  
  public void maybeUpdateFontWeightAdjustment(Configuration paramConfiguration) {
    if (Build.VERSION.SDK_INT >= 31) {
      Typeface typeface2 = this.collapsedTypefaceDefault;
      if (typeface2 != null)
        this.collapsedTypefaceBold = TypefaceUtils.maybeCopyWithFontWeightAdjustment(paramConfiguration, typeface2); 
      typeface2 = this.expandedTypefaceDefault;
      if (typeface2 != null)
        this.expandedTypefaceBold = TypefaceUtils.maybeCopyWithFontWeightAdjustment(paramConfiguration, typeface2); 
      Typeface typeface1 = this.collapsedTypefaceBold;
      if (typeface1 == null)
        typeface1 = this.collapsedTypefaceDefault; 
      this.collapsedTypeface = typeface1;
      typeface1 = this.expandedTypefaceBold;
      if (typeface1 == null)
        typeface1 = this.expandedTypefaceDefault; 
      this.expandedTypeface = typeface1;
      recalculate(true);
    } 
  }
  
  public void recalculate() {
    recalculate(false);
  }
  
  public void recalculate(boolean paramBoolean) {
    if ((this.view.getHeight() > 0 && this.view.getWidth() > 0) || paramBoolean) {
      calculateBaseOffsets(paramBoolean);
      calculateCurrentOffsets();
    } 
  }
  
  public void setCollapsedAndExpandedTextColor(ColorStateList paramColorStateList) {
    if (this.collapsedTextColor != paramColorStateList || this.expandedTextColor != paramColorStateList) {
      this.collapsedTextColor = paramColorStateList;
      this.expandedTextColor = paramColorStateList;
      recalculate();
    } 
  }
  
  public void setCollapsedBounds(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    if (!rectEquals(this.collapsedBounds, paramInt1, paramInt2, paramInt3, paramInt4)) {
      this.collapsedBounds.set(paramInt1, paramInt2, paramInt3, paramInt4);
      this.boundsChanged = true;
    } 
  }
  
  public void setCollapsedBounds(Rect paramRect) {
    setCollapsedBounds(paramRect.left, paramRect.top, paramRect.right, paramRect.bottom);
  }
  
  public void setCollapsedBoundsForOffsets(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    if (this.collapsedBoundsForPlacement == null) {
      this.collapsedBoundsForPlacement = new Rect(paramInt1, paramInt2, paramInt3, paramInt4);
      this.boundsChanged = true;
    } 
    if (!rectEquals(this.collapsedBoundsForPlacement, paramInt1, paramInt2, paramInt3, paramInt4)) {
      this.collapsedBoundsForPlacement.set(paramInt1, paramInt2, paramInt3, paramInt4);
      this.boundsChanged = true;
    } 
  }
  
  public void setCollapsedMaxLines(int paramInt) {
    if (paramInt != this.collapsedMaxLines) {
      this.collapsedMaxLines = paramInt;
      recalculate();
    } 
  }
  
  public void setCollapsedTextAppearance(int paramInt) {
    TextAppearance textAppearance = new TextAppearance(this.view.getContext(), paramInt);
    if (textAppearance.getTextColor() != null)
      this.collapsedTextColor = textAppearance.getTextColor(); 
    if (textAppearance.getTextSize() != 0.0F)
      this.collapsedTextSize = textAppearance.getTextSize(); 
    if (textAppearance.shadowColor != null)
      this.collapsedShadowColor = textAppearance.shadowColor; 
    this.collapsedShadowDx = textAppearance.shadowDx;
    this.collapsedShadowDy = textAppearance.shadowDy;
    this.collapsedShadowRadius = textAppearance.shadowRadius;
    this.collapsedLetterSpacing = textAppearance.letterSpacing;
    CancelableFontCallback cancelableFontCallback = this.collapsedFontCallback;
    if (cancelableFontCallback != null)
      cancelableFontCallback.cancel(); 
    this.collapsedFontCallback = new CancelableFontCallback(new CancelableFontCallback.ApplyFont() {
          final CollapsingTextHelper this$0;
          
          public void apply(Typeface param1Typeface) {
            CollapsingTextHelper.this.setCollapsedTypeface(param1Typeface);
          }
        },  textAppearance.getFallbackFont());
    textAppearance.getFontAsync(this.view.getContext(), (TextAppearanceFontCallback)this.collapsedFontCallback);
    recalculate();
  }
  
  public void setCollapsedTextColor(ColorStateList paramColorStateList) {
    if (this.collapsedTextColor != paramColorStateList) {
      this.collapsedTextColor = paramColorStateList;
      recalculate();
    } 
  }
  
  public void setCollapsedTextGravity(int paramInt) {
    if (this.collapsedTextGravity != paramInt) {
      this.collapsedTextGravity = paramInt;
      recalculate();
    } 
  }
  
  public void setCollapsedTextSize(float paramFloat) {
    if (this.collapsedTextSize != paramFloat) {
      this.collapsedTextSize = paramFloat;
      recalculate();
    } 
  }
  
  public void setCollapsedTypeface(Typeface paramTypeface) {
    if (setCollapsedTypefaceInternal(paramTypeface))
      recalculate(); 
  }
  
  public void setCurrentOffsetY(int paramInt) {
    this.currentOffsetY = paramInt;
  }
  
  public void setExpandedBounds(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    setExpandedBounds(paramInt1, paramInt2, paramInt3, paramInt4, true);
  }
  
  public void setExpandedBounds(int paramInt1, int paramInt2, int paramInt3, int paramInt4, boolean paramBoolean) {
    if (!rectEquals(this.expandedBounds, paramInt1, paramInt2, paramInt3, paramInt4) || paramBoolean != this.alignBaselineAtBottom) {
      this.expandedBounds.set(paramInt1, paramInt2, paramInt3, paramInt4);
      this.boundsChanged = true;
      this.alignBaselineAtBottom = paramBoolean;
    } 
  }
  
  public void setExpandedBounds(Rect paramRect) {
    setExpandedBounds(paramRect.left, paramRect.top, paramRect.right, paramRect.bottom);
  }
  
  public void setExpandedLetterSpacing(float paramFloat) {
    if (this.expandedLetterSpacing != paramFloat) {
      this.expandedLetterSpacing = paramFloat;
      recalculate();
    } 
  }
  
  public void setExpandedMaxLines(int paramInt) {
    if (paramInt != this.expandedMaxLines) {
      this.expandedMaxLines = paramInt;
      recalculate();
    } 
  }
  
  public void setExpandedTextAppearance(int paramInt) {
    TextAppearance textAppearance = new TextAppearance(this.view.getContext(), paramInt);
    if (textAppearance.getTextColor() != null)
      this.expandedTextColor = textAppearance.getTextColor(); 
    if (textAppearance.getTextSize() != 0.0F)
      this.expandedTextSize = textAppearance.getTextSize(); 
    if (textAppearance.shadowColor != null)
      this.expandedShadowColor = textAppearance.shadowColor; 
    this.expandedShadowDx = textAppearance.shadowDx;
    this.expandedShadowDy = textAppearance.shadowDy;
    this.expandedShadowRadius = textAppearance.shadowRadius;
    this.expandedLetterSpacing = textAppearance.letterSpacing;
    CancelableFontCallback cancelableFontCallback = this.expandedFontCallback;
    if (cancelableFontCallback != null)
      cancelableFontCallback.cancel(); 
    this.expandedFontCallback = new CancelableFontCallback(new CancelableFontCallback.ApplyFont() {
          final CollapsingTextHelper this$0;
          
          public void apply(Typeface param1Typeface) {
            CollapsingTextHelper.this.setExpandedTypeface(param1Typeface);
          }
        },  textAppearance.getFallbackFont());
    textAppearance.getFontAsync(this.view.getContext(), (TextAppearanceFontCallback)this.expandedFontCallback);
    recalculate();
  }
  
  public void setExpandedTextColor(ColorStateList paramColorStateList) {
    if (this.expandedTextColor != paramColorStateList) {
      this.expandedTextColor = paramColorStateList;
      recalculate();
    } 
  }
  
  public void setExpandedTextGravity(int paramInt) {
    if (this.expandedTextGravity != paramInt) {
      this.expandedTextGravity = paramInt;
      recalculate();
    } 
  }
  
  public void setExpandedTextSize(float paramFloat) {
    if (this.expandedTextSize != paramFloat) {
      this.expandedTextSize = paramFloat;
      recalculate();
    } 
  }
  
  public void setExpandedTypeface(Typeface paramTypeface) {
    if (setExpandedTypefaceInternal(paramTypeface))
      recalculate(); 
  }
  
  public void setExpansionFraction(float paramFloat) {
    paramFloat = MathUtils.clamp(paramFloat, 0.0F, 1.0F);
    if (paramFloat != this.expandedFraction) {
      this.expandedFraction = paramFloat;
      calculateCurrentOffsets();
    } 
  }
  
  public void setFadeModeEnabled(boolean paramBoolean) {
    this.fadeModeEnabled = paramBoolean;
  }
  
  public void setFadeModeStartFraction(float paramFloat) {
    this.fadeModeStartFraction = paramFloat;
    this.fadeModeThresholdFraction = calculateFadeModeThresholdFraction();
  }
  
  public void setHyphenationFrequency(int paramInt) {
    this.hyphenationFrequency = paramInt;
  }
  
  public void setLineSpacingAdd(float paramFloat) {
    this.lineSpacingAdd = paramFloat;
  }
  
  public void setLineSpacingMultiplier(float paramFloat) {
    this.lineSpacingMultiplier = paramFloat;
  }
  
  public void setPositionInterpolator(TimeInterpolator paramTimeInterpolator) {
    this.positionInterpolator = paramTimeInterpolator;
    recalculate();
  }
  
  public void setRtlTextDirectionHeuristicsEnabled(boolean paramBoolean) {
    this.isRtlTextDirectionHeuristicsEnabled = paramBoolean;
  }
  
  public final boolean setState(int[] paramArrayOfint) {
    this.state = paramArrayOfint;
    if (isStateful()) {
      recalculate();
      return true;
    } 
    return false;
  }
  
  public void setStaticLayoutBuilderConfigurer(StaticLayoutBuilderConfigurer paramStaticLayoutBuilderConfigurer) {
    if (this.staticLayoutBuilderConfigurer != paramStaticLayoutBuilderConfigurer) {
      this.staticLayoutBuilderConfigurer = paramStaticLayoutBuilderConfigurer;
      recalculate(true);
    } 
  }
  
  public void setText(CharSequence paramCharSequence) {
    if (paramCharSequence == null || !TextUtils.equals(this.text, paramCharSequence)) {
      this.text = paramCharSequence;
      this.textToDraw = null;
      recalculate();
    } 
  }
  
  public void setTextSizeInterpolator(TimeInterpolator paramTimeInterpolator) {
    this.textSizeInterpolator = paramTimeInterpolator;
    recalculate();
  }
  
  public void setTitleTextEllipsize(TextUtils.TruncateAt paramTruncateAt) {
    this.titleTextEllipsize = paramTruncateAt;
    recalculate();
  }
  
  public void setTypefaces(Typeface paramTypeface) {
    boolean bool1 = setCollapsedTypefaceInternal(paramTypeface);
    boolean bool2 = setExpandedTypefaceInternal(paramTypeface);
    if (bool1 || bool2)
      recalculate(); 
  }
  
  public void updateTextHeights(int paramInt) {
    getTextPaintCollapsed(this.tmpPaint);
    int i = this.collapsedMaxLines;
    TextPaint textPaint = this.tmpPaint;
    CharSequence charSequence = this.text;
    float f = paramInt;
    this.collapsedHeight = createStaticLayout(i, textPaint, charSequence, f * this.collapsedTextSize / this.expandedTextSize, this.isRtl).getHeight();
    getTextPaintExpanded(this.tmpPaint);
    this.expandedHeight = createStaticLayout(this.expandedMaxLines, this.tmpPaint, this.text, f, this.isRtl).getHeight();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\CollapsingTextHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */