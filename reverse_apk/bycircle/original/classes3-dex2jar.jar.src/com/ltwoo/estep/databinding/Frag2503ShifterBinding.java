package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class Frag2503ShifterBinding implements ViewBinding {
  private final LinearLayout rootView;
  
  public final RecyclerView rvShifter;
  
  private Frag2503ShifterBinding(LinearLayout paramLinearLayout, RecyclerView paramRecyclerView) {
    this.rootView = paramLinearLayout;
    this.rvShifter = paramRecyclerView;
  }
  
  public static Frag2503ShifterBinding bind(View paramView) {
    int i = R.id.rv_shifter;
    RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
    if (recyclerView != null)
      return new Frag2503ShifterBinding((LinearLayout)paramView, recyclerView); 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static Frag2503ShifterBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static Frag2503ShifterBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.frag_2503_shifter, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\Frag2503ShifterBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */