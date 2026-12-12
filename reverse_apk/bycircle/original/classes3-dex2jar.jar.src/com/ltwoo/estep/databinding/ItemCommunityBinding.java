package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ItemCommunityBinding implements ViewBinding {
  public final ImageView commAddComment;
  
  public final TextView commAddFollow;
  
  public final ImageView commHead;
  
  public final TextView commItemContent;
  
  public final TextView commItemTime;
  
  public final TextView commNickname;
  
  public final TextView commTvDevice;
  
  public final TextView commTvLocation;
  
  public final ImageView commZan;
  
  public final ImageView imageView3;
  
  public final RecyclerView itemRvPostList;
  
  private final ConstraintLayout rootView;
  
  private ItemCommunityBinding(ConstraintLayout paramConstraintLayout, ImageView paramImageView1, TextView paramTextView1, ImageView paramImageView2, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4, TextView paramTextView5, TextView paramTextView6, ImageView paramImageView3, ImageView paramImageView4, RecyclerView paramRecyclerView) {
    this.rootView = paramConstraintLayout;
    this.commAddComment = paramImageView1;
    this.commAddFollow = paramTextView1;
    this.commHead = paramImageView2;
    this.commItemContent = paramTextView2;
    this.commItemTime = paramTextView3;
    this.commNickname = paramTextView4;
    this.commTvDevice = paramTextView5;
    this.commTvLocation = paramTextView6;
    this.commZan = paramImageView3;
    this.imageView3 = paramImageView4;
    this.itemRvPostList = paramRecyclerView;
  }
  
  public static ItemCommunityBinding bind(View paramView) {
    int i = R.id.comm_add_comment;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.comm_add_follow;
      TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView != null) {
        i = R.id.comm_head;
        ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
        if (imageView1 != null) {
          i = R.id.comm_item_content;
          TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView1 != null) {
            i = R.id.comm_item_time;
            TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView2 != null) {
              i = R.id.comm_nickname;
              TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
              if (textView3 != null) {
                i = R.id.comm_tv_device;
                TextView textView4 = (TextView)ViewBindings.findChildViewById(paramView, i);
                if (textView4 != null) {
                  i = R.id.comm_tv_location;
                  TextView textView5 = (TextView)ViewBindings.findChildViewById(paramView, i);
                  if (textView5 != null) {
                    i = R.id.comm_zan;
                    ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                    if (imageView2 != null) {
                      i = R.id.imageView3;
                      ImageView imageView3 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                      if (imageView3 != null) {
                        i = R.id.item_rv_post_list;
                        RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
                        if (recyclerView != null)
                          return new ItemCommunityBinding((ConstraintLayout)paramView, imageView, textView, imageView1, textView1, textView2, textView3, textView4, textView5, imageView2, imageView3, recyclerView); 
                      } 
                    } 
                  } 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemCommunityBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemCommunityBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_community, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemCommunityBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */