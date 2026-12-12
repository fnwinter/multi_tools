package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ItemPopLocationBinding implements ViewBinding {
  public final TextView itemLocationDes;
  
  public final TextView itemLocationKey;
  
  private final LinearLayout rootView;
  
  private ItemPopLocationBinding(LinearLayout paramLinearLayout, TextView paramTextView1, TextView paramTextView2) {
    this.rootView = paramLinearLayout;
    this.itemLocationDes = paramTextView1;
    this.itemLocationKey = paramTextView2;
  }
  
  public static ItemPopLocationBinding bind(View paramView) {
    int i = R.id.item_location_des;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.item_location_key;
      TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView1 != null)
        return new ItemPopLocationBinding((LinearLayout)paramView, textView, textView1); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemPopLocationBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemPopLocationBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_pop_location, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemPopLocationBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */