package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.camera.view.PreviewView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.king.view.viewfinderview.ViewfinderView;
import com.ltwoo.estep.R;

public final class ActQrcodeScanBinding implements ViewBinding {
  public final EditText etInputNum;
  
  public final TopBarBinding include;
  
  public final PreviewView previewView;
  
  private final FrameLayout rootView;
  
  public final TextView tvOk;
  
  public final ViewfinderView viewfinderView;
  
  private ActQrcodeScanBinding(FrameLayout paramFrameLayout, EditText paramEditText, TopBarBinding paramTopBarBinding, PreviewView paramPreviewView, TextView paramTextView, ViewfinderView paramViewfinderView) {
    this.rootView = paramFrameLayout;
    this.etInputNum = paramEditText;
    this.include = paramTopBarBinding;
    this.previewView = paramPreviewView;
    this.tvOk = paramTextView;
    this.viewfinderView = paramViewfinderView;
  }
  
  public static ActQrcodeScanBinding bind(View paramView) {
    int i = R.id.et_input_num;
    EditText editText = (EditText)ViewBindings.findChildViewById(paramView, i);
    if (editText != null) {
      i = R.id.include;
      View view = ViewBindings.findChildViewById(paramView, i);
      if (view != null) {
        TopBarBinding topBarBinding = TopBarBinding.bind(view);
        i = R.id.previewView;
        PreviewView previewView = (PreviewView)ViewBindings.findChildViewById(paramView, i);
        if (previewView != null) {
          i = R.id.tv_ok;
          TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView != null) {
            i = R.id.viewfinderView;
            ViewfinderView viewfinderView = (ViewfinderView)ViewBindings.findChildViewById(paramView, i);
            if (viewfinderView != null)
              return new ActQrcodeScanBinding((FrameLayout)paramView, editText, topBarBinding, previewView, textView, viewfinderView); 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActQrcodeScanBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActQrcodeScanBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_qrcode_scan, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public FrameLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActQrcodeScanBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */