package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class DialogPermissionMsgBinding implements ViewBinding {
  private final CardView rootView;
  
  public final TextView tvAgree;
  
  public final TextView tvPermissionTxt;
  
  public final TextView tvRefuse;
  
  private DialogPermissionMsgBinding(CardView paramCardView, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3) {
    this.rootView = paramCardView;
    this.tvAgree = paramTextView1;
    this.tvPermissionTxt = paramTextView2;
    this.tvRefuse = paramTextView3;
  }
  
  public static DialogPermissionMsgBinding bind(View paramView) {
    int i = R.id.tv_agree;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.tv_permission_txt;
      TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView1 != null) {
        i = R.id.tv_refuse;
        TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView2 != null)
          return new DialogPermissionMsgBinding((CardView)paramView, textView, textView1, textView2); 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogPermissionMsgBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogPermissionMsgBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_permission_msg, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public CardView getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogPermissionMsgBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */