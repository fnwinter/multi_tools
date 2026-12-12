package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ItemFaqBinding implements ViewBinding {
  private final LinearLayout rootView;
  
  public final TextView tvAnswer;
  
  public final TextView tvQuestion;
  
  private ItemFaqBinding(LinearLayout paramLinearLayout, TextView paramTextView1, TextView paramTextView2) {
    this.rootView = paramLinearLayout;
    this.tvAnswer = paramTextView1;
    this.tvQuestion = paramTextView2;
  }
  
  public static ItemFaqBinding bind(View paramView) {
    int i = R.id.tv_answer;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.tv_question;
      TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView1 != null)
        return new ItemFaqBinding((LinearLayout)paramView, textView, textView1); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemFaqBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemFaqBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_faq, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemFaqBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */