package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActFeedbackBinding implements ViewBinding {
  public final CardView cardView;
  
  public final EditText etFeedbackContent;
  
  public final EditText etPhone;
  
  public final TextView feedbackSubmit;
  
  public final TextView historicalFeedback;
  
  public final TopBarBinding include6;
  
  private final ConstraintLayout rootView;
  
  public final RecyclerView rvPic;
  
  public final TextView textView19;
  
  private ActFeedbackBinding(ConstraintLayout paramConstraintLayout, CardView paramCardView, EditText paramEditText1, EditText paramEditText2, TextView paramTextView1, TextView paramTextView2, TopBarBinding paramTopBarBinding, RecyclerView paramRecyclerView, TextView paramTextView3) {
    this.rootView = paramConstraintLayout;
    this.cardView = paramCardView;
    this.etFeedbackContent = paramEditText1;
    this.etPhone = paramEditText2;
    this.feedbackSubmit = paramTextView1;
    this.historicalFeedback = paramTextView2;
    this.include6 = paramTopBarBinding;
    this.rvPic = paramRecyclerView;
    this.textView19 = paramTextView3;
  }
  
  public static ActFeedbackBinding bind(View paramView) {
    int i = R.id.cardView;
    CardView cardView = (CardView)ViewBindings.findChildViewById(paramView, i);
    if (cardView != null) {
      i = R.id.et_feedback_content;
      EditText editText = (EditText)ViewBindings.findChildViewById(paramView, i);
      if (editText != null) {
        i = R.id.et_phone;
        EditText editText1 = (EditText)ViewBindings.findChildViewById(paramView, i);
        if (editText1 != null) {
          i = R.id.feedback_submit;
          TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView != null) {
            i = R.id.historical_feedback;
            TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView1 != null) {
              i = R.id.include6;
              View view = ViewBindings.findChildViewById(paramView, i);
              if (view != null) {
                TopBarBinding topBarBinding = TopBarBinding.bind(view);
                i = R.id.rv_pic;
                RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
                if (recyclerView != null) {
                  i = R.id.textView19;
                  TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                  if (textView2 != null)
                    return new ActFeedbackBinding((ConstraintLayout)paramView, cardView, editText, editText1, textView, textView1, topBarBinding, recyclerView, textView2); 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActFeedbackBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActFeedbackBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_feedback, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActFeedbackBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */