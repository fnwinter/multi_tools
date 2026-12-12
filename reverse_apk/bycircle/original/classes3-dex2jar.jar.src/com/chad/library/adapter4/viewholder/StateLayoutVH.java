package com.chad.library.adapter4.viewholder;

import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import androidx.recyclerview.widget.RecyclerView;
import com.chad.library.adapter4.fullspan.FullSpanAdapterType;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000*\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\020\002\n\002\b\002\b\000\030\000 \f2\0020\0012\0020\002:\001\fB!\022\006\020\003\032\0020\004\022\b\020\005\032\004\030\0010\006\022\b\b\002\020\007\032\0020\b¢\006\002\020\tJ\020\020\n\032\0020\0132\b\020\005\032\004\030\0010\006R\016\020\007\032\0020\bX\004¢\006\002\n\000¨\006\r"}, d2 = {"Lcom/chad/library/adapter4/viewholder/StateLayoutVH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "Lcom/chad/library/adapter4/fullspan/FullSpanAdapterType;", "parent", "Landroid/view/ViewGroup;", "stateView", "Landroid/view/View;", "stateLayout", "Landroid/widget/FrameLayout;", "(Landroid/view/ViewGroup;Landroid/view/View;Landroid/widget/FrameLayout;)V", "changeStateView", "", "Companion", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class StateLayoutVH extends RecyclerView.ViewHolder implements FullSpanAdapterType {
  public static final Companion Companion = new Companion(null);
  
  private final FrameLayout stateLayout;
  
  public StateLayoutVH(ViewGroup paramViewGroup, View paramView, FrameLayout paramFrameLayout) {
    super((View)paramFrameLayout);
    this.stateLayout = paramFrameLayout;
  }
  
  public final void changeStateView(View paramView) {
    Companion.setStateView((ViewGroup)this.stateLayout, paramView);
  }
  
  @Metadata(d1 = {"\000\036\n\002\030\002\n\002\020\000\n\002\b\002\n\002\020\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002J\032\020\003\032\0020\0042\006\020\005\032\0020\0062\b\020\007\032\004\030\0010\bH\002¨\006\t"}, d2 = {"Lcom/chad/library/adapter4/viewholder/StateLayoutVH$Companion;", "", "()V", "setStateView", "", "rootView", "Landroid/view/ViewGroup;", "stateView", "Landroid/view/View;", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
    
    private final void setStateView(ViewGroup param1ViewGroup, View param1View) {
      if (param1View == null) {
        param1ViewGroup.removeAllViews();
        return;
      } 
      if (param1ViewGroup.getChildCount() == 1 && Intrinsics.areEqual(param1ViewGroup.getChildAt(0), param1View))
        return; 
      ViewParent viewParent = param1View.getParent();
      if (viewParent instanceof ViewGroup)
        ((ViewGroup)viewParent).removeView(param1View); 
      if (param1View.getLayoutParams() == null) {
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2);
        layoutParams.gravity = 17;
        param1View.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
      } 
      param1ViewGroup.removeAllViews();
      param1ViewGroup.addView(param1View);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\viewholder\StateLayoutVH.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */