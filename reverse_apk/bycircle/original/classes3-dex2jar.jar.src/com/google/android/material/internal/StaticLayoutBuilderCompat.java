package com.google.android.material.internal;

import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextDirectionHeuristic;
import android.text.TextDirectionHeuristics;
import android.text.TextPaint;
import android.text.TextUtils;
import java.lang.reflect.Constructor;

public final class StaticLayoutBuilderCompat {
  static final int DEFAULT_HYPHENATION_FREQUENCY = 1;
  
  static final float DEFAULT_LINE_SPACING_ADD = 0.0F;
  
  static final float DEFAULT_LINE_SPACING_MULTIPLIER = 1.0F;
  
  private static Constructor<StaticLayout> constructor;
  
  private static boolean initialized;
  
  private static Object textDirection;
  
  private Layout.Alignment alignment;
  
  private TextUtils.TruncateAt ellipsize;
  
  private int end;
  
  private int hyphenationFrequency;
  
  private boolean includePad;
  
  private boolean isRtl;
  
  private float lineSpacingAdd;
  
  private float lineSpacingMultiplier;
  
  private int maxLines;
  
  private final TextPaint paint;
  
  private CharSequence source;
  
  private int start;
  
  private StaticLayoutBuilderConfigurer staticLayoutBuilderConfigurer;
  
  private final int width;
  
  private StaticLayoutBuilderCompat(CharSequence paramCharSequence, TextPaint paramTextPaint, int paramInt) {
    this.source = paramCharSequence;
    this.paint = paramTextPaint;
    this.width = paramInt;
    this.start = 0;
    this.end = paramCharSequence.length();
    this.alignment = Layout.Alignment.ALIGN_NORMAL;
    this.maxLines = Integer.MAX_VALUE;
    this.lineSpacingAdd = 0.0F;
    this.lineSpacingMultiplier = 1.0F;
    this.hyphenationFrequency = DEFAULT_HYPHENATION_FREQUENCY;
    this.includePad = true;
    this.ellipsize = null;
  }
  
  private void createConstructorWithReflection() throws StaticLayoutBuilderCompatException {
    if (initialized)
      return; 
    try {
      TextDirectionHeuristic textDirectionHeuristic;
      if (this.isRtl) {
        textDirectionHeuristic = TextDirectionHeuristics.RTL;
      } else {
        textDirectionHeuristic = TextDirectionHeuristics.LTR;
      } 
      textDirection = textDirectionHeuristic;
      Constructor<StaticLayout> constructor = StaticLayout.class.getDeclaredConstructor(new Class[] { 
            CharSequence.class, int.class, int.class, TextPaint.class, int.class, Layout.Alignment.class, TextDirectionHeuristic.class, float.class, float.class, boolean.class, 
            TextUtils.TruncateAt.class, int.class, int.class });
      constructor = constructor;
      constructor.setAccessible(true);
      initialized = true;
      return;
    } catch (Exception exception) {
      throw new StaticLayoutBuilderCompatException(exception);
    } 
  }
  
  public static StaticLayoutBuilderCompat obtain(CharSequence paramCharSequence, TextPaint paramTextPaint, int paramInt) {
    return new StaticLayoutBuilderCompat(paramCharSequence, paramTextPaint, paramInt);
  }
  
  public StaticLayout build() throws StaticLayoutBuilderCompatException {
    TextDirectionHeuristic textDirectionHeuristic;
    if (this.source == null)
      this.source = ""; 
    int i = Math.max(0, this.width);
    CharSequence charSequence2 = this.source;
    CharSequence charSequence1 = charSequence2;
    if (this.maxLines == 1)
      charSequence1 = TextUtils.ellipsize(charSequence2, this.paint, i, this.ellipsize); 
    this.end = Math.min(charSequence1.length(), this.end);
    if (this.isRtl && this.maxLines == 1)
      this.alignment = Layout.Alignment.ALIGN_OPPOSITE; 
    StaticLayout.Builder builder = StaticLayout.Builder.obtain(charSequence1, this.start, this.end, this.paint, i);
    builder.setAlignment(this.alignment);
    builder.setIncludePad(this.includePad);
    if (this.isRtl) {
      textDirectionHeuristic = TextDirectionHeuristics.RTL;
    } else {
      textDirectionHeuristic = TextDirectionHeuristics.LTR;
    } 
    builder.setTextDirection(textDirectionHeuristic);
    TextUtils.TruncateAt truncateAt = this.ellipsize;
    if (truncateAt != null)
      builder.setEllipsize(truncateAt); 
    builder.setMaxLines(this.maxLines);
    float f = this.lineSpacingAdd;
    if (f != 0.0F || this.lineSpacingMultiplier != 1.0F)
      builder.setLineSpacing(f, this.lineSpacingMultiplier); 
    if (this.maxLines > 1)
      builder.setHyphenationFrequency(this.hyphenationFrequency); 
    StaticLayoutBuilderConfigurer staticLayoutBuilderConfigurer = this.staticLayoutBuilderConfigurer;
    if (staticLayoutBuilderConfigurer != null)
      staticLayoutBuilderConfigurer.configure(builder); 
    return builder.build();
  }
  
  public StaticLayoutBuilderCompat setAlignment(Layout.Alignment paramAlignment) {
    this.alignment = paramAlignment;
    return this;
  }
  
  public StaticLayoutBuilderCompat setEllipsize(TextUtils.TruncateAt paramTruncateAt) {
    this.ellipsize = paramTruncateAt;
    return this;
  }
  
  public StaticLayoutBuilderCompat setEnd(int paramInt) {
    this.end = paramInt;
    return this;
  }
  
  public StaticLayoutBuilderCompat setHyphenationFrequency(int paramInt) {
    this.hyphenationFrequency = paramInt;
    return this;
  }
  
  public StaticLayoutBuilderCompat setIncludePad(boolean paramBoolean) {
    this.includePad = paramBoolean;
    return this;
  }
  
  public StaticLayoutBuilderCompat setIsRtl(boolean paramBoolean) {
    this.isRtl = paramBoolean;
    return this;
  }
  
  public StaticLayoutBuilderCompat setLineSpacing(float paramFloat1, float paramFloat2) {
    this.lineSpacingAdd = paramFloat1;
    this.lineSpacingMultiplier = paramFloat2;
    return this;
  }
  
  public StaticLayoutBuilderCompat setMaxLines(int paramInt) {
    this.maxLines = paramInt;
    return this;
  }
  
  public StaticLayoutBuilderCompat setStart(int paramInt) {
    this.start = paramInt;
    return this;
  }
  
  public StaticLayoutBuilderCompat setStaticLayoutBuilderConfigurer(StaticLayoutBuilderConfigurer paramStaticLayoutBuilderConfigurer) {
    this.staticLayoutBuilderConfigurer = paramStaticLayoutBuilderConfigurer;
    return this;
  }
  
  public static class StaticLayoutBuilderCompatException extends Exception {
    StaticLayoutBuilderCompatException(Throwable param1Throwable) {
      super("Error thrown initializing StaticLayout " + param1Throwable.getMessage(), param1Throwable);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\StaticLayoutBuilderCompat.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */