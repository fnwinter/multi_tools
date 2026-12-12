package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.constraintlayout.widget.Guideline;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class PopSetWireDistanceBinding implements ViewBinding {
  public final Guideline guideline5;
  
  private final ConstraintLayout rootView;
  
  public final RecyclerView rvDistance;
  
  public final TextView textView4;
  
  public final TextView tvSetCancel;
  
  public final TextView tvSetSave;
  
  private PopSetWireDistanceBinding(ConstraintLayout paramConstraintLayout, Guideline paramGuideline, RecyclerView paramRecyclerView, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3) {
    this.rootView = paramConstraintLayout;
    this.guideline5 = paramGuideline;
    this.rvDistance = paramRecyclerView;
    this.textView4 = paramTextView1;
    this.tvSetCancel = paramTextView2;
    this.tvSetSave = paramTextView3;
  }
  
  public static PopSetWireDistanceBinding bind(View paramView) {
    int i = R.id.guideline5;
    Guideline guideline = (Guideline)ViewBindings.findChildViewById(paramView, i);
    if (guideline != null) {
      i = R.id.rv_distance;
      RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
      if (recyclerView != null) {
        i = R.id.textView4;
        TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView != null) {
          i = R.id.tv_set_cancel;
          TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView1 != null) {
            i = R.id.tv_set_save;
            TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView2 != null)
              return new PopSetWireDistanceBinding((ConstraintLayout)paramView, guideline, recyclerView, textView, textView1, textView2); 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static PopSetWireDistanceBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static PopSetWireDistanceBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.pop_set_wire_distance, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\PopSetWireDistanceBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */