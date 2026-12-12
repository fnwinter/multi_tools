package com.scwang.smart.refresh.layout.simple;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import com.scwang.smart.refresh.layout.SmartRefreshLayout;
import com.scwang.smart.refresh.layout.api.RefreshComponent;
import com.scwang.smart.refresh.layout.api.RefreshFooter;
import com.scwang.smart.refresh.layout.api.RefreshKernel;
import com.scwang.smart.refresh.layout.api.RefreshLayout;
import com.scwang.smart.refresh.layout.constant.RefreshState;
import com.scwang.smart.refresh.layout.constant.SpinnerStyle;

public abstract class SimpleComponent extends RelativeLayout implements RefreshComponent {
  protected SpinnerStyle mSpinnerStyle;
  
  protected RefreshComponent mWrappedInternal;
  
  protected View mWrappedView;
  
  protected SimpleComponent(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  protected SimpleComponent(View paramView) {
    this(paramView, refreshComponent);
  }
  
  protected SimpleComponent(View paramView, RefreshComponent paramRefreshComponent) {
    super(paramView.getContext(), null, 0);
    this.mWrappedView = paramView;
    this.mWrappedInternal = paramRefreshComponent;
    if (this instanceof RefreshFooter && paramRefreshComponent instanceof com.scwang.smart.refresh.layout.api.RefreshHeader && paramRefreshComponent.getSpinnerStyle() == SpinnerStyle.MatchLayout) {
      paramRefreshComponent.getView().setScaleY(-1.0F);
    } else if (this instanceof com.scwang.smart.refresh.layout.api.RefreshHeader) {
      RefreshComponent refreshComponent = this.mWrappedInternal;
      if (refreshComponent instanceof RefreshFooter && refreshComponent.getSpinnerStyle() == SpinnerStyle.MatchLayout)
        paramRefreshComponent.getView().setScaleY(-1.0F); 
    } 
  }
  
  public boolean equals(Object paramObject) {
    boolean bool1 = super.equals(paramObject);
    boolean bool = true;
    if (!bool1) {
      if (paramObject instanceof RefreshComponent) {
        if (super.getView() != ((RefreshComponent)paramObject).getView())
          bool = false; 
        return bool;
      } 
      return false;
    } 
    return true;
  }
  
  public SpinnerStyle getSpinnerStyle() {
    SpinnerStyle spinnerStyle2 = this.mSpinnerStyle;
    if (spinnerStyle2 != null)
      return spinnerStyle2; 
    RefreshComponent refreshComponent = this.mWrappedInternal;
    if (refreshComponent != null && refreshComponent != this)
      return refreshComponent.getSpinnerStyle(); 
    View view = this.mWrappedView;
    if (view != null) {
      ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
      if (layoutParams instanceof SmartRefreshLayout.LayoutParams) {
        SpinnerStyle spinnerStyle = ((SmartRefreshLayout.LayoutParams)layoutParams).spinnerStyle;
        this.mSpinnerStyle = spinnerStyle;
        if (spinnerStyle != null)
          return spinnerStyle; 
      } 
      if (layoutParams != null && (layoutParams.height == 0 || layoutParams.height == -1))
        for (SpinnerStyle spinnerStyle : SpinnerStyle.values) {
          if (spinnerStyle.scale) {
            this.mSpinnerStyle = spinnerStyle;
            return spinnerStyle;
          } 
        }  
    } 
    SpinnerStyle spinnerStyle1 = SpinnerStyle.Translate;
    this.mSpinnerStyle = spinnerStyle1;
    return spinnerStyle1;
  }
  
  public View getView() {
    SimpleComponent simpleComponent;
    View view2 = this.mWrappedView;
    View view1 = view2;
    if (view2 == null)
      simpleComponent = this; 
    return (View)simpleComponent;
  }
  
  public boolean isSupportHorizontalDrag() {
    boolean bool;
    RefreshComponent refreshComponent = this.mWrappedInternal;
    if (refreshComponent != null && refreshComponent != this && refreshComponent.isSupportHorizontalDrag()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public int onFinish(RefreshLayout paramRefreshLayout, boolean paramBoolean) {
    RefreshComponent refreshComponent = this.mWrappedInternal;
    return (refreshComponent != null && refreshComponent != this) ? refreshComponent.onFinish(paramRefreshLayout, paramBoolean) : 0;
  }
  
  public void onHorizontalDrag(float paramFloat, int paramInt1, int paramInt2) {
    RefreshComponent refreshComponent = this.mWrappedInternal;
    if (refreshComponent != null && refreshComponent != this)
      refreshComponent.onHorizontalDrag(paramFloat, paramInt1, paramInt2); 
  }
  
  public void onInitialized(RefreshKernel paramRefreshKernel, int paramInt1, int paramInt2) {
    RefreshComponent refreshComponent = this.mWrappedInternal;
    if (refreshComponent != null && refreshComponent != this) {
      refreshComponent.onInitialized(paramRefreshKernel, paramInt1, paramInt2);
    } else {
      View view = this.mWrappedView;
      if (view != null) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams instanceof SmartRefreshLayout.LayoutParams)
          paramRefreshKernel.requestDrawBackgroundFor(this, ((SmartRefreshLayout.LayoutParams)layoutParams).backgroundColor); 
      } 
    } 
  }
  
  public void onMoving(boolean paramBoolean, float paramFloat, int paramInt1, int paramInt2, int paramInt3) {
    RefreshComponent refreshComponent = this.mWrappedInternal;
    if (refreshComponent != null && refreshComponent != this)
      refreshComponent.onMoving(paramBoolean, paramFloat, paramInt1, paramInt2, paramInt3); 
  }
  
  public void onReleased(RefreshLayout paramRefreshLayout, int paramInt1, int paramInt2) {
    RefreshComponent refreshComponent = this.mWrappedInternal;
    if (refreshComponent != null && refreshComponent != this)
      refreshComponent.onReleased(paramRefreshLayout, paramInt1, paramInt2); 
  }
  
  public void onStartAnimator(RefreshLayout paramRefreshLayout, int paramInt1, int paramInt2) {
    RefreshComponent refreshComponent = this.mWrappedInternal;
    if (refreshComponent != null && refreshComponent != this)
      refreshComponent.onStartAnimator(paramRefreshLayout, paramInt1, paramInt2); 
  }
  
  public void onStateChanged(RefreshLayout paramRefreshLayout, RefreshState paramRefreshState1, RefreshState paramRefreshState2) {
    RefreshComponent refreshComponent = this.mWrappedInternal;
    if (refreshComponent != null && refreshComponent != this) {
      RefreshState refreshState1;
      RefreshState refreshState2;
      RefreshState refreshState3;
      if (this instanceof RefreshFooter && refreshComponent instanceof com.scwang.smart.refresh.layout.api.RefreshHeader) {
        refreshState3 = paramRefreshState1;
        if (paramRefreshState1.isFooter)
          refreshState3 = paramRefreshState1.toHeader(); 
        refreshState1 = refreshState3;
        refreshState2 = paramRefreshState2;
        if (paramRefreshState2.isFooter) {
          refreshState2 = paramRefreshState2.toHeader();
          refreshState1 = refreshState3;
        } 
      } else {
        refreshState1 = paramRefreshState1;
        refreshState2 = paramRefreshState2;
        if (this instanceof com.scwang.smart.refresh.layout.api.RefreshHeader) {
          refreshState1 = paramRefreshState1;
          refreshState2 = paramRefreshState2;
          if (refreshState3 instanceof RefreshFooter) {
            refreshState3 = paramRefreshState1;
            if (paramRefreshState1.isHeader)
              refreshState3 = paramRefreshState1.toFooter(); 
            refreshState1 = refreshState3;
            refreshState2 = paramRefreshState2;
            if (paramRefreshState2.isHeader) {
              refreshState2 = paramRefreshState2.toFooter();
              refreshState1 = refreshState3;
            } 
          } 
        } 
      } 
      RefreshComponent refreshComponent1 = this.mWrappedInternal;
      if (refreshComponent1 != null)
        refreshComponent1.onStateChanged(paramRefreshLayout, refreshState1, refreshState2); 
    } 
  }
  
  public boolean setNoMoreData(boolean paramBoolean) {
    RefreshComponent refreshComponent = this.mWrappedInternal;
    if (refreshComponent instanceof RefreshFooter && ((RefreshFooter)refreshComponent).setNoMoreData(paramBoolean)) {
      paramBoolean = true;
    } else {
      paramBoolean = false;
    } 
    return paramBoolean;
  }
  
  public void setPrimaryColors(int... paramVarArgs) {
    RefreshComponent refreshComponent = this.mWrappedInternal;
    if (refreshComponent != null && refreshComponent != this)
      refreshComponent.setPrimaryColors(paramVarArgs); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\layout\simple\SimpleComponent.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */