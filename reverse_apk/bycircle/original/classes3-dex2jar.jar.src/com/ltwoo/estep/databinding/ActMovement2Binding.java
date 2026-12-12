package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActMovement2Binding implements ViewBinding {
  public final Button ivGo;
  
  private final ConstraintLayout rootView;
  
  private ActMovement2Binding(ConstraintLayout paramConstraintLayout, Button paramButton) {
    this.rootView = paramConstraintLayout;
    this.ivGo = paramButton;
  }
  
  public static ActMovement2Binding bind(View paramView) {
    int i = R.id.iv_go;
    Button button = (Button)ViewBindings.findChildViewById(paramView, i);
    if (button != null)
      return new ActMovement2Binding((ConstraintLayout)paramView, button); 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActMovement2Binding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActMovement2Binding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_movement2, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActMovement2Binding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */