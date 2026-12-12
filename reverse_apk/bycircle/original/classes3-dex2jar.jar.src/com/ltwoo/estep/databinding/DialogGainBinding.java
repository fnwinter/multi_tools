package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatSeekBar;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;
import com.ltwoo.estep.view.LongClickImageView;

public final class DialogGainBinding implements ViewBinding {
  public final TextView dialogTitle;
  
  public final FrameLayout frameLayout2;
  
  public final ImageView imageView12;
  
  public final LongClickImageView ivAdd;
  
  public final LongClickImageView ivReduce;
  
  public final LinearLayout llFdFineTuning;
  
  private final LinearLayout rootView;
  
  public final AppCompatSeekBar sbPower;
  
  public final TextView tvCancel;
  
  public final TextView tvContent;
  
  public final TextView tvOk;
  
  public final TextView tvPowerOutput;
  
  private DialogGainBinding(LinearLayout paramLinearLayout1, TextView paramTextView1, FrameLayout paramFrameLayout, ImageView paramImageView, LongClickImageView paramLongClickImageView1, LongClickImageView paramLongClickImageView2, LinearLayout paramLinearLayout2, AppCompatSeekBar paramAppCompatSeekBar, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4, TextView paramTextView5) {
    this.rootView = paramLinearLayout1;
    this.dialogTitle = paramTextView1;
    this.frameLayout2 = paramFrameLayout;
    this.imageView12 = paramImageView;
    this.ivAdd = paramLongClickImageView1;
    this.ivReduce = paramLongClickImageView2;
    this.llFdFineTuning = paramLinearLayout2;
    this.sbPower = paramAppCompatSeekBar;
    this.tvCancel = paramTextView2;
    this.tvContent = paramTextView3;
    this.tvOk = paramTextView4;
    this.tvPowerOutput = paramTextView5;
  }
  
  public static DialogGainBinding bind(View paramView) {
    int i = R.id.dialog_title;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.frameLayout2;
      FrameLayout frameLayout = (FrameLayout)ViewBindings.findChildViewById(paramView, i);
      if (frameLayout != null) {
        i = R.id.imageView12;
        ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
        if (imageView != null) {
          i = R.id.iv_add;
          LongClickImageView longClickImageView = (LongClickImageView)ViewBindings.findChildViewById(paramView, i);
          if (longClickImageView != null) {
            i = R.id.iv_reduce;
            LongClickImageView longClickImageView1 = (LongClickImageView)ViewBindings.findChildViewById(paramView, i);
            if (longClickImageView1 != null) {
              i = R.id.ll_fd_fineTuning;
              LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
              if (linearLayout != null) {
                i = R.id.sb_power;
                AppCompatSeekBar appCompatSeekBar = (AppCompatSeekBar)ViewBindings.findChildViewById(paramView, i);
                if (appCompatSeekBar != null) {
                  i = R.id.tv_cancel;
                  TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                  if (textView1 != null) {
                    i = R.id.tv_content;
                    TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                    if (textView2 != null) {
                      i = R.id.tv_ok;
                      TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                      if (textView3 != null) {
                        i = R.id.tv_power_output;
                        TextView textView4 = (TextView)ViewBindings.findChildViewById(paramView, i);
                        if (textView4 != null)
                          return new DialogGainBinding((LinearLayout)paramView, textView, frameLayout, imageView, longClickImageView, longClickImageView1, linearLayout, appCompatSeekBar, textView1, textView2, textView3, textView4); 
                      } 
                    } 
                  } 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogGainBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogGainBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_gain, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogGainBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */