package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class EmptyControlVideoBinding implements ViewBinding {
  private final RelativeLayout rootView;
  
  public final FrameLayout surfaceContainer;
  
  private EmptyControlVideoBinding(RelativeLayout paramRelativeLayout, FrameLayout paramFrameLayout) {
    this.rootView = paramRelativeLayout;
    this.surfaceContainer = paramFrameLayout;
  }
  
  public static EmptyControlVideoBinding bind(View paramView) {
    int i = R.id.surface_container;
    FrameLayout frameLayout = (FrameLayout)ViewBindings.findChildViewById(paramView, i);
    if (frameLayout != null)
      return new EmptyControlVideoBinding((RelativeLayout)paramView, frameLayout); 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static EmptyControlVideoBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static EmptyControlVideoBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.empty_control_video, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public RelativeLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\EmptyControlVideoBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */