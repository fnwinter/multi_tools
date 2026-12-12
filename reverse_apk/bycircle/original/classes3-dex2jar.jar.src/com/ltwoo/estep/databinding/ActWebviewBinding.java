package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebView;
import android.widget.LinearLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActWebviewBinding implements ViewBinding {
  public final TopBarBinding include;
  
  public final WebView mWebview;
  
  private final LinearLayout rootView;
  
  private ActWebviewBinding(LinearLayout paramLinearLayout, TopBarBinding paramTopBarBinding, WebView paramWebView) {
    this.rootView = paramLinearLayout;
    this.include = paramTopBarBinding;
    this.mWebview = paramWebView;
  }
  
  public static ActWebviewBinding bind(View paramView) {
    int i = R.id.include;
    View view = ViewBindings.findChildViewById(paramView, i);
    if (view != null) {
      TopBarBinding topBarBinding = TopBarBinding.bind(view);
      i = R.id.mWebview;
      WebView webView = (WebView)ViewBindings.findChildViewById(paramView, i);
      if (webView != null)
        return new ActWebviewBinding((LinearLayout)paramView, topBarBinding, webView); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActWebviewBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActWebviewBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_webview, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActWebviewBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */