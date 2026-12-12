package com.blankj.utilcode.util;

import android.content.ClipData;
import android.content.ClipDescription;
import android.content.ClipboardManager;
import android.content.Context;

public final class ClipboardUtils {
  private ClipboardUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static void addChangedListener(ClipboardManager.OnPrimaryClipChangedListener paramOnPrimaryClipChangedListener) {
    ((ClipboardManager)Utils.getApp().getSystemService("clipboard")).addPrimaryClipChangedListener(paramOnPrimaryClipChangedListener);
  }
  
  public static void clear() {
    ((ClipboardManager)Utils.getApp().getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText(null, ""));
  }
  
  public static void copyText(CharSequence paramCharSequence) {
    ((ClipboardManager)Utils.getApp().getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText(Utils.getApp().getPackageName(), paramCharSequence));
  }
  
  public static void copyText(CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    ((ClipboardManager)Utils.getApp().getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText(paramCharSequence1, paramCharSequence2));
  }
  
  public static CharSequence getLabel() {
    ClipDescription clipDescription = ((ClipboardManager)Utils.getApp().getSystemService("clipboard")).getPrimaryClipDescription();
    if (clipDescription == null)
      return ""; 
    CharSequence charSequence = clipDescription.getLabel();
    return (charSequence == null) ? "" : charSequence;
  }
  
  public static CharSequence getText() {
    ClipData clipData = ((ClipboardManager)Utils.getApp().getSystemService("clipboard")).getPrimaryClip();
    if (clipData != null && clipData.getItemCount() > 0) {
      CharSequence charSequence = clipData.getItemAt(0).coerceToText((Context)Utils.getApp());
      if (charSequence != null)
        return charSequence; 
    } 
    return "";
  }
  
  public static void removeChangedListener(ClipboardManager.OnPrimaryClipChangedListener paramOnPrimaryClipChangedListener) {
    ((ClipboardManager)Utils.getApp().getSystemService("clipboard")).removePrimaryClipChangedListener(paramOnPrimaryClipChangedListener);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ClipboardUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */