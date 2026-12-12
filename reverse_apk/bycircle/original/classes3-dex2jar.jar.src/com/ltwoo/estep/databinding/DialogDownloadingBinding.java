package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.dinuscxj.progressbar.CircleProgressBar;
import com.ltwoo.estep.R;

public final class DialogDownloadingBinding implements ViewBinding {
  public final CircleProgressBar progressBar;
  
  private final ConstraintLayout rootView;
  
  public final TextView textView5;
  
  private DialogDownloadingBinding(ConstraintLayout paramConstraintLayout, CircleProgressBar paramCircleProgressBar, TextView paramTextView) {
    this.rootView = paramConstraintLayout;
    this.progressBar = paramCircleProgressBar;
    this.textView5 = paramTextView;
  }
  
  public static DialogDownloadingBinding bind(View paramView) {
    int i = R.id.progressBar;
    CircleProgressBar circleProgressBar = (CircleProgressBar)ViewBindings.findChildViewById(paramView, i);
    if (circleProgressBar != null) {
      i = R.id.textView5;
      TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView != null)
        return new DialogDownloadingBinding((ConstraintLayout)paramView, circleProgressBar, textView); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogDownloadingBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogDownloadingBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_downloading, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogDownloadingBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */