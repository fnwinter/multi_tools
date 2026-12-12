package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActAddPostBinding implements ViewBinding {
  public final TextView addPost;
  
  public final EditText etPostContent;
  
  public final TopBarBinding include6;
  
  public final LinearLayout linearLayout13;
  
  public final LinearLayout llDeviceType;
  
  public final LinearLayout llLocation;
  
  private final ConstraintLayout rootView;
  
  public final RecyclerView rvPic;
  
  public final TextView tvDeviceType;
  
  public final TextView tvLocation;
  
  private ActAddPostBinding(ConstraintLayout paramConstraintLayout, TextView paramTextView1, EditText paramEditText, TopBarBinding paramTopBarBinding, LinearLayout paramLinearLayout1, LinearLayout paramLinearLayout2, LinearLayout paramLinearLayout3, RecyclerView paramRecyclerView, TextView paramTextView2, TextView paramTextView3) {
    this.rootView = paramConstraintLayout;
    this.addPost = paramTextView1;
    this.etPostContent = paramEditText;
    this.include6 = paramTopBarBinding;
    this.linearLayout13 = paramLinearLayout1;
    this.llDeviceType = paramLinearLayout2;
    this.llLocation = paramLinearLayout3;
    this.rvPic = paramRecyclerView;
    this.tvDeviceType = paramTextView2;
    this.tvLocation = paramTextView3;
  }
  
  public static ActAddPostBinding bind(View paramView) {
    int i = R.id.add_post;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.et_post_content;
      EditText editText = (EditText)ViewBindings.findChildViewById(paramView, i);
      if (editText != null) {
        i = R.id.include6;
        View view = ViewBindings.findChildViewById(paramView, i);
        if (view != null) {
          TopBarBinding topBarBinding = TopBarBinding.bind(view);
          i = R.id.linearLayout13;
          LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
          if (linearLayout != null) {
            i = R.id.ll_device_type;
            LinearLayout linearLayout1 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
            if (linearLayout1 != null) {
              i = R.id.ll_location;
              LinearLayout linearLayout2 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
              if (linearLayout2 != null) {
                i = R.id.rv_pic;
                RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
                if (recyclerView != null) {
                  i = R.id.tv_device_type;
                  TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                  if (textView1 != null) {
                    i = R.id.tv_location;
                    TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                    if (textView2 != null)
                      return new ActAddPostBinding((ConstraintLayout)paramView, textView, editText, topBarBinding, linearLayout, linearLayout1, linearLayout2, recyclerView, textView1, textView2); 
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
  
  public static ActAddPostBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActAddPostBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_add_post, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActAddPostBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */