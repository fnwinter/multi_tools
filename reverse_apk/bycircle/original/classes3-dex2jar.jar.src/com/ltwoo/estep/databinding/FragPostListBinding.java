package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;
import com.scwang.smart.refresh.layout.SmartRefreshLayout;

public final class FragPostListBinding implements ViewBinding {
  public final SmartRefreshLayout postSrl;
  
  private final LinearLayout rootView;
  
  public final RecyclerView rvCommunity;
  
  private FragPostListBinding(LinearLayout paramLinearLayout, SmartRefreshLayout paramSmartRefreshLayout, RecyclerView paramRecyclerView) {
    this.rootView = paramLinearLayout;
    this.postSrl = paramSmartRefreshLayout;
    this.rvCommunity = paramRecyclerView;
  }
  
  public static FragPostListBinding bind(View paramView) {
    int i = R.id.post_srl;
    SmartRefreshLayout smartRefreshLayout = (SmartRefreshLayout)ViewBindings.findChildViewById(paramView, i);
    if (smartRefreshLayout != null) {
      i = R.id.rv_community;
      RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
      if (recyclerView != null)
        return new FragPostListBinding((LinearLayout)paramView, smartRefreshLayout, recyclerView); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static FragPostListBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static FragPostListBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.frag_post_list, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\FragPostListBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */