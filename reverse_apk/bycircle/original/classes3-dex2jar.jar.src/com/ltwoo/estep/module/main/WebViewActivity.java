package com.ltwoo.estep.module.main;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Bitmap;
import android.net.Uri;
import android.view.View;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import com.hjq.language.MultiLanguages;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.databinding.ActWebviewBinding;
import com.ltwoo.estep.utils.DialogUtils;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\003\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\b\020\007\032\0020\006H\027J\b\020\b\032\0020\006H\026¨\006\t"}, d2 = {"Lcom/ltwoo/estep/module/main/WebViewActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActWebviewBinding;", "<init>", "()V", "initData", "", "initView", "initListener", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class WebViewActivity extends BaseBindingActivity<ActWebviewBinding> {
  private static final void initListener$lambda$0(WebViewActivity paramWebViewActivity, View paramView) {
    paramWebViewActivity.finish();
  }
  
  public void initData() {
    ((ActWebviewBinding)getBinding()).include.tvTitle.setText(getIntent().getStringExtra("title"));
    ((ActWebviewBinding)getBinding()).include.ivBack.setVisibility(0);
  }
  
  public void initListener() {
    ((ActWebviewBinding)getBinding()).include.ivBack.setOnClickListener(new WebViewActivity$$ExternalSyntheticLambda0(this));
  }
  
  public void initView() {
    MultiLanguages.updateAppLanguage((Context)this);
    WebSettings webSettings = ((ActWebviewBinding)getBinding()).mWebview.getSettings();
    Intrinsics.checkNotNullExpressionValue(webSettings, "getSettings(...)");
    webSettings.setJavaScriptEnabled(true);
    webSettings.setDomStorageEnabled(true);
    webSettings.setDatabaseEnabled(true);
    webSettings.setUseWideViewPort(true);
    webSettings.setLoadWithOverviewMode(true);
    webSettings.setCacheMode(2);
    webSettings.setSupportZoom(true);
    webSettings.setBuiltInZoomControls(true);
    webSettings.setDisplayZoomControls(true);
    ((ActWebviewBinding)getBinding()).mWebview.setInitialScale(100);
    WebView webView = ((ActWebviewBinding)getBinding()).mWebview;
    String str2 = getIntent().getStringExtra("url");
    String str1 = str2;
    if (str2 == null)
      str1 = ""; 
    webView.loadUrl(str1);
    ((ActWebviewBinding)getBinding()).mWebview.setWebChromeClient(new WebChromeClient());
    Dialog dialog = DialogUtils.showDialogForLoading((Activity)this);
    ((ActWebviewBinding)getBinding()).mWebview.setWebViewClient(new WebViewActivity$initView$1(this));
  }
  
  @Metadata(d1 = {"\0001\n\000\n\002\030\002\n\000\n\002\020\013\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\000\n\002\030\002\n\002\b\002*\001\000\b\n\030\0002\0020\001J\034\020\002\032\0020\0032\b\020\004\032\004\030\0010\0052\b\020\006\032\004\030\0010\007H\026J&\020\b\032\0020\t2\b\020\004\032\004\030\0010\0052\b\020\n\032\004\030\0010\0132\b\020\f\032\004\030\0010\rH\026J\034\020\016\032\0020\t2\b\020\004\032\004\030\0010\0052\b\020\n\032\004\030\0010\013H\026¨\006\017"}, d2 = {"com/ltwoo/estep/module/main/WebViewActivity$initView$1", "Landroid/webkit/WebViewClient;", "shouldOverrideUrlLoading", "", "view", "Landroid/webkit/WebView;", "request", "Landroid/webkit/WebResourceRequest;", "onPageStarted", "", "url", "", "favicon", "Landroid/graphics/Bitmap;", "onPageFinished", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class WebViewActivity$initView$1 extends WebViewClient {
    final Dialog $dialog;
    
    final WebViewActivity this$0;
    
    WebViewActivity$initView$1(WebViewActivity param1WebViewActivity) {}
    
    public void onPageFinished(WebView param1WebView, String param1String) {
      super.onPageFinished(param1WebView, param1String);
      DialogUtils.cancelDialogForLoading(this.$dialog, (Context)WebViewActivity.this);
    }
    
    public void onPageStarted(WebView param1WebView, String param1String, Bitmap param1Bitmap) {
      super.onPageStarted(param1WebView, param1String, param1Bitmap);
    }
    
    public boolean shouldOverrideUrlLoading(WebView param1WebView, WebResourceRequest param1WebResourceRequest) {
      if (param1WebView != null) {
        if (param1WebResourceRequest != null) {
          Uri uri = param1WebResourceRequest.getUrl();
        } else {
          param1WebResourceRequest = null;
        } 
        param1WebView.loadUrl(String.valueOf(param1WebResourceRequest));
      } 
      return true;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\main\WebViewActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */