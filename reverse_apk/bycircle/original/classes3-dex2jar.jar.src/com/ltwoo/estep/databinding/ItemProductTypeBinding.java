package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ItemProductTypeBinding implements ViewBinding {
  public final TextView content1;
  
  public final TextView content2;
  
  public final LinearLayout ll;
  
  private final LinearLayout rootView;
  
  private ItemProductTypeBinding(LinearLayout paramLinearLayout1, TextView paramTextView1, TextView paramTextView2, LinearLayout paramLinearLayout2) {
    this.rootView = paramLinearLayout1;
    this.content1 = paramTextView1;
    this.content2 = paramTextView2;
    this.ll = paramLinearLayout2;
  }
  
  public static ItemProductTypeBinding bind(View paramView) {
    LinearLayout linearLayout;
    int i = R.id.content_1;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.content_2;
      TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView1 != null) {
        linearLayout = (LinearLayout)paramView;
        return new ItemProductTypeBinding(linearLayout, textView, textView1, linearLayout);
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(linearLayout.getResources().getResourceName(i)));
  }
  
  public static ItemProductTypeBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemProductTypeBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_product_type, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemProductTypeBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */