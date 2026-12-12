package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;
import com.ltwoo.estep.utils.ContainsEmojiEditText;

public final class ActMyInfoBinding implements ViewBinding {
  public final CardView cardView2;
  
  public final ContainsEmojiEditText etNickname;
  
  public final TopBarBinding include;
  
  public final ImageView ivHead;
  
  private final LinearLayout rootView;
  
  public final RecyclerView rvProfile;
  
  public final TextView tvAccount;
  
  public final TextView tvSave;
  
  public final View view2;
  
  private ActMyInfoBinding(LinearLayout paramLinearLayout, CardView paramCardView, ContainsEmojiEditText paramContainsEmojiEditText, TopBarBinding paramTopBarBinding, ImageView paramImageView, RecyclerView paramRecyclerView, TextView paramTextView1, TextView paramTextView2, View paramView) {
    this.rootView = paramLinearLayout;
    this.cardView2 = paramCardView;
    this.etNickname = paramContainsEmojiEditText;
    this.include = paramTopBarBinding;
    this.ivHead = paramImageView;
    this.rvProfile = paramRecyclerView;
    this.tvAccount = paramTextView1;
    this.tvSave = paramTextView2;
    this.view2 = paramView;
  }
  
  public static ActMyInfoBinding bind(View paramView) {
    int i = R.id.cardView2;
    CardView cardView = (CardView)ViewBindings.findChildViewById(paramView, i);
    if (cardView != null) {
      i = R.id.et_nickname;
      ContainsEmojiEditText containsEmojiEditText = (ContainsEmojiEditText)ViewBindings.findChildViewById(paramView, i);
      if (containsEmojiEditText != null) {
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
              i = R.id.tv_account;
              TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
              if (textView != null) {
                i = R.id.tv_save;
                TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                if (textView1 != null) {
                  i = R.id.view2;
                  view = ViewBindings.findChildViewById(paramView, i);
                  if (view != null)
                    return new ActMyInfoBinding((LinearLayout)paramView, cardView, containsEmojiEditText, topBarBinding, imageView, recyclerView, textView, textView1, view); 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActMyInfoBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActMyInfoBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_my_info, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActMyInfoBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */