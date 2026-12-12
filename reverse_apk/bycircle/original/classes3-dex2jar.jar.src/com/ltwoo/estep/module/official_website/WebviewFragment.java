package com.ltwoo.estep.module.official_website;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Bitmap;
import android.net.Uri;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import androidx.viewbinding.ViewBinding;
import com.blankj.utilcode.util.PhoneUtils;
import com.hjq.language.MultiLanguages;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.databinding.FragWebviewBinding;
import com.ltwoo.estep.utils.DialogUtils;
import com.tencent.mmkv.MMKV;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

@Metadata(d1 = {"\000&\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\002\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\027J\b\020\007\032\0020\006H\026J\032\020\b\032\0020\0022\006\020\t\032\0020\n2\b\020\013\032\004\030\0010\fH\024J\b\020\r\032\0020\006H\026¨\006\016"}, d2 = {"Lcom/ltwoo/estep/module/official_website/WebviewFragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/FragWebviewBinding;", "<init>", "()V", "initView", "", "lazyLoad", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "initListener", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class WebviewFragment extends BaseBindingFragment<FragWebviewBinding> {
  public void initListener() {}
  
  public void initView() {
    ViewBinding viewBinding2 = getBinding();
    Intrinsics.checkNotNull(viewBinding2);
    WebSettings webSettings = ((FragWebviewBinding)viewBinding2).wvHome.getSettings();
    Intrinsics.checkNotNullExpressionValue(webSettings, "getSettings(...)");
    webSettings.setJavaScriptEnabled(true);
    webSettings.setDomStorageEnabled(true);
    webSettings.setDatabaseEnabled(true);
    webSettings.setUseWideViewPort(true);
    webSettings.setLoadWithOverviewMode(true);
    webSettings.setCacheMode(-1);
    String str = MMKV.mmkvWithID("language").getString("SP_LANGUAGE", MultiLanguages.getSystemLanguage().getLanguage());
    if (str != null && str.hashCode() == 3886 && str.equals("zh")) {
      ViewBinding viewBinding = getBinding();
      Intrinsics.checkNotNull(viewBinding);
      ((FragWebviewBinding)viewBinding).wvHome.loadUrl("https://www.ltwoo.com/");
    } else {
      ViewBinding viewBinding = getBinding();
      Intrinsics.checkNotNull(viewBinding);
      ((FragWebviewBinding)viewBinding).wvHome.loadUrl("https://www.ltwoo.com/");
    } 
    ViewBinding viewBinding1 = getBinding();
    Intrinsics.checkNotNull(viewBinding1);
    ((FragWebviewBinding)viewBinding1).wvHome.setWebChromeClient(new WebChromeClient());
    Dialog dialog = DialogUtils.showDialogForLoading((Activity)requireActivity());
    viewBinding1 = getBinding();
    Intrinsics.checkNotNull(viewBinding1);
    ((FragWebviewBinding)viewBinding1).wvHome.setWebViewClient(new WebviewFragment$initView$1(this));
  }
  
  public void lazyLoad() {}
  
  protected FragWebviewBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    FragWebviewBinding fragWebviewBinding = FragWebviewBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(fragWebviewBinding, "inflate(...)");
    return fragWebviewBinding;
  }
  
  @Metadata(d1 = {"\0001\n\000\n\002\030\002\n\000\n\002\020\013\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\000\n\002\030\002\n\002\b\002*\001\000\b\n\030\0002\0020\001J\034\020\002\032\0020\0032\b\020\004\032\004\030\0010\0052\b\020\006\032\004\030\0010\007H\026J&\020\b\032\0020\t2\b\020\004\032\004\030\0010\0052\b\020\n\032\004\030\0010\0132\b\020\f\032\004\030\0010\rH\026J\034\020\016\032\0020\t2\b\020\004\032\004\030\0010\0052\b\020\n\032\004\030\0010\013H\026¨\006\017"}, d2 = {"com/ltwoo/estep/module/official_website/WebviewFragment$initView$1", "Landroid/webkit/WebViewClient;", "shouldOverrideUrlLoading", "", "view", "Landroid/webkit/WebView;", "request", "Landroid/webkit/WebResourceRequest;", "onPageStarted", "", "url", "", "favicon", "Landroid/graphics/Bitmap;", "onPageFinished", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class WebviewFragment$initView$1 extends WebViewClient {
    final Dialog $dialog;
    
    final WebviewFragment this$0;
    
    WebviewFragment$initView$1(WebviewFragment param1WebviewFragment) {}
    
    public void onPageFinished(WebView param1WebView, String param1String) {
      super.onPageFinished(param1WebView, param1String);
      DialogUtils.cancelDialogForLoading(this.$dialog, (Context)WebviewFragment.this.requireActivity());
    }
    
    public void onPageStarted(WebView param1WebView, String param1String, Bitmap param1Bitmap) {
      super.onPageStarted(param1WebView, param1String, param1Bitmap);
    }
    
    public boolean shouldOverrideUrlLoading(WebView param1WebView, WebResourceRequest param1WebResourceRequest) {
      Uri uri1;
      Uri uri2 = null;
      if (param1WebResourceRequest != null) {
        uri1 = param1WebResourceRequest.getUrl();
      } else {
        uri1 = null;
      } 
      if (StringsKt.contains$default(String.valueOf(uri1), "tel:15875628512", false, 2, null)) {
        PhoneUtils.dial("15875628512");
      } else if (param1WebView != null) {
        uri1 = uri2;
        if (param1WebResourceRequest != null)
          uri1 = param1WebResourceRequest.getUrl(); 
        param1WebView.loadUrl(String.valueOf(uri1));
      } 
      return true;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\official_website\WebviewFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */