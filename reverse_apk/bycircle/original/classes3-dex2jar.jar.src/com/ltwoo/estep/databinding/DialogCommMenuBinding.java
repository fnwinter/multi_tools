package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class DialogCommMenuBinding implements ViewBinding {
  public final LinearLayout llCommMenuFollow;
  
  public final LinearLayout llCommMenuHome;
  
  private final LinearLayout rootView;
  
  private DialogCommMenuBinding(LinearLayout paramLinearLayout1, LinearLayout paramLinearLayout2, LinearLayout paramLinearLayout3) {
    this.rootView = paramLinearLayout1;
    this.llCommMenuFollow = paramLinearLayout2;
    this.llCommMenuHome = paramLinearLayout3;
  }
  
  public static DialogCommMenuBinding bind(View paramView) {
    int i = R.id.ll_comm_menu_follow;
    LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
    if (linearLayout != null) {
      i = R.id.ll_comm_menu_home;
      LinearLayout linearLayout1 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
      if (linearLayout1 != null)
        return new DialogCommMenuBinding((LinearLayout)paramView, linearLayout, linearLayout1); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogCommMenuBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogCommMenuBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_comm_menu, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogCommMenuBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */