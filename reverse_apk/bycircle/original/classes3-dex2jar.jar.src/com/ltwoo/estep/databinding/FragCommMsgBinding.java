package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class FragCommMsgBinding implements ViewBinding {
  public final ConstraintLayout clNotify;
  
  public final ConstraintLayout clReply;
  
  public final ConstraintLayout clZan;
  
  public final ImageView imageView10;
  
  public final ImageView imageView11;
  
  public final ImageView imageView4;
  
  public final ImageView imageView5;
  
  public final ImageView imageView6;
  
  public final ImageView imageView9;
  
  public final TextView msgCommentContent;
  
  public final TextView msgCommentTime;
  
  public final TextView msgNotifyContent;
  
  public final TextView msgNotifyTime;
  
  public final TextView msgZanContent;
  
  public final TextView msgZanTime;
  
  private final LinearLayout rootView;
  
  public final TextView textView12;
  
  public final TextView textView13;
  
  public final TextView textView14;
  
  private FragCommMsgBinding(LinearLayout paramLinearLayout, ConstraintLayout paramConstraintLayout1, ConstraintLayout paramConstraintLayout2, ConstraintLayout paramConstraintLayout3, ImageView paramImageView1, ImageView paramImageView2, ImageView paramImageView3, ImageView paramImageView4, ImageView paramImageView5, ImageView paramImageView6, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4, TextView paramTextView5, TextView paramTextView6, TextView paramTextView7, TextView paramTextView8, TextView paramTextView9) {
    this.rootView = paramLinearLayout;
    this.clNotify = paramConstraintLayout1;
    this.clReply = paramConstraintLayout2;
    this.clZan = paramConstraintLayout3;
    this.imageView10 = paramImageView1;
    this.imageView11 = paramImageView2;
    this.imageView4 = paramImageView3;
    this.imageView5 = paramImageView4;
    this.imageView6 = paramImageView5;
    this.imageView9 = paramImageView6;
    this.msgCommentContent = paramTextView1;
    this.msgCommentTime = paramTextView2;
    this.msgNotifyContent = paramTextView3;
    this.msgNotifyTime = paramTextView4;
    this.msgZanContent = paramTextView5;
    this.msgZanTime = paramTextView6;
    this.textView12 = paramTextView7;
    this.textView13 = paramTextView8;
    this.textView14 = paramTextView9;
  }
  
  public static FragCommMsgBinding bind(View paramView) {
    int i = R.id.cl_notify;
    ConstraintLayout constraintLayout = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
    if (constraintLayout != null) {
      i = R.id.cl_reply;
      ConstraintLayout constraintLayout1 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
      if (constraintLayout1 != null) {
        i = R.id.cl_zan;
        ConstraintLayout constraintLayout2 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
        if (constraintLayout2 != null) {
          i = R.id.imageView10;
          ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
          if (imageView != null) {
            i = R.id.imageView11;
            ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
            if (imageView1 != null) {
              i = R.id.imageView4;
              ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
              if (imageView2 != null) {
                i = R.id.imageView5;
                ImageView imageView3 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                if (imageView3 != null) {
                  i = R.id.imageView6;
                  ImageView imageView4 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                  if (imageView4 != null) {
                    i = R.id.imageView9;
                    ImageView imageView5 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                    if (imageView5 != null) {
                      i = R.id.msg_comment_content;
                      TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
                      if (textView != null) {
                        i = R.id.msg_comment_time;
                        TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                        if (textView1 != null) {
                          i = R.id.msg_notify_content;
                          TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                          if (textView2 != null) {
                            i = R.id.msg_notify_time;
                            TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                            if (textView3 != null) {
                              i = R.id.msg_zan_content;
                              TextView textView4 = (TextView)ViewBindings.findChildViewById(paramView, i);
                              if (textView4 != null) {
                                i = R.id.msg_zan_time;
                                TextView textView5 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                if (textView5 != null) {
                                  i = R.id.textView12;
                                  TextView textView6 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                  if (textView6 != null) {
                                    i = R.id.textView13;
                                    TextView textView7 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                    if (textView7 != null) {
                                      i = R.id.textView14;
                                      TextView textView8 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                      if (textView8 != null)
                                        return new FragCommMsgBinding((LinearLayout)paramView, constraintLayout, constraintLayout1, constraintLayout2, imageView, imageView1, imageView2, imageView3, imageView4, imageView5, textView, textView1, textView2, textView3, textView4, textView5, textView6, textView7, textView8); 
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
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static FragCommMsgBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static FragCommMsgBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.frag_comm_msg, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\FragCommMsgBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */