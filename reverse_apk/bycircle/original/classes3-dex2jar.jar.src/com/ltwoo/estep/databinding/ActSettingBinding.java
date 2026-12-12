package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActSettingBinding implements ViewBinding {
  public final TopBarBinding include;
  
  public final LinearLayout llLang;
  
  public final LinearLayout llLogout;
  
  private final LinearLayout rootView;
  
  public final RecyclerView rvSetting;
  
  public final TextView tvLang;
  
  private ActSettingBinding(LinearLayout paramLinearLayout1, TopBarBinding paramTopBarBinding, LinearLayout paramLinearLayout2, LinearLayout paramLinearLayout3, RecyclerView paramRecyclerView, TextView paramTextView) {
    this.rootView = paramLinearLayout1;
    this.include = paramTopBarBinding;
    this.llLang = paramLinearLayout2;
    this.llLogout = paramLinearLayout3;
    this.rvSetting = paramRecyclerView;
    this.tvLang = paramTextView;
  }
  
  public static ActSettingBinding bind(View paramView) {
    int i = R.id.include;
    View view = ViewBindings.findChildViewById(paramView, i);
    if (view != null) {
      TopBarBinding topBarBinding = TopBarBinding.bind(view);
      i = R.id.ll_lang;
      LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
      if (linearLayout != null) {
        i = R.id.ll_logout;
        LinearLayout linearLayout1 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
        if (linearLayout1 != null) {
          i = R.id.rv_setting;
          RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
          if (recyclerView != null) {
            i = R.id.tv_lang;
            TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView != null)
              return new ActSettingBinding((LinearLayout)paramView, topBarBinding, linearLayout, linearLayout1, recyclerView, textView); 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActSettingBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActSettingBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_setting, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActSettingBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */