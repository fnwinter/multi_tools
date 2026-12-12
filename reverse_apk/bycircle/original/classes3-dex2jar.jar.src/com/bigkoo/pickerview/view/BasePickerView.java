package com.bigkoo.pickerview.view;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.widget.FrameLayout;
import com.bigkoo.pickerview.R;
import com.bigkoo.pickerview.configure.PickerOptions;
import com.bigkoo.pickerview.listener.OnDismissListener;
import com.bigkoo.pickerview.utils.PickerViewAnimateUtil;

public class BasePickerView {
  protected int animGravity = 80;
  
  protected View clickView;
  
  protected ViewGroup contentContainer;
  
  private Context context;
  
  private ViewGroup dialogView;
  
  private boolean dismissing;
  
  private Animation inAnim;
  
  private boolean isAnim = true;
  
  private boolean isShowing;
  
  private Dialog mDialog;
  
  protected PickerOptions mPickerOptions;
  
  private final View.OnTouchListener onCancelableTouchListener = new View.OnTouchListener() {
      final BasePickerView this$0;
      
      public boolean onTouch(View param1View, MotionEvent param1MotionEvent) {
        if (param1MotionEvent.getAction() == 0)
          BasePickerView.this.dismiss(); 
        return false;
      }
    };
  
  private OnDismissListener onDismissListener;
  
  private View.OnKeyListener onKeyBackListener = new View.OnKeyListener() {
      final BasePickerView this$0;
      
      public boolean onKey(View param1View, int param1Int, KeyEvent param1KeyEvent) {
        if (param1Int == 4 && param1KeyEvent.getAction() == 0 && BasePickerView.this.isShowing()) {
          BasePickerView.this.dismiss();
          return true;
        } 
        return false;
      }
    };
  
  private Animation outAnim;
  
  private ViewGroup rootView;
  
  public BasePickerView(Context paramContext) {
    this.context = paramContext;
  }
  
  private void dismissDialog() {
    Dialog dialog = this.mDialog;
    if (dialog != null)
      dialog.dismiss(); 
  }
  
  private Animation getInAnimation() {
    int i = PickerViewAnimateUtil.getAnimationResource(this.animGravity, true);
    return AnimationUtils.loadAnimation(this.context, i);
  }
  
  private Animation getOutAnimation() {
    int i = PickerViewAnimateUtil.getAnimationResource(this.animGravity, false);
    return AnimationUtils.loadAnimation(this.context, i);
  }
  
  private void onAttached(View paramView) {
    this.mPickerOptions.decorView.addView(paramView);
    if (this.isAnim)
      this.contentContainer.startAnimation(this.inAnim); 
  }
  
  private void showDialog() {
    Dialog dialog = this.mDialog;
    if (dialog != null)
      dialog.show(); 
  }
  
  public void createDialog() {
    if (this.dialogView != null) {
      Dialog dialog = new Dialog(this.context, R.style.custom_dialog2);
      this.mDialog = dialog;
      dialog.setCancelable(this.mPickerOptions.cancelable);
      this.mDialog.setContentView((View)this.dialogView);
      Window window = this.mDialog.getWindow();
      if (window != null) {
        window.setWindowAnimations(R.style.picker_view_scale_anim);
        window.setGravity(17);
      } 
      this.mDialog.setOnDismissListener(new DialogInterface.OnDismissListener() {
            final BasePickerView this$0;
            
            public void onDismiss(DialogInterface param1DialogInterface) {
              if (BasePickerView.this.onDismissListener != null)
                BasePickerView.this.onDismissListener.onDismiss(BasePickerView.this); 
            }
          });
    } 
  }
  
  public void dismiss() {
    if (isDialog()) {
      dismissDialog();
    } else {
      if (this.dismissing)
        return; 
      if (this.isAnim) {
        this.outAnim.setAnimationListener(new Animation.AnimationListener() {
              final BasePickerView this$0;
              
              public void onAnimationEnd(Animation param1Animation) {
                BasePickerView.this.dismissImmediately();
              }
              
              public void onAnimationRepeat(Animation param1Animation) {}
              
              public void onAnimationStart(Animation param1Animation) {}
            });
        this.contentContainer.startAnimation(this.outAnim);
      } else {
        dismissImmediately();
      } 
      this.dismissing = true;
    } 
  }
  
  public void dismissImmediately() {
    this.mPickerOptions.decorView.post(new Runnable() {
          final BasePickerView this$0;
          
          public void run() {
            BasePickerView.this.mPickerOptions.decorView.removeView((View)BasePickerView.this.rootView);
            BasePickerView.access$102(BasePickerView.this, false);
            BasePickerView.access$202(BasePickerView.this, false);
            if (BasePickerView.this.onDismissListener != null)
              BasePickerView.this.onDismissListener.onDismiss(BasePickerView.this); 
          }
        });
  }
  
  public View findViewById(int paramInt) {
    return this.contentContainer.findViewById(paramInt);
  }
  
  public Dialog getDialog() {
    return this.mDialog;
  }
  
  public ViewGroup getDialogContainerLayout() {
    return this.contentContainer;
  }
  
  protected void initAnim() {
    this.inAnim = getInAnimation();
    this.outAnim = getOutAnimation();
  }
  
  protected void initEvents() {}
  
  protected void initViews() {
    ViewGroup viewGroup;
    FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -2, 80);
    LayoutInflater layoutInflater = LayoutInflater.from(this.context);
    if (isDialog()) {
      viewGroup = (ViewGroup)layoutInflater.inflate(R.layout.layout_basepickerview, null, false);
      this.dialogView = viewGroup;
      viewGroup.setBackgroundColor(0);
      this.contentContainer = (ViewGroup)this.dialogView.findViewById(R.id.content_container);
      layoutParams.leftMargin = 30;
      layoutParams.rightMargin = 30;
      this.contentContainer.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
      createDialog();
      this.dialogView.setOnClickListener(new View.OnClickListener() {
            final BasePickerView this$0;
            
            public void onClick(View param1View) {
              BasePickerView.this.dismiss();
            }
          });
    } else {
      if (this.mPickerOptions.decorView == null)
        this.mPickerOptions.decorView = (ViewGroup)((Activity)this.context).getWindow().getDecorView(); 
      viewGroup = (ViewGroup)viewGroup.inflate(R.layout.layout_basepickerview, this.mPickerOptions.decorView, false);
      this.rootView = viewGroup;
      viewGroup.setLayoutParams((ViewGroup.LayoutParams)new FrameLayout.LayoutParams(-1, -1));
      if (this.mPickerOptions.outSideColor != -1)
        this.rootView.setBackgroundColor(this.mPickerOptions.outSideColor); 
      viewGroup = (ViewGroup)this.rootView.findViewById(R.id.content_container);
      this.contentContainer = viewGroup;
      viewGroup.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
    } 
    setKeyBackCancelable(true);
  }
  
  public boolean isDialog() {
    return false;
  }
  
  public boolean isShowing() {
    boolean bool1 = isDialog();
    boolean bool = false;
    if (bool1)
      return false; 
    if (this.rootView.getParent() != null || this.isShowing)
      bool = true; 
    return bool;
  }
  
  public void setDialogOutSideCancelable() {
    Dialog dialog = this.mDialog;
    if (dialog != null)
      dialog.setCancelable(this.mPickerOptions.cancelable); 
  }
  
  public void setKeyBackCancelable(boolean paramBoolean) {
    ViewGroup viewGroup;
    if (isDialog()) {
      viewGroup = this.dialogView;
    } else {
      viewGroup = this.rootView;
    } 
    viewGroup.setFocusable(paramBoolean);
    viewGroup.setFocusableInTouchMode(paramBoolean);
    if (paramBoolean) {
      viewGroup.setOnKeyListener(this.onKeyBackListener);
    } else {
      viewGroup.setOnKeyListener(null);
    } 
  }
  
  public BasePickerView setOnDismissListener(OnDismissListener paramOnDismissListener) {
    this.onDismissListener = paramOnDismissListener;
    return this;
  }
  
  protected BasePickerView setOutSideCancelable(boolean paramBoolean) {
    ViewGroup viewGroup = this.rootView;
    if (viewGroup != null) {
      View view = viewGroup.findViewById(R.id.outmost_container);
      if (paramBoolean) {
        view.setOnTouchListener(this.onCancelableTouchListener);
      } else {
        view.setOnTouchListener(null);
      } 
    } 
    return this;
  }
  
  public void show() {
    if (isDialog()) {
      showDialog();
    } else {
      if (isShowing())
        return; 
      this.isShowing = true;
      onAttached((View)this.rootView);
      this.rootView.requestFocus();
    } 
  }
  
  public void show(View paramView) {
    this.clickView = paramView;
    show();
  }
  
  public void show(View paramView, boolean paramBoolean) {
    this.clickView = paramView;
    this.isAnim = paramBoolean;
    show();
  }
  
  public void show(boolean paramBoolean) {
    show(null, paramBoolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bigkoo\pickerview\view\BasePickerView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */