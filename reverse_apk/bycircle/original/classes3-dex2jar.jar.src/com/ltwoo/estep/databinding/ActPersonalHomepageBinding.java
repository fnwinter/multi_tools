package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.core.widget.NestedScrollView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActPersonalHomepageBinding implements ViewBinding {
  public final CardView cardView2;
  
  public final ImageView ivBack;
  
  public final ImageView ivHead;
  
  private final NestedScrollView rootView;
  
  public final RecyclerView rvUserPosts;
  
  public final TextView textView20;
  
  public final TextView textView23;
  
  public final TextView tvFollowNum;
  
  public final TextView tvNickname;
  
  public final TextView tvTrendsNum;
  
  public final ImageView userHomeBg;
  
  private ActPersonalHomepageBinding(NestedScrollView paramNestedScrollView, CardView paramCardView, ImageView paramImageView1, ImageView paramImageView2, RecyclerView paramRecyclerView, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4, TextView paramTextView5, ImageView paramImageView3) {
    this.rootView = paramNestedScrollView;
    this.cardView2 = paramCardView;
    this.ivBack = paramImageView1;
    this.ivHead = paramImageView2;
    this.rvUserPosts = paramRecyclerView;
    this.textView20 = paramTextView1;
    this.textView23 = paramTextView2;
    this.tvFollowNum = paramTextView3;
    this.tvNickname = paramTextView4;
    this.tvTrendsNum = paramTextView5;
    this.userHomeBg = paramImageView3;
  }
  
  public static ActPersonalHomepageBinding bind(View paramView) {
    int i = R.id.cardView2;
    CardView cardView = (CardView)ViewBindings.findChildViewById(paramView, i);
    if (cardView != null) {
      i = R.id.iv_back;
      ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView != null) {
        i = R.id.iv_head;
        ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
        if (imageView1 != null) {
          i = R.id.rv_user_posts;
          RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
          if (recyclerView != null) {
            i = R.id.textView20;
            TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView != null) {
              i = R.id.textView23;
              TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
              if (textView1 != null) {
                i = R.id.tv_follow_num;
                TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                if (textView2 != null) {
                  i = R.id.tv_nickname;
                  TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                  if (textView3 != null) {
                    i = R.id.tv_trends_num;
                    TextView textView4 = (TextView)ViewBindings.findChildViewById(paramView, i);
                    if (textView4 != null) {
                      i = R.id.user_home_bg;
                      ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                      if (imageView2 != null)
                        return new ActPersonalHomepageBinding((NestedScrollView)paramView, cardView, imageView, imageView1, recyclerView, textView, textView1, textView2, textView3, textView4, imageView2); 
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
  
  public static ActPersonalHomepageBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActPersonalHomepageBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_personal_homepage, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public NestedScrollView getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActPersonalHomepageBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */