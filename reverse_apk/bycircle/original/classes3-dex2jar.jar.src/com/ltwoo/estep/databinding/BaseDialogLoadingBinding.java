package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class BaseDialogLoadingBinding implements ViewBinding {
  public final TextView idTvLoadingDialogText;
  
  public final ProgressBar loadingProgress;
  
  private final CardView rootView;
  
  private BaseDialogLoadingBinding(CardView paramCardView, TextView paramTextView, ProgressBar paramProgressBar) {
    this.rootView = paramCardView;
    this.idTvLoadingDialogText = paramTextView;
    this.loadingProgress = paramProgressBar;
  }
  
  public static BaseDialogLoadingBinding bind(View paramView) {
    int i = R.id.id_tv_loading_dialog_text;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.loading_progress;
      ProgressBar progressBar = (ProgressBar)ViewBindings.findChildViewById(paramView, i);
      if (progressBar != null)
        return new BaseDialogLoadingBinding((CardView)paramView, textView, progressBar); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static BaseDialogLoadingBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static BaseDialogLoadingBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.base_dialog_loading, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public CardView getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\BaseDialogLoadingBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */