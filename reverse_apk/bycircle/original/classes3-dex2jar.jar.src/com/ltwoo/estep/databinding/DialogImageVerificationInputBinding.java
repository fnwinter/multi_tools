package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class DialogImageVerificationInputBinding implements ViewBinding {
  public final EditText etContent;
  
  public final ImageView ivCode;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvCancel;
  
  public final TextView tvOk;
  
  private DialogImageVerificationInputBinding(ConstraintLayout paramConstraintLayout, EditText paramEditText, ImageView paramImageView, TextView paramTextView1, TextView paramTextView2) {
    this.rootView = paramConstraintLayout;
    this.etContent = paramEditText;
    this.ivCode = paramImageView;
    this.tvCancel = paramTextView1;
    this.tvOk = paramTextView2;
  }
  
  public static DialogImageVerificationInputBinding bind(View paramView) {
    int i = R.id.et_content;
    EditText editText = (EditText)ViewBindings.findChildViewById(paramView, i);
    if (editText != null) {
      i = R.id.iv_code;
      ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView != null) {
        i = R.id.tv_cancel;
        TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView != null) {
          i = R.id.tv_ok;
          TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView1 != null)
            return new DialogImageVerificationInputBinding((ConstraintLayout)paramView, editText, imageView, textView, textView1); 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogImageVerificationInputBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogImageVerificationInputBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_image_verification_input, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogImageVerificationInputBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */