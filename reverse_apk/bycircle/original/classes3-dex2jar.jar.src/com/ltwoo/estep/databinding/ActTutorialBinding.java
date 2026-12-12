package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActTutorialBinding implements ViewBinding {
  public final TopBarBinding include;
  
  private final LinearLayout rootView;
  
  public final RecyclerView rvList;
  
  private ActTutorialBinding(LinearLayout paramLinearLayout, TopBarBinding paramTopBarBinding, RecyclerView paramRecyclerView) {
    this.rootView = paramLinearLayout;
    this.include = paramTopBarBinding;
    this.rvList = paramRecyclerView;
  }
  
  public static ActTutorialBinding bind(View paramView) {
    int i = R.id.include;
    View view = ViewBindings.findChildViewById(paramView, i);
    if (view != null) {
      TopBarBinding topBarBinding = TopBarBinding.bind(view);
      i = R.id.rv_list;
      RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
      if (recyclerView != null)
        return new ActTutorialBinding((LinearLayout)paramView, topBarBinding, recyclerView); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActTutorialBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActTutorialBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_tutorial, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActTutorialBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */