package com.google.android.material.internal;

import android.content.Context;
import android.graphics.Typeface;
import android.text.TextPaint;
import com.google.android.material.resources.TextAppearance;
import com.google.android.material.resources.TextAppearanceFontCallback;
import java.lang.ref.WeakReference;

public class TextDrawableHelper {
  private WeakReference<TextDrawableDelegate> delegate = new WeakReference<>(null);
  
  private final TextAppearanceFontCallback fontCallback = new TextAppearanceFontCallback() {
      final TextDrawableHelper this$0;
      
      public void onFontRetrievalFailed(int param1Int) {
        TextDrawableHelper.access$002(TextDrawableHelper.this, true);
        TextDrawableHelper.TextDrawableDelegate textDrawableDelegate = TextDrawableHelper.this.delegate.get();
        if (textDrawableDelegate != null)
          textDrawableDelegate.onTextSizeChange(); 
      }
      
      public void onFontRetrieved(Typeface param1Typeface, boolean param1Boolean) {
        if (param1Boolean)
          return; 
        TextDrawableHelper.access$002(TextDrawableHelper.this, true);
        TextDrawableHelper.TextDrawableDelegate textDrawableDelegate = TextDrawableHelper.this.delegate.get();
        if (textDrawableDelegate != null)
          textDrawableDelegate.onTextSizeChange(); 
      }
    };
  
  private TextAppearance textAppearance;
  
  private float textHeight;
  
  private final TextPaint textPaint = new TextPaint(1);
  
  private boolean textSizeDirty = true;
  
  private float textWidth;
  
  public TextDrawableHelper(TextDrawableDelegate paramTextDrawableDelegate) {
    setDelegate(paramTextDrawableDelegate);
  }
  
  private float calculateTextHeight(String paramString) {
    return (paramString == null) ? 0.0F : Math.abs((this.textPaint.getFontMetrics()).ascent);
  }
  
  private float calculateTextWidth(CharSequence paramCharSequence) {
    return (paramCharSequence == null) ? 0.0F : this.textPaint.measureText(paramCharSequence, 0, paramCharSequence.length());
  }
  
  private void refreshTextDimens(String paramString) {
    this.textWidth = calculateTextWidth(paramString);
    this.textHeight = calculateTextHeight(paramString);
    this.textSizeDirty = false;
  }
  
  public TextAppearance getTextAppearance() {
    return this.textAppearance;
  }
  
  public float getTextHeight(String paramString) {
    if (!this.textSizeDirty)
      return this.textHeight; 
    refreshTextDimens(paramString);
    return this.textHeight;
  }
  
  public TextPaint getTextPaint() {
    return this.textPaint;
  }
  
  public float getTextWidth(String paramString) {
    if (!this.textSizeDirty)
      return this.textWidth; 
    refreshTextDimens(paramString);
    return this.textWidth;
  }
  
  public boolean isTextWidthDirty() {
    return this.textSizeDirty;
  }
  
  public void setDelegate(TextDrawableDelegate paramTextDrawableDelegate) {
    this.delegate = new WeakReference<>(paramTextDrawableDelegate);
  }
  
  public void setTextAppearance(TextAppearance paramTextAppearance, Context paramContext) {
    if (this.textAppearance != paramTextAppearance) {
      this.textAppearance = paramTextAppearance;
      if (paramTextAppearance != null) {
        paramTextAppearance.updateMeasureState(paramContext, this.textPaint, this.fontCallback);
        TextDrawableDelegate textDrawableDelegate1 = this.delegate.get();
        if (textDrawableDelegate1 != null)
          this.textPaint.drawableState = textDrawableDelegate1.getState(); 
        paramTextAppearance.updateDrawState(paramContext, this.textPaint, this.fontCallback);
        this.textSizeDirty = true;
      } 
      TextDrawableDelegate textDrawableDelegate = this.delegate.get();
      if (textDrawableDelegate != null) {
        textDrawableDelegate.onTextSizeChange();
        textDrawableDelegate.onStateChange(textDrawableDelegate.getState());
      } 
    } 
  }
  
  public void setTextSizeDirty(boolean paramBoolean) {
    this.textSizeDirty = paramBoolean;
  }
  
  public void setTextWidthDirty(boolean paramBoolean) {
    this.textSizeDirty = paramBoolean;
  }
  
  public void updateTextPaintDrawState(Context paramContext) {
    this.textAppearance.updateDrawState(paramContext, this.textPaint, this.fontCallback);
  }
  
  public static interface TextDrawableDelegate {
    int[] getState();
    
    boolean onStateChange(int[] param1ArrayOfint);
    
    void onTextSizeChange();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\TextDrawableHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */