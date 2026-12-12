package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class FragMineBinding implements ViewBinding {
  public final CardView cardView2;
  
  public final ConstraintLayout clGoLogin;
  
  public final TopBarBinding include;
  
  public final ImageView ivHead;
  
  private final LinearLayout rootView;
  
  public final RecyclerView rvProfile;
  
  public final TextView tvUserAccount;
  
  public final TextView tvUsername;
  
  private FragMineBinding(LinearLayout paramLinearLayout, CardView paramCardView, ConstraintLayout paramConstraintLayout, TopBarBinding paramTopBarBinding, ImageView paramImageView, RecyclerView paramRecyclerView, TextView paramTextView1, TextView paramTextView2) {
    this.rootView = paramLinearLayout;
    this.cardView2 = paramCardView;
    this.clGoLogin = paramConstraintLayout;
    this.include = paramTopBarBinding;
    this.ivHead = paramImageView;
    this.rvProfile = paramRecyclerView;
    this.tvUserAccount = paramTextView1;
    this.tvUsername = paramTextView2;
  }
  
  public static FragMineBinding bind(View paramView) {
    int i = R.id.cardView2;
    CardView cardView = (CardView)ViewBindings.findChildViewById(paramView, i);
    if (cardView != null) {
      i = R.id.cl_go_login;
      ConstraintLayout constraintLayout = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
      if (constraintLayout != null) {
        i = R.id.include;
        View view = ViewBindings.findChildViewById(paramView, i);
        if (view != null) {
          TopBarBinding topBarBinding = TopBarBinding.bind(view);
          i = R.id.iv_head;
          ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
          if (imageView != null) {
            i = R.id.rv_profile;
            RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
            if (recyclerView != null) {
              i = R.id.tv_user_account;
              TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
              if (textView != null) {
                i = R.id.tv_username;
                TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                if (textView1 != null)
                  return new FragMineBinding((LinearLayout)paramView, cardView, constraintLayout, topBarBinding, imageView, recyclerView, textView, textView1); 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static FragMineBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static FragMineBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.frag_mine, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\FragMineBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */