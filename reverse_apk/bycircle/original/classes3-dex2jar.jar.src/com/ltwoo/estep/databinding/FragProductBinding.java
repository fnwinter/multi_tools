package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.core.widget.NestedScrollView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;
import com.youth.banner.Banner;

public final class FragProductBinding implements ViewBinding {
  public final Banner banner;
  
  private final NestedScrollView rootView;
  
  public final RecyclerView rvProductCate;
  
  public final RecyclerView rvProductList;
  
  private FragProductBinding(NestedScrollView paramNestedScrollView, Banner paramBanner, RecyclerView paramRecyclerView1, RecyclerView paramRecyclerView2) {
    this.rootView = paramNestedScrollView;
    this.banner = paramBanner;
    this.rvProductCate = paramRecyclerView1;
    this.rvProductList = paramRecyclerView2;
  }
  
  public static FragProductBinding bind(View paramView) {
    int i = R.id.banner;
    Banner banner = (Banner)ViewBindings.findChildViewById(paramView, i);
    if (banner != null) {
      i = R.id.rv_product_cate;
      RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
      if (recyclerView != null) {
        i = R.id.rv_product_list;
        RecyclerView recyclerView1 = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
        if (recyclerView1 != null)
          return new FragProductBinding((NestedScrollView)paramView, banner, recyclerView, recyclerView1); 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static FragProductBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static FragProductBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.frag_product, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public NestedScrollView getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\FragProductBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */