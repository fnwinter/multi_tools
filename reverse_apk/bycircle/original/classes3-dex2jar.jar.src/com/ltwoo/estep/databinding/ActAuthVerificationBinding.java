package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActAuthVerificationBinding implements ViewBinding {
  public final TopBarBinding include;
  
  public final ImageView ivArrow;
  
  public final LinearLayout llActivate;
  
  public final LinearLayout llLocation;
  
  public final LinearLayout llTime;
  
  private final LinearLayout rootView;
  
  public final TextView tvActivateStatus;
  
  public final TextView tvLocation;
  
  public final TextView tvSellChannel;
  
  public final TextView tvSellType;
  
  public final TextView tvSerialNum;
  
  public final TextView tvSn;
  
  public final TextView tvTime;
  
  private ActAuthVerificationBinding(LinearLayout paramLinearLayout1, TopBarBinding paramTopBarBinding, ImageView paramImageView, LinearLayout paramLinearLayout2, LinearLayout paramLinearLayout3, LinearLayout paramLinearLayout4, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4, TextView paramTextView5, TextView paramTextView6, TextView paramTextView7) {
    this.rootView = paramLinearLayout1;
    this.include = paramTopBarBinding;
    this.ivArrow = paramImageView;
    this.llActivate = paramLinearLayout2;
    this.llLocation = paramLinearLayout3;
    this.llTime = paramLinearLayout4;
    this.tvActivateStatus = paramTextView1;
    this.tvLocation = paramTextView2;
    this.tvSellChannel = paramTextView3;
    this.tvSellType = paramTextView4;
    this.tvSerialNum = paramTextView5;
    this.tvSn = paramTextView6;
    this.tvTime = paramTextView7;
  }
  
  public static ActAuthVerificationBinding bind(View paramView) {
    int i = R.id.include;
    View view = ViewBindings.findChildViewById(paramView, i);
    if (view != null) {
      TopBarBinding topBarBinding = TopBarBinding.bind(view);
      i = R.id.iv_arrow;
      ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView != null) {
        i = R.id.ll_activate;
        LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
        if (linearLayout != null) {
          i = R.id.ll_location;
          LinearLayout linearLayout1 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
          if (linearLayout1 != null) {
            i = R.id.ll_time;
            LinearLayout linearLayout2 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
            if (linearLayout2 != null) {
              i = R.id.tv_activate_status;
              TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
              if (textView != null) {
                i = R.id.tv_location;
                TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                if (textView1 != null) {
                  i = R.id.tv_sellChannel;
                  TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                  if (textView2 != null) {
                    i = R.id.tv_sellType;
                    TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                    if (textView3 != null) {
                      i = R.id.tv_serialNum;
                      TextView textView4 = (TextView)ViewBindings.findChildViewById(paramView, i);
                      if (textView4 != null) {
                        i = R.id.tv_sn;
                        TextView textView5 = (TextView)ViewBindings.findChildViewById(paramView, i);
                        if (textView5 != null) {
                          i = R.id.tv_time;
                          TextView textView6 = (TextView)ViewBindings.findChildViewById(paramView, i);
                          if (textView6 != null)
                            return new ActAuthVerificationBinding((LinearLayout)paramView, topBarBinding, imageView, linearLayout, linearLayout1, linearLayout2, textView, textView1, textView2, textView3, textView4, textView5, textView6); 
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
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActAuthVerificationBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActAuthVerificationBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_auth_verification, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActAuthVerificationBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */