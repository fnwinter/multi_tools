package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class DialogAllFineTuningTipBinding implements ViewBinding {
  public final TextView dialogTitle;
  
  private final LinearLayout rootView;
  
  public final TextView textView9;
  
  public final TextView tvOk;
  
  private DialogAllFineTuningTipBinding(LinearLayout paramLinearLayout, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3) {
    this.rootView = paramLinearLayout;
    this.dialogTitle = paramTextView1;
    this.textView9 = paramTextView2;
    this.tvOk = paramTextView3;
  }
  
  public static DialogAllFineTuningTipBinding bind(View paramView) {
    int i = R.id.dialog_title;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.textView9;
      TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView1 != null) {
        i = R.id.tv_ok;
        TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView2 != null)
          return new DialogAllFineTuningTipBinding((LinearLayout)paramView, textView, textView1, textView2); 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogAllFineTuningTipBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogAllFineTuningTipBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_all_fine_tuning_tip, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogAllFineTuningTipBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */