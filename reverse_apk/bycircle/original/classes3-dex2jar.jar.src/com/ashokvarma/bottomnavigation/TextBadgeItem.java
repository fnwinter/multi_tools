package com.ashokvarma.bottomnavigation;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.text.TextUtils;
import android.widget.TextView;
import androidx.core.content.ContextCompat;

public class TextBadgeItem extends BadgeItem<TextBadgeItem> {
  private int mBackgroundColor = -65536;
  
  private String mBackgroundColorCode;
  
  private int mBackgroundColorResource;
  
  private int mBorderColor = -1;
  
  private String mBorderColorCode;
  
  private int mBorderColorResource;
  
  private int mBorderWidthInPixels = 0;
  
  private CharSequence mText;
  
  private int mTextColor = -1;
  
  private String mTextColorCode;
  
  private int mTextColorResource;
  
  private int getBackgroundColor(Context paramContext) {
    int i = this.mBackgroundColorResource;
    return (i != 0) ? ContextCompat.getColor(paramContext, i) : (!TextUtils.isEmpty(this.mBackgroundColorCode) ? Color.parseColor(this.mBackgroundColorCode) : this.mBackgroundColor);
  }
  
  private GradientDrawable getBadgeDrawable(Context paramContext) {
    GradientDrawable gradientDrawable = new GradientDrawable();
    gradientDrawable.setShape(0);
    gradientDrawable.setCornerRadius(paramContext.getResources().getDimensionPixelSize(R.dimen.badge_corner_radius));
    gradientDrawable.setColor(getBackgroundColor(paramContext));
    gradientDrawable.setStroke(getBorderWidth(), getBorderColor(paramContext));
    return gradientDrawable;
  }
  
  private int getBorderColor(Context paramContext) {
    int i = this.mBorderColorResource;
    return (i != 0) ? ContextCompat.getColor(paramContext, i) : (!TextUtils.isEmpty(this.mBorderColorCode) ? Color.parseColor(this.mBorderColorCode) : this.mBorderColor);
  }
  
  private int getBorderWidth() {
    return this.mBorderWidthInPixels;
  }
  
  private CharSequence getText() {
    return this.mText;
  }
  
  private int getTextColor(Context paramContext) {
    int i = this.mTextColorResource;
    return (i != 0) ? ContextCompat.getColor(paramContext, i) : (!TextUtils.isEmpty(this.mTextColorCode) ? Color.parseColor(this.mTextColorCode) : this.mTextColor);
  }
  
  private void refreshDrawable() {
    if (isWeakReferenceValid()) {
      TextView textView = (TextView)getTextView().get();
      textView.setBackgroundDrawable((Drawable)getBadgeDrawable(textView.getContext()));
    } 
  }
  
  private void setTextColor() {
    if (isWeakReferenceValid()) {
      TextView textView = (TextView)getTextView().get();
      textView.setTextColor(getTextColor(textView.getContext()));
    } 
  }
  
  void bindToBottomTabInternal(BottomNavigationTab paramBottomNavigationTab) {
    Context context = paramBottomNavigationTab.getContext();
    GradientDrawable gradientDrawable = getBadgeDrawable(context);
    paramBottomNavigationTab.badgeView.setBackgroundDrawable((Drawable)gradientDrawable);
    paramBottomNavigationTab.badgeView.setTextColor(getTextColor(context));
    paramBottomNavigationTab.badgeView.setText(getText());
  }
  
  TextBadgeItem getSubInstance() {
    return this;
  }
  
  public TextBadgeItem setBackgroundColor(int paramInt) {
    this.mBackgroundColor = paramInt;
    refreshDrawable();
    return this;
  }
  
  public TextBadgeItem setBackgroundColor(String paramString) {
    this.mBackgroundColorCode = paramString;
    refreshDrawable();
    return this;
  }
  
  public TextBadgeItem setBackgroundColorResource(int paramInt) {
    this.mBackgroundColorResource = paramInt;
    refreshDrawable();
    return this;
  }
  
  public TextBadgeItem setBorderColor(int paramInt) {
    this.mBorderColor = paramInt;
    refreshDrawable();
    return this;
  }
  
  public TextBadgeItem setBorderColor(String paramString) {
    this.mBorderColorCode = paramString;
    refreshDrawable();
    return this;
  }
  
  public TextBadgeItem setBorderColorResource(int paramInt) {
    this.mBorderColorResource = paramInt;
    refreshDrawable();
    return this;
  }
  
  public TextBadgeItem setBorderWidth(int paramInt) {
    this.mBorderWidthInPixels = paramInt;
    refreshDrawable();
    return this;
  }
  
  public TextBadgeItem setText(CharSequence paramCharSequence) {
    this.mText = paramCharSequence;
    if (isWeakReferenceValid()) {
      TextView textView = (TextView)getTextView().get();
      if (!TextUtils.isEmpty(paramCharSequence))
        textView.setText(paramCharSequence); 
    } 
    return this;
  }
  
  public TextBadgeItem setTextColor(int paramInt) {
    this.mTextColor = paramInt;
    setTextColor();
    return this;
  }
  
  public TextBadgeItem setTextColor(String paramString) {
    this.mTextColorCode = paramString;
    setTextColor();
    return this;
  }
  
  public TextBadgeItem setTextColorResource(int paramInt) {
    this.mTextColorResource = paramInt;
    setTextColor();
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ashokvarma\bottomnavigation\TextBadgeItem.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */