package com.ltwoo.estep.module.login;

import android.content.Context;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import cn.jzvd.Jzvd;
import cn.jzvd.JzvdStd;
import com.aigestudio.wheelpicker.WheelPicker;
import com.blankj.utilcode.util.ClickUtils;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.databinding.ActGuideBinding;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.utils.JZMediaSystemAssertFolder;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\004\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\b\020\007\032\0020\006H\026J\b\020\b\032\0020\006H\026J\b\020\t\032\0020\006H\024¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/login/GuideActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActGuideBinding;", "<init>", "()V", "initData", "", "initView", "initListener", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class GuideActivity extends BaseBindingActivity<ActGuideBinding> {
  private static final void initListener$lambda$0(GuideActivity paramGuideActivity, View paramView) {
    ExtensionsKt.startActivity((Context)paramGuideActivity, PhoneLoginActivity.class);
  }
  
  private static final void initListener$lambda$1(GuideActivity paramGuideActivity, View paramView) {
    CustomDialog.build().setMaskColor(paramGuideActivity.getColor(R.color.dialogMaskColor)).setCustomView(new GuideActivity$initListener$2$1(R.layout.dialog_menu)).show();
  }
  
  public void initData() {}
  
  public void initListener() {
    ClickUtils.applySingleDebouncing((View)((ActGuideBinding)getBinding()).tvGoLogin, 1000L, new GuideActivity$$ExternalSyntheticLambda0(this));
    ((ActGuideBinding)getBinding()).tvLang.setOnClickListener(new GuideActivity$$ExternalSyntheticLambda1(this));
  }
  
  public void initView() {
    Jzvd.setVideoImageDisplayType(1);
    ((ActGuideBinding)getBinding()).videoView.setUp("2.mp4", "", 0, JZMediaSystemAssertFolder.class);
    ((ActGuideBinding)getBinding()).videoView.startVideo();
  }
  
  protected void onDestroy() {
    super.onDestroy();
    JzvdStd.releaseAllVideos();
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/login/GuideActivity$initListener$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class GuideActivity$initListener$2$1 extends OnBindView<CustomDialog> {
    final GuideActivity this$0;
    
    GuideActivity$initListener$2$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(WheelPicker param1WheelPicker, GuideActivity param1GuideActivity, View param1View) {
      param1WheelPicker = param1WheelPicker.getData().get(param1WheelPicker.getCurrentItemPosition());
      if (Intrinsics.areEqual(param1WheelPicker, "Simplified Chinese")) {
        ExtensionsKt.changeLanguage((Context)param1GuideActivity, "zh", "CN");
      } else if (Intrinsics.areEqual(param1WheelPicker, "English")) {
        ExtensionsKt.changeLanguage((Context)param1GuideActivity, "en", "US");
      } else if (Intrinsics.areEqual(param1WheelPicker, "Español")) {
        ExtensionsKt.changeLanguage((Context)param1GuideActivity, "es", "ES");
      } else if (Intrinsics.areEqual(param1WheelPicker, "한국어")) {
        ExtensionsKt.changeLanguage((Context)param1GuideActivity, "ko", "KR");
      } 
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      GuideActivity guideActivity = GuideActivity.this;
      WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
      wheelPicker.setData(CollectionsKt.arrayListOf((Object[])new String[] { "Simplified Chinese", "English", "Español", "한국어" }));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new GuideActivity$initListener$2$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.menu_title)).setText(guideActivity.getString(R.string.menu_language));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new GuideActivity$initListener$2$1$$ExternalSyntheticLambda1(wheelPicker, guideActivity));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\login\GuideActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */