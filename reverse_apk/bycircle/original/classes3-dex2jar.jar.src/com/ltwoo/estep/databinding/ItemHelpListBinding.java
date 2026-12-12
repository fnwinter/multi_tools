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

public final class ItemHelpListBinding implements ViewBinding {
  private final LinearLayout rootView;
  
  public final RecyclerView rvItem;
  
  public final TextView tvTitle;
  
  private ItemHelpListBinding(LinearLayout paramLinearLayout, RecyclerView paramRecyclerView, TextView paramTextView) {
    this.rootView = paramLinearLayout;
    this.rvItem = paramRecyclerView;
    this.tvTitle = paramTextView;
  }
  
  public static ItemHelpListBinding bind(View paramView) {
    int i = R.id.rv_item;
    RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
    if (recyclerView != null) {
      i = R.id.tv_title;
      TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView != null)
        return new ItemHelpListBinding((LinearLayout)paramView, recyclerView, textView); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemHelpListBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemHelpListBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_help_list, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemHelpListBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */