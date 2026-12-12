package com.kongzue.dialogx.interfaces;

import android.app.Activity;
import android.app.Fragment;
import android.app.FragmentManager;
import android.app.FragmentTransaction;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import androidx.appcompat.app.AppCompatActivity;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.kongzue.dialogx.DialogX;
import java.util.Random;

public abstract class OnBindView<D> {
  View customView;
  
  private Fragment fragment;
  
  private int fragmentParentId = -1;
  
  int layoutResId;
  
  private Fragment supportFragment;
  
  private Runnable waitBindRunnable;
  
  public OnBindView(int paramInt) {
    if (BaseDialog.getTopActivity() == null) {
      DialogX.error("DialogX.init: 初始化异常，context 为 null 或未初始化，详情请查看 https://github.com/kongzue/DialogX/wiki");
      return;
    } 
    this.layoutResId = paramInt;
    this.customView = LayoutInflater.from((Context)BaseDialog.getTopActivity()).inflate(paramInt, (ViewGroup)new RelativeLayout((Context)BaseDialog.getTopActivity()), false);
  }
  
  public OnBindView(final int layoutResId, boolean paramBoolean) {
    if (BaseDialog.getTopActivity() == null) {
      DialogX.error("DialogX.init: 初始化异常，context 为 null 或未初始化，详情请查看 https://github.com/kongzue/DialogX/wiki");
      return;
    } 
    this.layoutResId = layoutResId;
    if (paramBoolean) {
      (new Thread() {
          final OnBindView this$0;
          
          final int val$layoutResId;
          
          public void run() {
            super.run();
            synchronized (OnBindView.this) {
              OnBindView onBindView = OnBindView.this;
              LayoutInflater layoutInflater = LayoutInflater.from((Context)BaseDialog.getTopActivity());
              int i = layoutResId;
              RelativeLayout relativeLayout = new RelativeLayout();
              this((Context)BaseDialog.getTopActivity());
              onBindView.customView = layoutInflater.inflate(i, (ViewGroup)relativeLayout, false);
              if (OnBindView.this.waitBindRunnable != null) {
                OnBindView.this.waitBindRunnable.run();
                OnBindView.access$002(OnBindView.this, null);
              } 
              return;
            } 
          }
        }).start();
    } else {
      this.customView = LayoutInflater.from((Context)BaseDialog.getTopActivity()).inflate(layoutResId, (ViewGroup)new RelativeLayout((Context)BaseDialog.getTopActivity()), false);
    } 
  }
  
  public OnBindView(Fragment paramFragment) {
    if (BaseDialog.getTopActivity() == null)
      return; 
    FrameLayout frameLayout = new FrameLayout((Context)BaseDialog.getTopActivity());
    this.customView = (View)frameLayout;
    frameLayout.setId(getFragmentParentId());
    this.supportFragment = paramFragment;
    this.fragment = null;
  }
  
  public OnBindView(View paramView) {
    this.customView = paramView;
  }
  
  public OnBindView(Fragment paramFragment) {
    if (BaseDialog.getTopActivity() == null)
      return; 
    FrameLayout frameLayout = new FrameLayout((Context)BaseDialog.getTopActivity());
    this.customView = (View)frameLayout;
    frameLayout.setId(getFragmentParentId());
    this.fragment = paramFragment;
    this.supportFragment = null;
  }
  
  private int createFragmentParentId() {
    this.fragmentParentId = (new Random()).nextInt();
    return (BaseDialog.getTopActivity().findViewById(this.fragmentParentId) != null) ? createFragmentParentId() : this.fragmentParentId;
  }
  
  private int getFragmentParentId() {
    if (this.fragmentParentId == -1)
      this.fragmentParentId = createFragmentParentId(); 
    return this.fragmentParentId;
  }
  
  private void waitBind(final ViewGroup parentView, final BaseDialog dialog) {
    this.waitBindRunnable = new Runnable() {
        final OnBindView this$0;
        
        final BaseDialog val$dialog;
        
        final ViewGroup val$parentView;
        
        public void run() {
          if (OnBindView.this.getCustomView() == null) {
            BaseDialog baseDialog = dialog;
            if (baseDialog == null) {
              OnBindView.this.bindParent(parentView);
            } else {
              OnBindView.this.bindParent(parentView, baseDialog);
            } 
          } 
        }
      };
  }
  
  @Deprecated
  public void bindParent(ViewGroup paramViewGroup) {
    RelativeLayout.LayoutParams layoutParams;
    if (getCustomView() == null) {
      waitBind(paramViewGroup, null);
      return;
    } 
    if (getCustomView().getParent() != null) {
      if (getCustomView().getParent() == paramViewGroup)
        return; 
      ((ViewGroup)getCustomView().getParent()).removeView(getCustomView());
    } 
    ViewGroup.LayoutParams layoutParams2 = paramViewGroup.getLayoutParams();
    ViewGroup.LayoutParams layoutParams1 = layoutParams2;
    if (layoutParams2 == null)
      layoutParams = new RelativeLayout.LayoutParams(-1, -2); 
    paramViewGroup.addView(getCustomView(), (ViewGroup.LayoutParams)layoutParams);
  }
  
  public void bindParent(ViewGroup paramViewGroup, final BaseDialog dialog) {
    RelativeLayout.LayoutParams layoutParams;
    if (getCustomView() == null) {
      waitBind(paramViewGroup, null);
      return;
    } 
    if (getCustomView().getParent() != null) {
      if (getCustomView().getParent() == paramViewGroup)
        return; 
      ((ViewGroup)getCustomView().getParent()).removeView(getCustomView());
    } 
    ViewGroup.LayoutParams layoutParams2 = getCustomView().getLayoutParams();
    ViewGroup.LayoutParams layoutParams1 = layoutParams2;
    if (layoutParams2 == null)
      layoutParams = new RelativeLayout.LayoutParams(-1, -2); 
    paramViewGroup.addView(getCustomView(), (ViewGroup.LayoutParams)layoutParams);
    onBind((D)dialog, getCustomView());
    if (this.fragment != null || this.supportFragment != null) {
      if (dialog.getDialogImplMode() != DialogX.IMPL_MODE.VIEW) {
        BaseDialog.error(dialog.dialogKey() + "非 VIEW 实现模式不支持 fragment 作为子布局显示。\n其原因为 Window 中不存在 FragmentManager，无法对子布局中的 fragment 进行管理。");
        return;
      } 
      getCustomView().post(new Runnable() {
            final OnBindView this$0;
            
            final BaseDialog val$dialog;
            
            public void run() {
              if (OnBindView.this.fragment != null && OnBindView.this.getCustomView() instanceof FrameLayout && BaseDialog.getTopActivity() instanceof AppCompatActivity) {
                AppCompatActivity appCompatActivity = (AppCompatActivity)BaseDialog.getTopActivity();
                FragmentTransaction fragmentTransaction = appCompatActivity.getSupportFragmentManager().beginTransaction();
                fragmentTransaction.add(OnBindView.this.getFragmentParentId(), OnBindView.this.fragment);
                fragmentTransaction.commit();
                OnBindView<BaseDialog> onBindView = OnBindView.this;
                onBindView.onFragmentBind(dialog, onBindView.getCustomView(), OnBindView.this.fragment, appCompatActivity.getSupportFragmentManager());
              } 
              if (OnBindView.this.supportFragment != null && OnBindView.this.getCustomView() instanceof FrameLayout && BaseDialog.getTopActivity() instanceof Activity) {
                Activity activity = BaseDialog.getTopActivity();
                FragmentTransaction fragmentTransaction = activity.getFragmentManager().beginTransaction();
                fragmentTransaction.add(OnBindView.this.getFragmentParentId(), OnBindView.this.supportFragment);
                fragmentTransaction.commit();
                OnBindView<BaseDialog> onBindView = OnBindView.this;
                onBindView.onFragmentBind(dialog, onBindView.getCustomView(), OnBindView.this.supportFragment, activity.getFragmentManager());
              } 
            }
          });
    } 
  }
  
  public void clean() {
    this.layoutResId = 0;
    this.customView = null;
  }
  
  public View getCustomView() {
    if (this.customView == null)
      this.customView = LayoutInflater.from((Context)BaseDialog.getTopActivity()).inflate(this.layoutResId, (ViewGroup)new RelativeLayout((Context)BaseDialog.getTopActivity()), false); 
    return this.customView;
  }
  
  public int getLayoutResId() {
    return this.layoutResId;
  }
  
  public abstract void onBind(D paramD, View paramView);
  
  public void onFragmentBind(D paramD, View paramView, Fragment paramFragment, FragmentManager paramFragmentManager) {}
  
  public void onFragmentBind(D paramD, View paramView, Fragment paramFragment, FragmentManager paramFragmentManager) {}
  
  public OnBindView<D> setCustomView(View paramView) {
    this.customView = paramView;
    return this;
  }
  
  public OnBindView<D> setLayoutResId(int paramInt) {
    this.layoutResId = paramInt;
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\interfaces\OnBindView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */