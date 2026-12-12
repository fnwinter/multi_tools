package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class FragProductListBinding implements ViewBinding {
  private final LinearLayout rootView;
  
  public final RecyclerView rvProduct;
  
  private FragProductListBinding(LinearLayout paramLinearLayout, RecyclerView paramRecyclerView) {
    this.rootView = paramLinearLayout;
    this.rvProduct = paramRecyclerView;
  }
  
  public static FragProductListBinding bind(View paramView) {
    int i = R.id.rv_product;
    RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
    if (recyclerView != null)
      return new FragProductListBinding((LinearLayout)paramView, recyclerView); 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static FragProductListBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static FragProductListBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.frag_product_list, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\FragProductListBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */