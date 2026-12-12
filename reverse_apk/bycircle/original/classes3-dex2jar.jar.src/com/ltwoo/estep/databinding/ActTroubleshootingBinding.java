package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActTroubleshootingBinding implements ViewBinding {
  public final EditText etContent;
  
  public final TopBarBinding include;
  
  private final LinearLayout rootView;
  
  public final RecyclerView rvList;
  
  public final TextView tvSearch;
  
  private ActTroubleshootingBinding(LinearLayout paramLinearLayout, EditText paramEditText, TopBarBinding paramTopBarBinding, RecyclerView paramRecyclerView, TextView paramTextView) {
    this.rootView = paramLinearLayout;
    this.etContent = paramEditText;
    this.include = paramTopBarBinding;
    this.rvList = paramRecyclerView;
    this.tvSearch = paramTextView;
  }
  
  public static ActTroubleshootingBinding bind(View paramView) {
    int i = R.id.et_content;
    EditText editText = (EditText)ViewBindings.findChildViewById(paramView, i);
    if (editText != null) {
      i = R.id.include;
      View view = ViewBindings.findChildViewById(paramView, i);
      if (view != null) {
        TopBarBinding topBarBinding = TopBarBinding.bind(view);
        i = R.id.rv_list;
        RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
        if (recyclerView != null) {
          i = R.id.tv_search;
          TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView != null)
            return new ActTroubleshootingBinding((LinearLayout)paramView, editText, topBarBinding, recyclerView, textView); 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActTroubleshootingBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActTroubleshootingBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_troubleshooting, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActTroubleshootingBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */