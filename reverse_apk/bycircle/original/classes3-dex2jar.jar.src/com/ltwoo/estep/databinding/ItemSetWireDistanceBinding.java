package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ItemSetWireDistanceBinding implements ViewBinding {
  public final EditText etDistance;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvGear;
  
  private ItemSetWireDistanceBinding(ConstraintLayout paramConstraintLayout, EditText paramEditText, TextView paramTextView) {
    this.rootView = paramConstraintLayout;
    this.etDistance = paramEditText;
    this.tvGear = paramTextView;
  }
  
  public static ItemSetWireDistanceBinding bind(View paramView) {
    int i = R.id.et_distance;
    EditText editText = (EditText)ViewBindings.findChildViewById(paramView, i);
    if (editText != null) {
      i = R.id.tv_gear;
      TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView != null)
        return new ItemSetWireDistanceBinding((ConstraintLayout)paramView, editText, textView); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemSetWireDistanceBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemSetWireDistanceBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_set_wire_distance, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemSetWireDistanceBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */