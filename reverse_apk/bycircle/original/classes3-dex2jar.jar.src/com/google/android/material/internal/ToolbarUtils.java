package com.google.android.material.internal;

import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.View;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.appcompat.view.menu.ActionMenuItemView;
import androidx.appcompat.widget.ActionMenuView;
import androidx.appcompat.widget.Toolbar;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

public class ToolbarUtils {
  private static final Comparator<View> VIEW_TOP_COMPARATOR = new Comparator<View>() {
      public int compare(View param1View1, View param1View2) {
        return param1View1.getTop() - param1View2.getTop();
      }
    };
  
  public static ActionMenuItemView getActionMenuItemView(Toolbar paramToolbar, int paramInt) {
    ActionMenuView actionMenuView = getActionMenuView(paramToolbar);
    if (actionMenuView != null)
      for (byte b = 0; b < actionMenuView.getChildCount(); b++) {
        View view = actionMenuView.getChildAt(b);
        if (view instanceof ActionMenuItemView) {
          ActionMenuItemView actionMenuItemView = (ActionMenuItemView)view;
          if (actionMenuItemView.getItemData().getItemId() == paramInt)
            return actionMenuItemView; 
        } 
      }  
    return null;
  }
  
  public static ActionMenuView getActionMenuView(Toolbar paramToolbar) {
    for (byte b = 0; b < paramToolbar.getChildCount(); b++) {
      View view = paramToolbar.getChildAt(b);
      if (view instanceof ActionMenuView)
        return (ActionMenuView)view; 
    } 
    return null;
  }
  
  private static ImageView getImageView(Toolbar paramToolbar, Drawable paramDrawable) {
    if (paramDrawable == null)
      return null; 
    for (byte b = 0; b < paramToolbar.getChildCount(); b++) {
      View view = paramToolbar.getChildAt(b);
      if (view instanceof ImageView) {
        ImageView imageView = (ImageView)view;
        Drawable drawable = imageView.getDrawable();
        if (drawable != null && drawable.getConstantState() != null && drawable.getConstantState().equals(paramDrawable.getConstantState()))
          return imageView; 
      } 
    } 
    return null;
  }
  
  public static ImageView getLogoImageView(Toolbar paramToolbar) {
    return getImageView(paramToolbar, paramToolbar.getLogo());
  }
  
  public static ImageButton getNavigationIconButton(Toolbar paramToolbar) {
    Drawable drawable = paramToolbar.getNavigationIcon();
    if (drawable == null)
      return null; 
    for (byte b = 0; b < paramToolbar.getChildCount(); b++) {
      View view = paramToolbar.getChildAt(b);
      if (view instanceof ImageButton) {
        ImageButton imageButton = (ImageButton)view;
        if (imageButton.getDrawable() == drawable)
          return imageButton; 
      } 
    } 
    return null;
  }
  
  public static View getSecondaryActionMenuItemView(Toolbar paramToolbar) {
    ActionMenuView actionMenuView = getActionMenuView(paramToolbar);
    return (actionMenuView != null && actionMenuView.getChildCount() > 1) ? actionMenuView.getChildAt(0) : null;
  }
  
  public static TextView getSubtitleTextView(Toolbar paramToolbar) {
    TextView textView;
    List<TextView> list = getTextViewsWithText(paramToolbar, paramToolbar.getSubtitle());
    if (list.isEmpty()) {
      list = null;
    } else {
      textView = (TextView)Collections.max(list, VIEW_TOP_COMPARATOR);
    } 
    return textView;
  }
  
  private static List<TextView> getTextViewsWithText(Toolbar paramToolbar, CharSequence paramCharSequence) {
    ArrayList<TextView> arrayList = new ArrayList();
    for (byte b = 0; b < paramToolbar.getChildCount(); b++) {
      View view = paramToolbar.getChildAt(b);
      if (view instanceof TextView) {
        TextView textView = (TextView)view;
        if (TextUtils.equals(textView.getText(), paramCharSequence))
          arrayList.add(textView); 
      } 
    } 
    return arrayList;
  }
  
  public static TextView getTitleTextView(Toolbar paramToolbar) {
    TextView textView;
    List<TextView> list = getTextViewsWithText(paramToolbar, paramToolbar.getTitle());
    if (list.isEmpty()) {
      list = null;
    } else {
      textView = (TextView)Collections.min(list, VIEW_TOP_COMPARATOR);
    } 
    return textView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\ToolbarUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */