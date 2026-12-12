package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ItemFeedbackBinding implements ViewBinding {
  public final TextView replyContent;
  
  private final ConstraintLayout rootView;
  
  public final RecyclerView rvPic;
  
  public final TextView tvContent;
  
  public final TextView tvTime1;
  
  public final TextView tvTime2;
  
  private ItemFeedbackBinding(ConstraintLayout paramConstraintLayout, TextView paramTextView1, RecyclerView paramRecyclerView, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4) {
    this.rootView = paramConstraintLayout;
    this.replyContent = paramTextView1;
    this.rvPic = paramRecyclerView;
    this.tvContent = paramTextView2;
    this.tvTime1 = paramTextView3;
    this.tvTime2 = paramTextView4;
  }
  
  public static ItemFeedbackBinding bind(View paramView) {
    int i = R.id.reply_content;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.rv_pic;
      RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
      if (recyclerView != null) {
        i = R.id.tv_content;
        TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView1 != null) {
          i = R.id.tv_time_1;
          TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView2 != null) {
            i = R.id.tv_time_2;
            TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView3 != null)
              return new ItemFeedbackBinding((ConstraintLayout)paramView, textView, recyclerView, textView1, textView2, textView3); 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemFeedbackBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemFeedbackBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_feedback, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemFeedbackBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */