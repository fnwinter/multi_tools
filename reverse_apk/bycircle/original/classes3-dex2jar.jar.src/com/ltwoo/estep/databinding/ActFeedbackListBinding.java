package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;
import com.scwang.smart.refresh.layout.SmartRefreshLayout;

public final class ActFeedbackListBinding implements ViewBinding {
  public final SmartRefreshLayout feedbackSmart;
  
  public final TopBarBinding include8;
  
  private final ConstraintLayout rootView;
  
  public final RecyclerView rvFeedback;
  
  private ActFeedbackListBinding(ConstraintLayout paramConstraintLayout, SmartRefreshLayout paramSmartRefreshLayout, TopBarBinding paramTopBarBinding, RecyclerView paramRecyclerView) {
    this.rootView = paramConstraintLayout;
    this.feedbackSmart = paramSmartRefreshLayout;
    this.include8 = paramTopBarBinding;
    this.rvFeedback = paramRecyclerView;
  }
  
  public static ActFeedbackListBinding bind(View paramView) {
    int i = R.id.feedback_smart;
    SmartRefreshLayout smartRefreshLayout = (SmartRefreshLayout)ViewBindings.findChildViewById(paramView, i);
    if (smartRefreshLayout != null) {
      i = R.id.include8;
      View view = ViewBindings.findChildViewById(paramView, i);
      if (view != null) {
        TopBarBinding topBarBinding = TopBarBinding.bind(view);
        i = R.id.rv_feedback;
        RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
        if (recyclerView != null)
          return new ActFeedbackListBinding((ConstraintLayout)paramView, smartRefreshLayout, topBarBinding, recyclerView); 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActFeedbackListBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActFeedbackListBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_feedback_list, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActFeedbackListBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */