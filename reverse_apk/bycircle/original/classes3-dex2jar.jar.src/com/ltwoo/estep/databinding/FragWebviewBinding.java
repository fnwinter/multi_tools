package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class FragWebviewBinding implements ViewBinding {
  private final ConstraintLayout rootView;
  
  public final WebView wvHome;
  
  private FragWebviewBinding(ConstraintLayout paramConstraintLayout, WebView paramWebView) {
    this.rootView = paramConstraintLayout;
    this.wvHome = paramWebView;
  }
  
  public static FragWebviewBinding bind(View paramView) {
    int i = R.id.wv_home;
    WebView webView = (WebView)ViewBindings.findChildViewById(paramView, i);
    if (webView != null)
      return new FragWebviewBinding((ConstraintLayout)paramView, webView); 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static FragWebviewBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static FragWebviewBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.frag_webview, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\FragWebviewBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */