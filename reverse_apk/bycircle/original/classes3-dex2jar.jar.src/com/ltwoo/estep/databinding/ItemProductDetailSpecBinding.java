package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ItemProductDetailSpecBinding implements ViewBinding {
  private final LinearLayout rootView;
  
  public final TextView specTitle;
  
  public final TextView specValue;
  
  private ItemProductDetailSpecBinding(LinearLayout paramLinearLayout, TextView paramTextView1, TextView paramTextView2) {
    this.rootView = paramLinearLayout;
    this.specTitle = paramTextView1;
    this.specValue = paramTextView2;
  }
  
  public static ItemProductDetailSpecBinding bind(View paramView) {
    int i = R.id.spec_title;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.spec_value;
      TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView1 != null)
        return new ItemProductDetailSpecBinding((LinearLayout)paramView, textView, textView1); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemProductDetailSpecBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemProductDetailSpecBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_product_detail_spec, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemProductDetailSpecBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */