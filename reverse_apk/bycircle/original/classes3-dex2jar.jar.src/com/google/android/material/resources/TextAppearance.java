package com.google.android.material.resources;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.graphics.Typeface;
import android.text.TextPaint;
import android.util.Log;
import android.util.Xml;
import androidx.appcompat.R;
import androidx.core.R;
import androidx.core.content.res.ResourcesCompat;
import com.google.android.material.R;
import org.xmlpull.v1.XmlPullParser;

public class TextAppearance {
  private static final String TAG = "TextAppearance";
  
  private static final int TYPEFACE_MONOSPACE = 3;
  
  private static final int TYPEFACE_SANS = 1;
  
  private static final int TYPEFACE_SERIF = 2;
  
  private Typeface font;
  
  public final String fontFamily;
  
  private final int fontFamilyResourceId;
  
  private boolean fontResolved = false;
  
  public String fontVariationSettings;
  
  public final boolean hasLetterSpacing;
  
  public final float letterSpacing;
  
  public final ColorStateList shadowColor;
  
  public final float shadowDx;
  
  public final float shadowDy;
  
  public final float shadowRadius;
  
  private boolean systemFontLoadAttempted = false;
  
  public final boolean textAllCaps;
  
  private ColorStateList textColor;
  
  public final ColorStateList textColorHint;
  
  public final ColorStateList textColorLink;
  
  private float textSize;
  
  public final int textStyle;
  
  public final int typeface;
  
  public TextAppearance(Context paramContext, int paramInt) {
    TypedArray typedArray2 = paramContext.obtainStyledAttributes(paramInt, R.styleable.TextAppearance);
    setTextSize(typedArray2.getDimension(R.styleable.TextAppearance_android_textSize, 0.0F));
    setTextColor(MaterialResources.getColorStateList(paramContext, typedArray2, R.styleable.TextAppearance_android_textColor));
    this.textColorHint = MaterialResources.getColorStateList(paramContext, typedArray2, R.styleable.TextAppearance_android_textColorHint);
    this.textColorLink = MaterialResources.getColorStateList(paramContext, typedArray2, R.styleable.TextAppearance_android_textColorLink);
    this.textStyle = typedArray2.getInt(R.styleable.TextAppearance_android_textStyle, 0);
    this.typeface = typedArray2.getInt(R.styleable.TextAppearance_android_typeface, 1);
    int i = MaterialResources.getIndexWithValue(typedArray2, R.styleable.TextAppearance_fontFamily, R.styleable.TextAppearance_android_fontFamily);
    this.fontFamilyResourceId = typedArray2.getResourceId(i, 0);
    this.fontFamily = typedArray2.getString(i);
    this.textAllCaps = typedArray2.getBoolean(R.styleable.TextAppearance_textAllCaps, false);
    this.shadowColor = MaterialResources.getColorStateList(paramContext, typedArray2, R.styleable.TextAppearance_android_shadowColor);
    this.shadowDx = typedArray2.getFloat(R.styleable.TextAppearance_android_shadowDx, 0.0F);
    this.shadowDy = typedArray2.getFloat(R.styleable.TextAppearance_android_shadowDy, 0.0F);
    this.shadowRadius = typedArray2.getFloat(R.styleable.TextAppearance_android_shadowRadius, 0.0F);
    typedArray2.recycle();
    TypedArray typedArray1 = paramContext.obtainStyledAttributes(paramInt, R.styleable.MaterialTextAppearance);
    this.hasLetterSpacing = typedArray1.hasValue(R.styleable.MaterialTextAppearance_android_letterSpacing);
    this.letterSpacing = typedArray1.getFloat(R.styleable.MaterialTextAppearance_android_letterSpacing, 0.0F);
    this.fontVariationSettings = typedArray1.getString(MaterialResources.getIndexWithValue(typedArray1, R.styleable.MaterialTextAppearance_fontVariationSettings, R.styleable.MaterialTextAppearance_android_fontVariationSettings));
    typedArray1.recycle();
  }
  
  private void createFallbackFont() {
    if (this.font == null) {
      String str = this.fontFamily;
      if (str != null)
        this.font = Typeface.create(str, this.textStyle); 
    } 
    if (this.font == null) {
      int i = this.typeface;
      if (i != 1) {
        if (i != 2) {
          if (i != 3) {
            this.font = Typeface.DEFAULT;
          } else {
            this.font = Typeface.MONOSPACE;
          } 
        } else {
          this.font = Typeface.SERIF;
        } 
      } else {
        this.font = Typeface.SANS_SERIF;
      } 
      this.font = Typeface.create(this.font, this.textStyle);
    } 
  }
  
  private Typeface getSystemTypeface(Context paramContext) {
    if (this.systemFontLoadAttempted)
      return null; 
    this.systemFontLoadAttempted = true;
    String str = readFontProviderSystemFontFamily(paramContext, this.fontFamilyResourceId);
    if (str == null)
      return null; 
    Typeface typeface = Typeface.create(str, 0);
    return (typeface == Typeface.DEFAULT) ? null : Typeface.create(typeface, this.textStyle);
  }
  
  private boolean maybeLoadFontSynchronously(Context paramContext) {
    if (TextAppearanceConfig.shouldLoadFontSynchronously()) {
      getFont(paramContext);
      return true;
    } 
    if (this.fontResolved)
      return true; 
    int i = this.fontFamilyResourceId;
    if (i == 0)
      return false; 
    Typeface typeface2 = ResourcesCompat.getCachedFont(paramContext, i);
    if (typeface2 != null) {
      this.font = typeface2;
      this.fontResolved = true;
      return true;
    } 
    Typeface typeface1 = getSystemTypeface(paramContext);
    if (typeface1 != null) {
      this.font = typeface1;
      this.fontResolved = true;
      return true;
    } 
    return false;
  }
  
  private static String readFontProviderSystemFontFamily(Context paramContext, int paramInt) {
    Resources resources = paramContext.getResources();
    if (paramInt != 0 && resources.getResourceTypeName(paramInt).equals("font"))
      try {
        XmlResourceParser xmlResourceParser = resources.getXml(paramInt);
        while (xmlResourceParser.getEventType() != 1) {
          TypedArray typedArray;
          if (xmlResourceParser.getEventType() == 2 && xmlResourceParser.getName().equals("font-family")) {
            typedArray = resources.obtainAttributes(Xml.asAttributeSet((XmlPullParser)xmlResourceParser), R.styleable.FontFamily);
            String str = typedArray.getString(R.styleable.FontFamily_fontProviderSystemFontFamily);
            typedArray.recycle();
            return str;
          } 
          typedArray.next();
        } 
      } finally {} 
    return null;
  }
  
  public Typeface getFallbackFont() {
    createFallbackFont();
    return this.font;
  }
  
  public Typeface getFont(Context paramContext) {
    if (this.fontResolved)
      return this.font; 
    if (!paramContext.isRestricted())
      try {
        Typeface typeface = ResourcesCompat.getFont(paramContext, this.fontFamilyResourceId);
        this.font = typeface;
        if (typeface != null)
          this.font = Typeface.create(typeface, this.textStyle); 
      } catch (UnsupportedOperationException|android.content.res.Resources.NotFoundException unsupportedOperationException) {
      
      } catch (Exception exception) {
        Log.d("TextAppearance", "Error loading font " + this.fontFamily, exception);
      }  
    createFallbackFont();
    this.fontResolved = true;
    return this.font;
  }
  
  public void getFontAsync(final Context context, final TextPaint textPaint, final TextAppearanceFontCallback callback) {
    updateTextPaintMeasureState(context, textPaint, getFallbackFont());
    getFontAsync(context, new TextAppearanceFontCallback() {
          final TextAppearance this$0;
          
          final TextAppearanceFontCallback val$callback;
          
          final Context val$context;
          
          final TextPaint val$textPaint;
          
          public void onFontRetrievalFailed(int param1Int) {
            callback.onFontRetrievalFailed(param1Int);
          }
          
          public void onFontRetrieved(Typeface param1Typeface, boolean param1Boolean) {
            TextAppearance.this.updateTextPaintMeasureState(context, textPaint, param1Typeface);
            callback.onFontRetrieved(param1Typeface, param1Boolean);
          }
        });
  }
  
  public void getFontAsync(Context paramContext, TextAppearanceFontCallback paramTextAppearanceFontCallback) {
    if (!maybeLoadFontSynchronously(paramContext))
      createFallbackFont(); 
    int i = this.fontFamilyResourceId;
    if (i == 0)
      this.fontResolved = true; 
    if (this.fontResolved) {
      paramTextAppearanceFontCallback.onFontRetrieved(this.font, true);
      return;
    } 
    try {
      ResourcesCompat.FontCallback fontCallback = new ResourcesCompat.FontCallback() {
          final TextAppearance this$0;
          
          final TextAppearanceFontCallback val$callback;
          
          public void onFontRetrievalFailed(int param1Int) {
            TextAppearance.access$102(TextAppearance.this, true);
            callback.onFontRetrievalFailed(param1Int);
          }
          
          public void onFontRetrieved(Typeface param1Typeface) {
            TextAppearance textAppearance = TextAppearance.this;
            TextAppearance.access$002(textAppearance, Typeface.create(param1Typeface, textAppearance.textStyle));
            TextAppearance.access$102(TextAppearance.this, true);
            callback.onFontRetrieved(TextAppearance.this.font, false);
          }
        };
      super(this, paramTextAppearanceFontCallback);
      ResourcesCompat.getFont(paramContext, i, fontCallback, null);
    } catch (android.content.res.Resources.NotFoundException notFoundException) {
      this.fontResolved = true;
      paramTextAppearanceFontCallback.onFontRetrievalFailed(1);
    } catch (Exception exception) {
      Log.d("TextAppearance", "Error loading font " + this.fontFamily, exception);
      this.fontResolved = true;
      paramTextAppearanceFontCallback.onFontRetrievalFailed(-3);
    } 
  }
  
  public String getFontVariationSettings() {
    return this.fontVariationSettings;
  }
  
  public ColorStateList getTextColor() {
    return this.textColor;
  }
  
  public float getTextSize() {
    return this.textSize;
  }
  
  public void setFontVariationSettings(String paramString) {
    this.fontVariationSettings = paramString;
  }
  
  public void setTextColor(ColorStateList paramColorStateList) {
    this.textColor = paramColorStateList;
  }
  
  public void setTextSize(float paramFloat) {
    this.textSize = paramFloat;
  }
  
  public void updateDrawState(Context paramContext, TextPaint paramTextPaint, TextAppearanceFontCallback paramTextAppearanceFontCallback) {
    int i;
    updateMeasureState(paramContext, paramTextPaint, paramTextAppearanceFontCallback);
    ColorStateList colorStateList = this.textColor;
    if (colorStateList != null) {
      i = colorStateList.getColorForState(paramTextPaint.drawableState, this.textColor.getDefaultColor());
    } else {
      i = -16777216;
    } 
    paramTextPaint.setColor(i);
    float f1 = this.shadowRadius;
    float f3 = this.shadowDx;
    float f2 = this.shadowDy;
    colorStateList = this.shadowColor;
    if (colorStateList != null) {
      i = colorStateList.getColorForState(paramTextPaint.drawableState, this.shadowColor.getDefaultColor());
    } else {
      i = 0;
    } 
    paramTextPaint.setShadowLayer(f1, f3, f2, i);
  }
  
  public void updateMeasureState(Context paramContext, TextPaint paramTextPaint, TextAppearanceFontCallback paramTextAppearanceFontCallback) {
    if (maybeLoadFontSynchronously(paramContext) && this.fontResolved) {
      Typeface typeface = this.font;
      if (typeface != null) {
        updateTextPaintMeasureState(paramContext, paramTextPaint, typeface);
        return;
      } 
    } 
    getFontAsync(paramContext, paramTextPaint, paramTextAppearanceFontCallback);
  }
  
  public void updateTextPaintMeasureState(Context paramContext, TextPaint paramTextPaint, Typeface paramTypeface) {
    float f;
    boolean bool;
    Typeface typeface = TypefaceUtils.maybeCopyWithFontWeightAdjustment(paramContext, paramTypeface);
    if (typeface != null)
      paramTypeface = typeface; 
    paramTextPaint.setTypeface(paramTypeface);
    int i = this.textStyle & (paramTypeface.getStyle() ^ 0xFFFFFFFF);
    if ((i & 0x1) != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    paramTextPaint.setFakeBoldText(bool);
    if ((i & 0x2) != 0) {
      f = -0.25F;
    } else {
      f = 0.0F;
    } 
    paramTextPaint.setTextSkewX(f);
    paramTextPaint.setTextSize(this.textSize);
    paramTextPaint.setFontVariationSettings(this.fontVariationSettings);
    if (this.hasLetterSpacing)
      paramTextPaint.setLetterSpacing(this.letterSpacing); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\resources\TextAppearance.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */