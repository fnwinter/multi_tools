package com.ltwoo.estep.view;

import android.content.Context;
import android.view.View;
import android.widget.LinearLayout;
import com.blankj.utilcode.util.ConvertUtils;
import com.blankj.utilcode.util.ScreenUtils;
import com.ltwoo.estep.R;
import com.lxj.xpopup.core.BottomPopupView;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000.\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\b\n\002\030\002\n\002\b\013\n\002\020\b\n\000\n\002\020\002\n\002\b\006\030\0002\0020\001:\001!B\027\022\006\020\002\032\0020\003\022\006\020\004\032\0020\005¢\006\004\b\006\020\007J\b\020\031\032\0020\032H\024J\b\020\033\032\0020\034H\024J\016\020\035\032\0020\0342\006\020\036\032\0020\032J\b\020\037\032\0020\032H\024J\b\020 \032\0020\032H\024R\032\020\b\032\0020\005X\016¢\006\016\n\000\032\004\b\t\020\n\"\004\b\013\020\fR\034\020\r\032\004\030\0010\016X\016¢\006\016\n\000\032\004\b\017\020\020\"\004\b\021\020\022R\034\020\023\032\004\030\0010\016X\016¢\006\016\n\000\032\004\b\024\020\020\"\004\b\025\020\022R\034\020\026\032\004\030\0010\016X\016¢\006\016\n\000\032\004\b\027\020\020\"\004\b\030\020\022¨\006\""}, d2 = {"Lcom/ltwoo/estep/view/DeviceBottomBarPopup;", "Lcom/lxj/xpopup/core/BottomPopupView;", "context", "Landroid/content/Context;", "listener", "Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;", "<init>", "(Landroid/content/Context;Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;)V", "onDeleteListener", "getOnDeleteListener", "()Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;", "setOnDeleteListener", "(Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;)V", "llDel", "Landroid/widget/LinearLayout;", "getLlDel", "()Landroid/widget/LinearLayout;", "setLlDel", "(Landroid/widget/LinearLayout;)V", "llReName", "getLlReName", "setLlReName", "llMove", "getLlMove", "setLlMove", "getImplLayoutId", "", "onCreate", "", "setSelectedNum", "num", "getPopupWidth", "getPopupHeight", "OnDeleteListener", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class DeviceBottomBarPopup extends BottomPopupView {
  private LinearLayout llDel;
  
  private LinearLayout llMove;
  
  private LinearLayout llReName;
  
  private OnDeleteListener onDeleteListener;
  
  public DeviceBottomBarPopup(Context paramContext, OnDeleteListener paramOnDeleteListener) {
    super(paramContext);
    this.onDeleteListener = paramOnDeleteListener;
  }
  
  private static final void onCreate$lambda$0(DeviceBottomBarPopup paramDeviceBottomBarPopup, View paramView) {
    paramDeviceBottomBarPopup.onDeleteListener.onDelete();
  }
  
  private static final void onCreate$lambda$1(DeviceBottomBarPopup paramDeviceBottomBarPopup, View paramView) {
    paramDeviceBottomBarPopup.onDeleteListener.onReName();
  }
  
  private static final void onCreate$lambda$2(DeviceBottomBarPopup paramDeviceBottomBarPopup, View paramView) {
    paramDeviceBottomBarPopup.onDeleteListener.onMove();
  }
  
  protected int getImplLayoutId() {
    return R.layout.device_bar_2;
  }
  
  public final LinearLayout getLlDel() {
    return this.llDel;
  }
  
  public final LinearLayout getLlMove() {
    return this.llMove;
  }
  
  public final LinearLayout getLlReName() {
    return this.llReName;
  }
  
  public final OnDeleteListener getOnDeleteListener() {
    return this.onDeleteListener;
  }
  
  protected int getPopupHeight() {
    return ConvertUtils.dp2px(100.0F);
  }
  
  protected int getPopupWidth() {
    return ScreenUtils.getScreenWidth();
  }
  
  protected void onCreate() {
    super.onCreate();
    this.llDel = (LinearLayout)findViewById(R.id.ll_del);
    this.llReName = (LinearLayout)findViewById(R.id.ll_reName);
    this.llMove = (LinearLayout)findViewById(R.id.ll_move);
    LinearLayout linearLayout = this.llDel;
    Intrinsics.checkNotNull(linearLayout);
    linearLayout.setOnClickListener(new DeviceBottomBarPopup$$ExternalSyntheticLambda0(this));
    linearLayout = this.llReName;
    Intrinsics.checkNotNull(linearLayout);
    linearLayout.setOnClickListener(new DeviceBottomBarPopup$$ExternalSyntheticLambda1(this));
    linearLayout = this.llMove;
    Intrinsics.checkNotNull(linearLayout);
    linearLayout.setOnClickListener(new DeviceBottomBarPopup$$ExternalSyntheticLambda2(this));
  }
  
  public final void setLlDel(LinearLayout paramLinearLayout) {
    this.llDel = paramLinearLayout;
  }
  
  public final void setLlMove(LinearLayout paramLinearLayout) {
    this.llMove = paramLinearLayout;
  }
  
  public final void setLlReName(LinearLayout paramLinearLayout) {
    this.llReName = paramLinearLayout;
  }
  
  public final void setOnDeleteListener(OnDeleteListener paramOnDeleteListener) {
    Intrinsics.checkNotNullParameter(paramOnDeleteListener, "<set-?>");
    this.onDeleteListener = paramOnDeleteListener;
  }
  
  public final void setSelectedNum(int paramInt) {
    if (paramInt <= 1) {
      LinearLayout linearLayout = this.llReName;
      if (linearLayout != null)
        linearLayout.setVisibility(0); 
    } else {
      LinearLayout linearLayout = this.llReName;
      if (linearLayout != null)
        linearLayout.setVisibility(8); 
    } 
  }
  
  @Metadata(d1 = {"\000\022\n\002\030\002\n\002\020\000\n\000\n\002\020\002\n\002\b\003\bf\030\0002\0020\001J\b\020\002\032\0020\003H&J\b\020\004\032\0020\003H&J\b\020\005\032\0020\003H&¨\006\006"}, d2 = {"Lcom/ltwoo/estep/view/DeviceBottomBarPopup$OnDeleteListener;", "", "onDelete", "", "onReName", "onMove", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static interface OnDeleteListener {
    void onDelete();
    
    void onMove();
    
    void onReName();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\view\DeviceBottomBarPopup.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */