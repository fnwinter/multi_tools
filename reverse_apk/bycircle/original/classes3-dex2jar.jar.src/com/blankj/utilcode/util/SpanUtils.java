package com.blankj.utilcode.util;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.MaskFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.text.Layout;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.TextPaint;
import android.text.method.LinkMovementMethod;
import android.text.style.AbsoluteSizeSpan;
import android.text.style.AlignmentSpan;
import android.text.style.BackgroundColorSpan;
import android.text.style.CharacterStyle;
import android.text.style.ClickableSpan;
import android.text.style.ForegroundColorSpan;
import android.text.style.LeadingMarginSpan;
import android.text.style.LineHeightSpan;
import android.text.style.MaskFilterSpan;
import android.text.style.RelativeSizeSpan;
import android.text.style.ReplacementSpan;
import android.text.style.ScaleXSpan;
import android.text.style.StrikethroughSpan;
import android.text.style.StyleSpan;
import android.text.style.SubscriptSpan;
import android.text.style.SuperscriptSpan;
import android.text.style.TypefaceSpan;
import android.text.style.URLSpan;
import android.text.style.UnderlineSpan;
import android.text.style.UpdateAppearance;
import android.util.Log;
import android.view.View;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import java.io.InputStream;
import java.io.Serializable;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.ref.WeakReference;

public final class SpanUtils {
  public static final int ALIGN_BASELINE = 1;
  
  public static final int ALIGN_BOTTOM = 0;
  
  public static final int ALIGN_CENTER = 2;
  
  public static final int ALIGN_TOP = 3;
  
  private static final int COLOR_DEFAULT = -16777217;
  
  private static final String LINE_SEPARATOR = System.getProperty("line.separator");
  
  private int alignImage;
  
  private int alignLine;
  
  private Layout.Alignment alignment;
  
  private int backgroundColor;
  
  private float blurRadius;
  
  private int bulletColor;
  
  private int bulletGapWidth;
  
  private int bulletRadius;
  
  private ClickableSpan clickSpan;
  
  private int first;
  
  private int flag;
  
  private String fontFamily;
  
  private int fontSize;
  
  private int foregroundColor;
  
  private Bitmap imageBitmap;
  
  private Drawable imageDrawable;
  
  private int imageResourceId;
  
  private Uri imageUri;
  
  private boolean isBold;
  
  private boolean isBoldItalic;
  
  private boolean isCreated;
  
  private boolean isItalic;
  
  private boolean isStrikethrough;
  
  private boolean isSubscript;
  
  private boolean isSuperscript;
  
  private boolean isUnderline;
  
  private int lineHeight;
  
  private SerializableSpannableStringBuilder mBuilder = new SerializableSpannableStringBuilder();
  
  private CharSequence mText = "";
  
  private TextView mTextView;
  
  private int mType = -1;
  
  private final int mTypeCharSequence = 0;
  
  private final int mTypeImage = 1;
  
  private final int mTypeSpace = 2;
  
  private float proportion;
  
  private int quoteColor;
  
  private int quoteGapWidth;
  
  private int rest;
  
  private Shader shader;
  
  private int shadowColor;
  
  private float shadowDx;
  
  private float shadowDy;
  
  private float shadowRadius;
  
  private int spaceColor;
  
  private int spaceSize;
  
  private Object[] spans;
  
  private int stripeWidth;
  
  private BlurMaskFilter.Blur style;
  
  private Typeface typeface;
  
  private String url;
  
  private int verticalAlign;
  
  private float xProportion;
  
  public SpanUtils() {
    setDefault();
  }
  
  private SpanUtils(TextView paramTextView) {
    this();
    this.mTextView = paramTextView;
  }
  
  private void apply(int paramInt) {
    applyLast();
    this.mType = paramInt;
  }
  
  private void applyLast() {
    if (this.isCreated)
      return; 
    int i = this.mType;
    if (i == 0) {
      updateCharCharSequence();
    } else if (i == 1) {
      updateImage();
    } else if (i == 2) {
      updateSpace();
    } 
    setDefault();
  }
  
  private void setDefault() {
    this.flag = 33;
    this.foregroundColor = -16777217;
    this.backgroundColor = -16777217;
    this.lineHeight = -1;
    this.quoteColor = -16777217;
    this.first = -1;
    this.bulletColor = -16777217;
    this.fontSize = -1;
    this.proportion = -1.0F;
    this.xProportion = -1.0F;
    this.isStrikethrough = false;
    this.isUnderline = false;
    this.isSuperscript = false;
    this.isSubscript = false;
    this.isBold = false;
    this.isItalic = false;
    this.isBoldItalic = false;
    this.fontFamily = null;
    this.typeface = null;
    this.alignment = null;
    this.verticalAlign = -1;
    this.clickSpan = null;
    this.url = null;
    this.blurRadius = -1.0F;
    this.shader = null;
    this.shadowRadius = -1.0F;
    this.spans = null;
    this.imageBitmap = null;
    this.imageDrawable = null;
    this.imageUri = null;
    this.imageResourceId = -1;
    this.spaceSize = -1;
  }
  
  private void setMovementMethodIfNeed() {
    TextView textView = this.mTextView;
    if (textView != null && textView.getMovementMethod() == null)
      this.mTextView.setMovementMethod(LinkMovementMethod.getInstance()); 
  }
  
  private void updateCharCharSequence() {
    if (this.mText.length() == 0)
      return; 
    int j = this.mBuilder.length();
    byte b = 0;
    int i = j;
    if (j == 0) {
      i = j;
      if (this.lineHeight != -1) {
        this.mBuilder.append(Character.toString('\002')).append("\n").setSpan(new AbsoluteSizeSpan(0), 0, 2, 33);
        i = 2;
      } 
    } 
    this.mBuilder.append(this.mText);
    j = this.mBuilder.length();
    if (this.verticalAlign != -1)
      this.mBuilder.setSpan(new VerticalAlignSpan(this.verticalAlign), i, j, this.flag); 
    if (this.foregroundColor != -16777217)
      this.mBuilder.setSpan(new ForegroundColorSpan(this.foregroundColor), i, j, this.flag); 
    if (this.backgroundColor != -16777217)
      this.mBuilder.setSpan(new BackgroundColorSpan(this.backgroundColor), i, j, this.flag); 
    if (this.first != -1)
      this.mBuilder.setSpan(new LeadingMarginSpan.Standard(this.first, this.rest), i, j, this.flag); 
    if (this.quoteColor != -16777217)
      this.mBuilder.setSpan(new CustomQuoteSpan(this.quoteColor, this.stripeWidth, this.quoteGapWidth), i, j, this.flag); 
    if (this.bulletColor != -16777217)
      this.mBuilder.setSpan(new CustomBulletSpan(this.bulletColor, this.bulletRadius, this.bulletGapWidth), i, j, this.flag); 
    if (this.fontSize != -1)
      this.mBuilder.setSpan(new AbsoluteSizeSpan(this.fontSize, false), i, j, this.flag); 
    if (this.proportion != -1.0F)
      this.mBuilder.setSpan(new RelativeSizeSpan(this.proportion), i, j, this.flag); 
    if (this.xProportion != -1.0F)
      this.mBuilder.setSpan(new ScaleXSpan(this.xProportion), i, j, this.flag); 
    if (this.lineHeight != -1)
      this.mBuilder.setSpan(new CustomLineHeightSpan(this.lineHeight, this.alignLine), i, j, this.flag); 
    if (this.isStrikethrough)
      this.mBuilder.setSpan(new StrikethroughSpan(), i, j, this.flag); 
    if (this.isUnderline)
      this.mBuilder.setSpan(new UnderlineSpan(), i, j, this.flag); 
    if (this.isSuperscript)
      this.mBuilder.setSpan(new SuperscriptSpan(), i, j, this.flag); 
    if (this.isSubscript)
      this.mBuilder.setSpan(new SubscriptSpan(), i, j, this.flag); 
    if (this.isBold)
      this.mBuilder.setSpan(new StyleSpan(1), i, j, this.flag); 
    if (this.isItalic)
      this.mBuilder.setSpan(new StyleSpan(2), i, j, this.flag); 
    if (this.isBoldItalic)
      this.mBuilder.setSpan(new StyleSpan(3), i, j, this.flag); 
    if (this.fontFamily != null)
      this.mBuilder.setSpan(new TypefaceSpan(this.fontFamily), i, j, this.flag); 
    if (this.typeface != null)
      this.mBuilder.setSpan(new CustomTypefaceSpan(this.typeface), i, j, this.flag); 
    if (this.alignment != null)
      this.mBuilder.setSpan(new AlignmentSpan.Standard(this.alignment), i, j, this.flag); 
    ClickableSpan clickableSpan = this.clickSpan;
    if (clickableSpan != null)
      this.mBuilder.setSpan(clickableSpan, i, j, this.flag); 
    if (this.url != null)
      this.mBuilder.setSpan(new URLSpan(this.url), i, j, this.flag); 
    if (this.blurRadius != -1.0F)
      this.mBuilder.setSpan(new MaskFilterSpan((MaskFilter)new BlurMaskFilter(this.blurRadius, this.style)), i, j, this.flag); 
    if (this.shader != null)
      this.mBuilder.setSpan(new ShaderSpan(this.shader), i, j, this.flag); 
    if (this.shadowRadius != -1.0F)
      this.mBuilder.setSpan(new ShadowSpan(this.shadowRadius, this.shadowDx, this.shadowDy, this.shadowColor), i, j, this.flag); 
    Object[] arrayOfObject = this.spans;
    if (arrayOfObject != null) {
      int k = arrayOfObject.length;
      while (b < k) {
        Object object = arrayOfObject[b];
        this.mBuilder.setSpan(object, i, j, this.flag);
        b++;
      } 
    } 
  }
  
  private void updateImage() {
    int j = this.mBuilder.length();
    this.mText = "<img>";
    updateCharCharSequence();
    int i = this.mBuilder.length();
    if (this.imageBitmap != null) {
      this.mBuilder.setSpan(new CustomImageSpan(this.imageBitmap, this.alignImage), j, i, this.flag);
    } else if (this.imageDrawable != null) {
      this.mBuilder.setSpan(new CustomImageSpan(this.imageDrawable, this.alignImage), j, i, this.flag);
    } else if (this.imageUri != null) {
      this.mBuilder.setSpan(new CustomImageSpan(this.imageUri, this.alignImage), j, i, this.flag);
    } else if (this.imageResourceId != -1) {
      this.mBuilder.setSpan(new CustomImageSpan(this.imageResourceId, this.alignImage), j, i, this.flag);
    } 
  }
  
  private void updateSpace() {
    int j = this.mBuilder.length();
    this.mText = "< >";
    updateCharCharSequence();
    int i = this.mBuilder.length();
    this.mBuilder.setSpan(new SpaceSpan(this.spaceSize, this.spaceColor), j, i, this.flag);
  }
  
  public static SpanUtils with(TextView paramTextView) {
    return new SpanUtils(paramTextView);
  }
  
  public SpanUtils append(CharSequence paramCharSequence) {
    apply(0);
    this.mText = paramCharSequence;
    return this;
  }
  
  public SpanUtils appendImage(int paramInt) {
    return appendImage(paramInt, 0);
  }
  
  public SpanUtils appendImage(int paramInt1, int paramInt2) {
    apply(1);
    this.imageResourceId = paramInt1;
    this.alignImage = paramInt2;
    return this;
  }
  
  public SpanUtils appendImage(Bitmap paramBitmap) {
    return appendImage(paramBitmap, 0);
  }
  
  public SpanUtils appendImage(Bitmap paramBitmap, int paramInt) {
    apply(1);
    this.imageBitmap = paramBitmap;
    this.alignImage = paramInt;
    return this;
  }
  
  public SpanUtils appendImage(Drawable paramDrawable) {
    return appendImage(paramDrawable, 0);
  }
  
  public SpanUtils appendImage(Drawable paramDrawable, int paramInt) {
    apply(1);
    this.imageDrawable = paramDrawable;
    this.alignImage = paramInt;
    return this;
  }
  
  public SpanUtils appendImage(Uri paramUri) {
    return appendImage(paramUri, 0);
  }
  
  public SpanUtils appendImage(Uri paramUri, int paramInt) {
    apply(1);
    this.imageUri = paramUri;
    this.alignImage = paramInt;
    return this;
  }
  
  public SpanUtils appendLine() {
    apply(0);
    this.mText = LINE_SEPARATOR;
    return this;
  }
  
  public SpanUtils appendLine(CharSequence paramCharSequence) {
    apply(0);
    this.mText = paramCharSequence + LINE_SEPARATOR;
    return this;
  }
  
  public SpanUtils appendSpace(int paramInt) {
    return appendSpace(paramInt, 0);
  }
  
  public SpanUtils appendSpace(int paramInt1, int paramInt2) {
    apply(2);
    this.spaceSize = paramInt1;
    this.spaceColor = paramInt2;
    return this;
  }
  
  public SpannableStringBuilder create() {
    applyLast();
    TextView textView = this.mTextView;
    if (textView != null)
      textView.setText((CharSequence)this.mBuilder); 
    this.isCreated = true;
    return this.mBuilder;
  }
  
  public SpannableStringBuilder get() {
    return this.mBuilder;
  }
  
  public SpanUtils setBackgroundColor(int paramInt) {
    this.backgroundColor = paramInt;
    return this;
  }
  
  public SpanUtils setBlur(float paramFloat, BlurMaskFilter.Blur paramBlur) {
    this.blurRadius = paramFloat;
    this.style = paramBlur;
    return this;
  }
  
  public SpanUtils setBold() {
    this.isBold = true;
    return this;
  }
  
  public SpanUtils setBoldItalic() {
    this.isBoldItalic = true;
    return this;
  }
  
  public SpanUtils setBullet(int paramInt) {
    return setBullet(0, 3, paramInt);
  }
  
  public SpanUtils setBullet(int paramInt1, int paramInt2, int paramInt3) {
    this.bulletColor = paramInt1;
    this.bulletRadius = paramInt2;
    this.bulletGapWidth = paramInt3;
    return this;
  }
  
  public SpanUtils setClickSpan(final int color, final boolean underlineText, final View.OnClickListener listener) {
    setMovementMethodIfNeed();
    this.clickSpan = new ClickableSpan() {
        final SpanUtils this$0;
        
        final int val$color;
        
        final View.OnClickListener val$listener;
        
        final boolean val$underlineText;
        
        public void onClick(View param1View) {
          View.OnClickListener onClickListener = listener;
          if (onClickListener != null)
            onClickListener.onClick(param1View); 
        }
        
        public void updateDrawState(TextPaint param1TextPaint) {
          param1TextPaint.setColor(color);
          param1TextPaint.setUnderlineText(underlineText);
        }
      };
    return this;
  }
  
  public SpanUtils setClickSpan(ClickableSpan paramClickableSpan) {
    setMovementMethodIfNeed();
    this.clickSpan = paramClickableSpan;
    return this;
  }
  
  public SpanUtils setFlag(int paramInt) {
    this.flag = paramInt;
    return this;
  }
  
  public SpanUtils setFontFamily(String paramString) {
    this.fontFamily = paramString;
    return this;
  }
  
  public SpanUtils setFontProportion(float paramFloat) {
    this.proportion = paramFloat;
    return this;
  }
  
  public SpanUtils setFontSize(int paramInt) {
    return setFontSize(paramInt, false);
  }
  
  public SpanUtils setFontSize(int paramInt, boolean paramBoolean) {
    if (paramBoolean) {
      float f = (Resources.getSystem().getDisplayMetrics()).scaledDensity;
      this.fontSize = (int)(paramInt * f + 0.5F);
    } else {
      this.fontSize = paramInt;
    } 
    return this;
  }
  
  public SpanUtils setFontXProportion(float paramFloat) {
    this.xProportion = paramFloat;
    return this;
  }
  
  public SpanUtils setForegroundColor(int paramInt) {
    this.foregroundColor = paramInt;
    return this;
  }
  
  public SpanUtils setHorizontalAlign(Layout.Alignment paramAlignment) {
    this.alignment = paramAlignment;
    return this;
  }
  
  public SpanUtils setItalic() {
    this.isItalic = true;
    return this;
  }
  
  public SpanUtils setLeadingMargin(int paramInt1, int paramInt2) {
    this.first = paramInt1;
    this.rest = paramInt2;
    return this;
  }
  
  public SpanUtils setLineHeight(int paramInt) {
    return setLineHeight(paramInt, 2);
  }
  
  public SpanUtils setLineHeight(int paramInt1, int paramInt2) {
    this.lineHeight = paramInt1;
    this.alignLine = paramInt2;
    return this;
  }
  
  public SpanUtils setQuoteColor(int paramInt) {
    return setQuoteColor(paramInt, 2, 2);
  }
  
  public SpanUtils setQuoteColor(int paramInt1, int paramInt2, int paramInt3) {
    this.quoteColor = paramInt1;
    this.stripeWidth = paramInt2;
    this.quoteGapWidth = paramInt3;
    return this;
  }
  
  public SpanUtils setShader(Shader paramShader) {
    this.shader = paramShader;
    return this;
  }
  
  public SpanUtils setShadow(float paramFloat1, float paramFloat2, float paramFloat3, int paramInt) {
    this.shadowRadius = paramFloat1;
    this.shadowDx = paramFloat2;
    this.shadowDy = paramFloat3;
    this.shadowColor = paramInt;
    return this;
  }
  
  public SpanUtils setSpans(Object... paramVarArgs) {
    if (paramVarArgs.length > 0)
      this.spans = paramVarArgs; 
    return this;
  }
  
  public SpanUtils setStrikethrough() {
    this.isStrikethrough = true;
    return this;
  }
  
  public SpanUtils setSubscript() {
    this.isSubscript = true;
    return this;
  }
  
  public SpanUtils setSuperscript() {
    this.isSuperscript = true;
    return this;
  }
  
  public SpanUtils setTypeface(Typeface paramTypeface) {
    this.typeface = paramTypeface;
    return this;
  }
  
  public SpanUtils setUnderline() {
    this.isUnderline = true;
    return this;
  }
  
  public SpanUtils setUrl(String paramString) {
    setMovementMethodIfNeed();
    this.url = paramString;
    return this;
  }
  
  public SpanUtils setVerticalAlign(int paramInt) {
    this.verticalAlign = paramInt;
    return this;
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface Align {}
  
  static class CustomBulletSpan implements LeadingMarginSpan {
    private final int color;
    
    private final int gapWidth;
    
    private final int radius;
    
    private Path sBulletPath = null;
    
    private CustomBulletSpan(int param1Int1, int param1Int2, int param1Int3) {
      this.color = param1Int1;
      this.radius = param1Int2;
      this.gapWidth = param1Int3;
    }
    
    public void drawLeadingMargin(Canvas param1Canvas, Paint param1Paint, int param1Int1, int param1Int2, int param1Int3, int param1Int4, int param1Int5, CharSequence param1CharSequence, int param1Int6, int param1Int7, boolean param1Boolean, Layout param1Layout) {
      if (((Spanned)param1CharSequence).getSpanStart(this) == param1Int6) {
        Paint.Style style = param1Paint.getStyle();
        param1Int6 = param1Paint.getColor();
        param1Paint.setColor(this.color);
        param1Paint.setStyle(Paint.Style.FILL);
        if (param1Canvas.isHardwareAccelerated()) {
          if (this.sBulletPath == null) {
            Path path = new Path();
            this.sBulletPath = path;
            path.addCircle(0.0F, 0.0F, this.radius, Path.Direction.CW);
          } 
          param1Canvas.save();
          param1Canvas.translate((param1Int1 + param1Int2 * this.radius), (param1Int3 + param1Int5) / 2.0F);
          param1Canvas.drawPath(this.sBulletPath, param1Paint);
          param1Canvas.restore();
        } else {
          param1Int4 = this.radius;
          param1Canvas.drawCircle((param1Int1 + param1Int2 * param1Int4), (param1Int3 + param1Int5) / 2.0F, param1Int4, param1Paint);
        } 
        param1Paint.setColor(param1Int6);
        param1Paint.setStyle(style);
      } 
    }
    
    public int getLeadingMargin(boolean param1Boolean) {
      return this.radius * 2 + this.gapWidth;
    }
  }
  
  static abstract class CustomDynamicDrawableSpan extends ReplacementSpan {
    static final int ALIGN_BASELINE = 1;
    
    static final int ALIGN_BOTTOM = 0;
    
    static final int ALIGN_CENTER = 2;
    
    static final int ALIGN_TOP = 3;
    
    private WeakReference<Drawable> mDrawableRef;
    
    final int mVerticalAlignment = 0;
    
    private CustomDynamicDrawableSpan() {}
    
    private CustomDynamicDrawableSpan(int param1Int) {}
    
    private Drawable getCachedDrawable() {
      Drawable drawable;
      WeakReference<Drawable> weakReference1 = this.mDrawableRef;
      if (weakReference1 != null) {
        Drawable drawable1 = weakReference1.get();
      } else {
        weakReference1 = null;
      } 
      WeakReference<Drawable> weakReference2 = weakReference1;
      if (weakReference1 == null) {
        drawable = getDrawable();
        this.mDrawableRef = new WeakReference<>(drawable);
      } 
      return drawable;
    }
    
    public void draw(Canvas param1Canvas, CharSequence param1CharSequence, int param1Int1, int param1Int2, float param1Float, int param1Int3, int param1Int4, int param1Int5, Paint param1Paint) {
      float f;
      Drawable drawable = getCachedDrawable();
      Rect rect = drawable.getBounds();
      param1Canvas.save();
      if (rect.height() < param1Int5 - param1Int3) {
        param1Int1 = this.mVerticalAlignment;
        if (param1Int1 == 3) {
          f = param1Int3;
        } else {
          if (param1Int1 == 2) {
            param1Int1 = (param1Int5 + param1Int3 - rect.height()) / 2;
          } else {
            float f1;
            if (param1Int1 == 1) {
              f1 = (param1Int4 - rect.height());
            } else {
              param1Int1 = param1Int5 - rect.height();
              f1 = param1Int1;
            } 
            param1Canvas.translate(param1Float, f1);
          } 
          f = param1Int1;
        } 
      } else {
        param1Canvas.translate(param1Float, param1Int3);
        drawable.draw(param1Canvas);
        param1Canvas.restore();
      } 
      param1Canvas.translate(param1Float, f);
    }
    
    public abstract Drawable getDrawable();
    
    public int getSize(Paint param1Paint, CharSequence param1CharSequence, int param1Int1, int param1Int2, Paint.FontMetricsInt param1FontMetricsInt) {
      Rect rect = getCachedDrawable().getBounds();
      if (param1FontMetricsInt != null) {
        param1Int2 = param1FontMetricsInt.bottom - param1FontMetricsInt.top;
        if (param1Int2 < rect.height()) {
          param1Int1 = this.mVerticalAlignment;
          if (param1Int1 == 3) {
            param1FontMetricsInt.top = param1FontMetricsInt.top;
            param1FontMetricsInt.bottom = rect.height() + param1FontMetricsInt.top;
          } else if (param1Int1 == 2) {
            param1Int1 = -rect.height() / 2;
            param1Int2 /= 4;
            param1FontMetricsInt.top = param1Int1 - param1Int2;
            param1FontMetricsInt.bottom = rect.height() / 2 - param1Int2;
          } else {
            param1FontMetricsInt.top = -rect.height() + param1FontMetricsInt.bottom;
            param1FontMetricsInt.bottom = param1FontMetricsInt.bottom;
          } 
          param1FontMetricsInt.ascent = param1FontMetricsInt.top;
          param1FontMetricsInt.descent = param1FontMetricsInt.bottom;
        } 
      } 
      return rect.right;
    }
  }
  
  static class CustomImageSpan extends CustomDynamicDrawableSpan {
    private Uri mContentUri;
    
    private Drawable mDrawable;
    
    private int mResourceId;
    
    private CustomImageSpan(int param1Int1, int param1Int2) {
      super(param1Int2);
      this.mResourceId = param1Int1;
    }
    
    private CustomImageSpan(Bitmap param1Bitmap, int param1Int) {
      super(param1Int);
      BitmapDrawable bitmapDrawable = new BitmapDrawable(Utils.getApp().getResources(), param1Bitmap);
      this.mDrawable = (Drawable)bitmapDrawable;
      bitmapDrawable.setBounds(0, 0, bitmapDrawable.getIntrinsicWidth(), this.mDrawable.getIntrinsicHeight());
    }
    
    private CustomImageSpan(Drawable param1Drawable, int param1Int) {
      super(param1Int);
      this.mDrawable = param1Drawable;
      param1Drawable.setBounds(0, 0, param1Drawable.getIntrinsicWidth(), this.mDrawable.getIntrinsicHeight());
    }
    
    private CustomImageSpan(Uri param1Uri, int param1Int) {
      super(param1Int);
      this.mContentUri = param1Uri;
    }
    
    public Drawable getDrawable() {
      Drawable drawable = this.mDrawable;
      if (drawable != null)
        return drawable; 
      Uri uri1 = this.mContentUri;
      Uri uri2 = null;
      if (uri1 != null) {
        try {
          InputStream inputStream = Utils.getApp().getContentResolver().openInputStream(this.mContentUri);
          Bitmap bitmap = BitmapFactory.decodeStream(inputStream);
          BitmapDrawable bitmapDrawable = new BitmapDrawable();
          this(Utils.getApp().getResources(), bitmap);
          try {
            bitmapDrawable.setBounds(0, 0, bitmapDrawable.getIntrinsicWidth(), bitmapDrawable.getIntrinsicHeight());
            if (inputStream != null)
              inputStream.close(); 
          } catch (Exception null) {}
        } catch (Exception exception1) {
          uri1 = uri2;
        } 
        Log.e("sms", "Failed to loaded content " + this.mContentUri, exception1);
      } 
      try {
        Drawable drawable1 = ContextCompat.getDrawable((Context)Utils.getApp(), this.mResourceId);
        try {
          drawable1.setBounds(0, 0, drawable1.getIntrinsicWidth(), drawable1.getIntrinsicHeight());
          return drawable1;
        } catch (Exception exception1) {}
      } catch (Exception exception) {
        exception = null;
      } 
      Log.e("sms", "Unable to find resource: " + this.mResourceId);
      return (Drawable)exception;
    }
  }
  
  static class CustomLineHeightSpan implements LineHeightSpan {
    static final int ALIGN_CENTER = 2;
    
    static final int ALIGN_TOP = 3;
    
    static Paint.FontMetricsInt sfm;
    
    private final int height;
    
    final int mVerticalAlignment;
    
    CustomLineHeightSpan(int param1Int1, int param1Int2) {
      this.height = param1Int1;
      this.mVerticalAlignment = param1Int2;
    }
    
    public void chooseHeight(CharSequence param1CharSequence, int param1Int1, int param1Int2, int param1Int3, int param1Int4, Paint.FontMetricsInt param1FontMetricsInt) {
      Paint.FontMetricsInt fontMetricsInt = sfm;
      if (fontMetricsInt == null) {
        fontMetricsInt = new Paint.FontMetricsInt();
        sfm = fontMetricsInt;
        fontMetricsInt.top = param1FontMetricsInt.top;
        sfm.ascent = param1FontMetricsInt.ascent;
        sfm.descent = param1FontMetricsInt.descent;
        sfm.bottom = param1FontMetricsInt.bottom;
        sfm.leading = param1FontMetricsInt.leading;
      } else {
        param1FontMetricsInt.top = fontMetricsInt.top;
        param1FontMetricsInt.ascent = sfm.ascent;
        param1FontMetricsInt.descent = sfm.descent;
        param1FontMetricsInt.bottom = sfm.bottom;
        param1FontMetricsInt.leading = sfm.leading;
      } 
      int i = this.height - param1FontMetricsInt.descent + param1Int4 - param1FontMetricsInt.ascent - param1Int3;
      if (i > 0) {
        param1Int1 = this.mVerticalAlignment;
        if (param1Int1 == 3) {
          param1FontMetricsInt.descent += i;
        } else if (param1Int1 == 2) {
          param1Int1 = param1FontMetricsInt.descent;
          i /= 2;
          param1FontMetricsInt.descent = param1Int1 + i;
          param1FontMetricsInt.ascent -= i;
        } else {
          param1FontMetricsInt.ascent -= i;
        } 
      } 
      param1Int3 = this.height - param1Int4 + param1FontMetricsInt.bottom - param1FontMetricsInt.top - param1Int3;
      if (param1Int3 > 0) {
        param1Int1 = this.mVerticalAlignment;
        if (param1Int1 == 3) {
          param1FontMetricsInt.bottom += param1Int3;
        } else if (param1Int1 == 2) {
          param1Int1 = param1FontMetricsInt.bottom;
          param1Int3 /= 2;
          param1FontMetricsInt.bottom = param1Int1 + param1Int3;
          param1FontMetricsInt.top -= param1Int3;
        } else {
          param1FontMetricsInt.top -= param1Int3;
        } 
      } 
      if (param1Int2 == ((Spanned)param1CharSequence).getSpanEnd(this))
        sfm = null; 
    }
  }
  
  static class CustomQuoteSpan implements LeadingMarginSpan {
    private final int color;
    
    private final int gapWidth;
    
    private final int stripeWidth;
    
    private CustomQuoteSpan(int param1Int1, int param1Int2, int param1Int3) {
      this.color = param1Int1;
      this.stripeWidth = param1Int2;
      this.gapWidth = param1Int3;
    }
    
    public void drawLeadingMargin(Canvas param1Canvas, Paint param1Paint, int param1Int1, int param1Int2, int param1Int3, int param1Int4, int param1Int5, CharSequence param1CharSequence, int param1Int6, int param1Int7, boolean param1Boolean, Layout param1Layout) {
      Paint.Style style = param1Paint.getStyle();
      param1Int4 = param1Paint.getColor();
      param1Paint.setStyle(Paint.Style.FILL);
      param1Paint.setColor(this.color);
      param1Canvas.drawRect(param1Int1, param1Int3, (param1Int1 + this.stripeWidth * param1Int2), param1Int5, param1Paint);
      param1Paint.setStyle(style);
      param1Paint.setColor(param1Int4);
    }
    
    public int getLeadingMargin(boolean param1Boolean) {
      return this.stripeWidth + this.gapWidth;
    }
  }
  
  static class CustomTypefaceSpan extends TypefaceSpan {
    private final Typeface newType;
    
    private CustomTypefaceSpan(Typeface param1Typeface) {
      super("");
      this.newType = param1Typeface;
    }
    
    private void apply(Paint param1Paint, Typeface param1Typeface) {
      int i;
      Typeface typeface = param1Paint.getTypeface();
      if (typeface == null) {
        i = 0;
      } else {
        i = typeface.getStyle();
      } 
      i &= param1Typeface.getStyle() ^ 0xFFFFFFFF;
      if ((i & 0x1) != 0)
        param1Paint.setFakeBoldText(true); 
      if ((i & 0x2) != 0)
        param1Paint.setTextSkewX(-0.25F); 
      param1Paint.getShader();
      param1Paint.setTypeface(param1Typeface);
    }
    
    public void updateDrawState(TextPaint param1TextPaint) {
      apply((Paint)param1TextPaint, this.newType);
    }
    
    public void updateMeasureState(TextPaint param1TextPaint) {
      apply((Paint)param1TextPaint, this.newType);
    }
  }
  
  private static class SerializableSpannableStringBuilder extends SpannableStringBuilder implements Serializable {
    private static final long serialVersionUID = 4909567650765875771L;
    
    private SerializableSpannableStringBuilder() {}
  }
  
  static class ShaderSpan extends CharacterStyle implements UpdateAppearance {
    private Shader mShader;
    
    private ShaderSpan(Shader param1Shader) {
      this.mShader = param1Shader;
    }
    
    public void updateDrawState(TextPaint param1TextPaint) {
      param1TextPaint.setShader(this.mShader);
    }
  }
  
  static class ShadowSpan extends CharacterStyle implements UpdateAppearance {
    private float dx;
    
    private float dy;
    
    private float radius;
    
    private int shadowColor;
    
    private ShadowSpan(float param1Float1, float param1Float2, float param1Float3, int param1Int) {
      this.radius = param1Float1;
      this.dx = param1Float2;
      this.dy = param1Float3;
      this.shadowColor = param1Int;
    }
    
    public void updateDrawState(TextPaint param1TextPaint) {
      param1TextPaint.setShadowLayer(this.radius, this.dx, this.dy, this.shadowColor);
    }
  }
  
  static class SpaceSpan extends ReplacementSpan {
    private final Paint paint;
    
    private final int width;
    
    private SpaceSpan(int param1Int) {
      this(param1Int, 0);
    }
    
    private SpaceSpan(int param1Int1, int param1Int2) {
      Paint paint = new Paint();
      this.paint = paint;
      this.width = param1Int1;
      paint.setColor(param1Int2);
      paint.setStyle(Paint.Style.FILL);
    }
    
    public void draw(Canvas param1Canvas, CharSequence param1CharSequence, int param1Int1, int param1Int2, float param1Float, int param1Int3, int param1Int4, int param1Int5, Paint param1Paint) {
      param1Canvas.drawRect(param1Float, param1Int3, param1Float + this.width, param1Int5, this.paint);
    }
    
    public int getSize(Paint param1Paint, CharSequence param1CharSequence, int param1Int1, int param1Int2, Paint.FontMetricsInt param1FontMetricsInt) {
      return this.width;
    }
  }
  
  static class VerticalAlignSpan extends ReplacementSpan {
    static final int ALIGN_CENTER = 2;
    
    static final int ALIGN_TOP = 3;
    
    final int mVerticalAlignment;
    
    VerticalAlignSpan(int param1Int) {
      this.mVerticalAlignment = param1Int;
    }
    
    public void draw(Canvas param1Canvas, CharSequence param1CharSequence, int param1Int1, int param1Int2, float param1Float, int param1Int3, int param1Int4, int param1Int5, Paint param1Paint) {
      param1CharSequence = param1CharSequence.subSequence(param1Int1, param1Int2);
      Paint.FontMetricsInt fontMetricsInt = param1Paint.getFontMetricsInt();
      param1Canvas.drawText(param1CharSequence.toString(), param1Float, (param1Int4 - (fontMetricsInt.descent + param1Int4 + param1Int4 + fontMetricsInt.ascent) / 2 - (param1Int5 + param1Int3) / 2), param1Paint);
    }
    
    public int getSize(Paint param1Paint, CharSequence param1CharSequence, int param1Int1, int param1Int2, Paint.FontMetricsInt param1FontMetricsInt) {
      return (int)param1Paint.measureText(param1CharSequence.subSequence(param1Int1, param1Int2).toString());
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\SpanUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */