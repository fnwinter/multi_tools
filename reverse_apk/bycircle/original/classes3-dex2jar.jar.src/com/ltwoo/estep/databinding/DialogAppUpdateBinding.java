package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.constraintlayout.widget.Guideline;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class DialogAppUpdateBinding implements ViewBinding {
  public final TextView dialogTitle;
  
  public final Guideline guideline14;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvCancel;
  
  public final TextView tvUpdate;
  
  public final TextView tvUpdateTxt;
  
  private DialogAppUpdateBinding(ConstraintLayout paramConstraintLayout, TextView paramTextView1, Guideline paramGuideline, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4) {
    this.rootView = paramConstraintLayout;
    this.dialogTitle = paramTextView1;
    this.guideline14 = paramGuideline;
    this.tvCancel = paramTextView2;
    this.tvUpdate = paramTextView3;
    this.tvUpdateTxt = paramTextView4;
  }
  
  public static DialogAppUpdateBinding bind(View paramView) {
    int i = R.id.dialog_title;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.guideline14;
      Guideline guideline = (Guideline)ViewBindings.findChildViewById(paramView, i);
      if (guideline != null) {
        i = R.id.tv_cancel;
        TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView1 != null) {
          i = R.id.tv_update;
          TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView2 != null) {
            i = R.id.tv_update_txt;
            TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView3 != null)
              return new DialogAppUpdateBinding((ConstraintLayout)paramView, textView, guideline, textView1, textView2, textView3); 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogAppUpdateBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogAppUpdateBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_app_update, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogAppUpdateBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */