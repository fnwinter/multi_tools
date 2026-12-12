package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ItemReplyBinding implements ViewBinding {
  public final ImageView ivReplyHead;
  
  public final ImageView ivThumb;
  
  private final ConstraintLayout rootView;
  
  public final TextView textView25;
  
  public final TextView tvNickname;
  
  public final TextView tvReplyContent;
  
  public final TextView tvTime;
  
  private ItemReplyBinding(ConstraintLayout paramConstraintLayout, ImageView paramImageView1, ImageView paramImageView2, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4) {
    this.rootView = paramConstraintLayout;
    this.ivReplyHead = paramImageView1;
    this.ivThumb = paramImageView2;
    this.textView25 = paramTextView1;
    this.tvNickname = paramTextView2;
    this.tvReplyContent = paramTextView3;
    this.tvTime = paramTextView4;
  }
  
  public static ItemReplyBinding bind(View paramView) {
    int i = R.id.iv_reply_head;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.iv_thumb;
      ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView1 != null) {
        i = R.id.textView25;
        TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView != null) {
          i = R.id.tv_nickname;
          TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView1 != null) {
            i = R.id.tv_reply_content;
            TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView2 != null) {
              i = R.id.tv_time;
              TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
              if (textView3 != null)
                return new ItemReplyBinding((ConstraintLayout)paramView, imageView, imageView1, textView, textView1, textView2, textView3); 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemReplyBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemReplyBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_reply, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemReplyBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */