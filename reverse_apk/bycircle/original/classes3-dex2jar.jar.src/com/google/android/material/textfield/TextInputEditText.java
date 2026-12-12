package com.google.android.material.textfield;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Point;
import android.graphics.Rect;
import android.text.Editable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import androidx.appcompat.R;
import androidx.appcompat.widget.AppCompatEditText;
import com.google.android.material.R;
import com.google.android.material.internal.ManufacturerUtils;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;

public class TextInputEditText extends AppCompatEditText {
  private final Rect parentRect = new Rect();
  
  private boolean textInputLayoutFocusedRectEnabled;
  
  public TextInputEditText(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public TextInputEditText(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.editTextStyle);
  }
  
  public TextInputEditText(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, 0), paramAttributeSet, paramInt);
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(paramContext, paramAttributeSet, R.styleable.TextInputEditText, paramInt, R.style.Widget_Design_TextInputEditText, new int[0]);
    setTextInputLayoutFocusedRectEnabled(typedArray.getBoolean(R.styleable.TextInputEditText_textInputLayoutFocusedRectEnabled, false));
    typedArray.recycle();
  }
  
  private String getAccessibilityNodeInfoText(TextInputLayout paramTextInputLayout) {
    Editable editable = getText();
    CharSequence charSequence = paramTextInputLayout.getHint();
    boolean bool1 = TextUtils.isEmpty((CharSequence)editable);
    boolean bool2 = TextUtils.isEmpty(charSequence);
    String str = "";
    if (!bool2) {
      charSequence = charSequence.toString();
    } else {
      charSequence = "";
    } 
    if (!bool1) {
      StringBuilder stringBuilder = (new StringBuilder()).append(editable);
      if (!TextUtils.isEmpty(charSequence))
        str = ", " + charSequence; 
      return stringBuilder.append(str).toString();
    } 
    return (String)(!TextUtils.isEmpty(charSequence) ? charSequence : "");
  }
  
  private CharSequence getHintFromLayout() {
    TextInputLayout textInputLayout = getTextInputLayout();
    if (textInputLayout != null) {
      CharSequence charSequence = textInputLayout.getHint();
    } else {
      textInputLayout = null;
    } 
    return (CharSequence)textInputLayout;
  }
  
  private TextInputLayout getTextInputLayout() {
    for (ViewParent viewParent = getParent(); viewParent instanceof android.view.View; viewParent = viewParent.getParent()) {
      if (viewParent instanceof TextInputLayout)
        return (TextInputLayout)viewParent; 
    } 
    return null;
  }
  
  private boolean shouldUseTextInputLayoutFocusedRect(TextInputLayout paramTextInputLayout) {
    boolean bool;
    if (paramTextInputLayout != null && this.textInputLayoutFocusedRectEnabled) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void getFocusedRect(Rect paramRect) {
    super.getFocusedRect(paramRect);
    TextInputLayout textInputLayout = getTextInputLayout();
    if (shouldUseTextInputLayoutFocusedRect(textInputLayout) && paramRect != null) {
      textInputLayout.getFocusedRect(this.parentRect);
      paramRect.bottom = this.parentRect.bottom;
    } 
  }
  
  public boolean getGlobalVisibleRect(Rect paramRect, Point paramPoint) {
    TextInputLayout textInputLayout = getTextInputLayout();
    if (shouldUseTextInputLayoutFocusedRect(textInputLayout)) {
      boolean bool = textInputLayout.getGlobalVisibleRect(paramRect, paramPoint);
      if (bool && paramPoint != null)
        paramPoint.offset(-getScrollX(), -getScrollY()); 
      return bool;
    } 
    return super.getGlobalVisibleRect(paramRect, paramPoint);
  }
  
  public CharSequence getHint() {
    TextInputLayout textInputLayout = getTextInputLayout();
    return (textInputLayout != null && textInputLayout.isProvidingHint()) ? textInputLayout.getHint() : super.getHint();
  }
  
  public boolean isTextInputLayoutFocusedRectEnabled() {
    return this.textInputLayoutFocusedRectEnabled;
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    TextInputLayout textInputLayout = getTextInputLayout();
    if (textInputLayout != null && textInputLayout.isProvidingHint() && super.getHint() == null && ManufacturerUtils.isMeizuDevice())
      setHint(""); 
  }
  
  public InputConnection onCreateInputConnection(EditorInfo paramEditorInfo) {
    InputConnection inputConnection = super.onCreateInputConnection(paramEditorInfo);
    if (inputConnection != null && paramEditorInfo.hintText == null)
      paramEditorInfo.hintText = getHintFromLayout(); 
    return inputConnection;
  }
  
  public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo paramAccessibilityNodeInfo) {
    super.onInitializeAccessibilityNodeInfo(paramAccessibilityNodeInfo);
    getTextInputLayout();
  }
  
  public boolean requestRectangleOnScreen(Rect paramRect) {
    TextInputLayout textInputLayout = getTextInputLayout();
    if (shouldUseTextInputLayoutFocusedRect(textInputLayout) && paramRect != null) {
      int j = textInputLayout.getHeight();
      int i = getHeight();
      this.parentRect.set(paramRect.left, paramRect.top, paramRect.right, paramRect.bottom + j - i);
      return super.requestRectangleOnScreen(this.parentRect);
    } 
    return super.requestRectangleOnScreen(paramRect);
  }
  
  public void setTextInputLayoutFocusedRectEnabled(boolean paramBoolean) {
    this.textInputLayoutFocusedRectEnabled = paramBoolean;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\textfield\TextInputEditText.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */