package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class DialogInputBinding implements ViewBinding {
  public final TextView dialogTitle;
  
  public final EditText etContent;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvCancel;
  
  public final TextView tvOk;
  
  private DialogInputBinding(ConstraintLayout paramConstraintLayout, TextView paramTextView1, EditText paramEditText, TextView paramTextView2, TextView paramTextView3) {
    this.rootView = paramConstraintLayout;
    this.dialogTitle = paramTextView1;
    this.etContent = paramEditText;
    this.tvCancel = paramTextView2;
    this.tvOk = paramTextView3;
  }
  
  public static DialogInputBinding bind(View paramView) {
    int i = R.id.dialog_title;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.et_content;
      EditText editText = (EditText)ViewBindings.findChildViewById(paramView, i);
      if (editText != null) {
        i = R.id.tv_cancel;
        TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView1 != null) {
          i = R.id.tv_ok;
          TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView2 != null)
            return new DialogInputBinding((ConstraintLayout)paramView, textView, editText, textView1, textView2); 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogInputBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogInputBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_input, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogInputBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */