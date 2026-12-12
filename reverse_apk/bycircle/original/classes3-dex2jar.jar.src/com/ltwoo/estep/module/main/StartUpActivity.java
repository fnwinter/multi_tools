package com.ltwoo.estep.module.main;

import android.content.Context;
import android.content.Intent;
import android.os.CountDownTimer;
import android.view.View;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestBuilder;
import com.bumptech.glide.load.engine.DiskCacheStrategy;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.databinding.ActStartUpBinding;
import com.ltwoo.estep.module.login.GuideActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.tencent.mmkv.MMKV;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\036\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\020\002\n\002\b\007\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\007\032\0020\bH\026J\b\020\t\032\0020\bH\002J\b\020\n\032\0020\bH\002J\b\020\013\032\0020\bH\026J\006\020\f\032\0020\bJ\006\020\r\032\0020\bJ\b\020\016\032\0020\bH\026R\020\020\005\032\004\030\0010\006X\016¢\006\002\n\000¨\006\017"}, d2 = {"Lcom/ltwoo/estep/module/main/StartUpActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActStartUpBinding;", "<init>", "()V", "timer", "Landroid/os/CountDownTimer;", "initData", "", "showTermDialog", "agreeTerm", "initView", "timerCancel", "timerStart", "initListener", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class StartUpActivity extends BaseBindingActivity<ActStartUpBinding> {
  private CountDownTimer timer;
  
  private final void agreeTerm() {
    MMKV.mmkvWithID("term").putBoolean("read_term", true);
    timerStart();
  }
  
  private final void showTermDialog() {
    CustomDialog.build().setCustomView(new StartUpActivity$showTermDialog$1(R.layout.dialog_term_msg)).setCancelable(false).show();
  }
  
  public void initData() {
    this.timer = new StartUpActivity$initData$1();
    if (MMKV.mmkvWithID("term").getBoolean("read_term", false)) {
      timerStart();
    } else {
      showTermDialog();
    } 
  }
  
  public void initListener() {}
  
  public void initView() {
    ((RequestBuilder)((RequestBuilder)Glide.with((FragmentActivity)this).load(Integer.valueOf(R.drawable.startup_bg)).skipMemoryCache(true)).diskCacheStrategy(DiskCacheStrategy.NONE)).into(((ActStartUpBinding)getBinding()).ivBg);
  }
  
  public final void timerCancel() {
    CountDownTimer countDownTimer = this.timer;
    if (countDownTimer != null)
      countDownTimer.cancel(); 
  }
  
  public final void timerStart() {
    CountDownTimer countDownTimer = this.timer;
    Intrinsics.checkNotNull(countDownTimer);
    countDownTimer.start();
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\t\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/main/StartUpActivity$initData$1", "Landroid/os/CountDownTimer;", "onTick", "", "millisUntilFinished", "", "onFinish", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class StartUpActivity$initData$1 extends CountDownTimer {
    final StartUpActivity this$0;
    
    StartUpActivity$initData$1() {
      super(1000L, 500L);
    }
    
    public void onFinish() {
      StartUpActivity.this.finish();
      if (ExtensionsKt.isLogin()) {
        ExtensionsKt.startActivity((Context)StartUpActivity.this, MainActivity.class);
      } else {
        ExtensionsKt.startActivity((Context)StartUpActivity.this, GuideActivity.class);
      } 
    }
    
    public void onTick(long param1Long) {}
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class StartUpActivity$showTermDialog$1 extends OnBindView<CustomDialog> {
    final StartUpActivity this$0;
    
    StartUpActivity$showTermDialog$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$4$lambda$0(CustomDialog param1CustomDialog, StartUpActivity param1StartUpActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      CustomDialog.build().setCustomView(new StartUpActivity$showTermDialog$1$onBind$1$1$1(R.layout.dialog_term_msg_2)).setCancelable(false).show();
    }
    
    private static final void onBind$lambda$4$lambda$1(CustomDialog param1CustomDialog, StartUpActivity param1StartUpActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1StartUpActivity.agreeTerm();
    }
    
    private static final void onBind$lambda$4$lambda$2(StartUpActivity param1StartUpActivity, View param1View) {
      param1StartUpActivity.startActivity((new Intent((Context)param1StartUpActivity, WebViewActivity.class)).putExtra("title", param1StartUpActivity.getString(R.string.user_agreement_title)).putExtra("url", AppConfig.getTerm_1_html_url()));
    }
    
    private static final void onBind$lambda$4$lambda$3(StartUpActivity param1StartUpActivity, View param1View) {
      param1StartUpActivity.startActivity((new Intent((Context)param1StartUpActivity, WebViewActivity.class)).putExtra("title", param1StartUpActivity.getString(R.string.privacy_policy_title)).putExtra("url", AppConfig.getTerm_2_html_url()));
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      StartUpActivity startUpActivity = StartUpActivity.this;
      TextView textView2 = (TextView)param1View.findViewById(R.id.tv_refuse);
      TextView textView4 = (TextView)param1View.findViewById(R.id.tv_agree);
      TextView textView3 = (TextView)param1View.findViewById(R.id.tv_term_1);
      TextView textView1 = (TextView)param1View.findViewById(R.id.tv_term_2);
      textView2.setOnClickListener(new StartUpActivity$showTermDialog$1$$ExternalSyntheticLambda0(param1CustomDialog, startUpActivity));
      textView4.setOnClickListener(new StartUpActivity$showTermDialog$1$$ExternalSyntheticLambda1(param1CustomDialog, startUpActivity));
      textView3.setOnClickListener(new StartUpActivity$showTermDialog$1$$ExternalSyntheticLambda2(startUpActivity));
      textView1.setOnClickListener(new StartUpActivity$showTermDialog$1$$ExternalSyntheticLambda3(startUpActivity));
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1$onBind$1$1$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog2", "v2", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class StartUpActivity$showTermDialog$1$onBind$1$1$1 extends OnBindView<CustomDialog> {
      final StartUpActivity this$0;
      
      StartUpActivity$showTermDialog$1$onBind$1$1$1(int param1Int) {
        super(param1Int);
      }
      
      private static final void onBind$lambda$2$lambda$0(View param1View) {
        System.exit(0);
        throw new RuntimeException("System.exit returned normally, while it was supposed to halt JVM.");
      }
      
      private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, StartUpActivity param1StartUpActivity, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
        param1StartUpActivity.agreeTerm();
      }
      
      public void onBind(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1View);
        StartUpActivity startUpActivity = StartUpActivity.this;
        TextView textView2 = (TextView)param1View.findViewById(R.id.tv_refuse);
        TextView textView1 = (TextView)param1View.findViewById(R.id.tv_agree);
        textView2.setOnClickListener(new StartUpActivity$showTermDialog$1$onBind$1$1$1$$ExternalSyntheticLambda0());
        textView1.setOnClickListener(new StartUpActivity$showTermDialog$1$onBind$1$1$1$$ExternalSyntheticLambda1(param1CustomDialog, startUpActivity));
      }
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/main/StartUpActivity$showTermDialog$1$onBind$1$1$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog2", "v2", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class StartUpActivity$showTermDialog$1$onBind$1$1$1 extends OnBindView<CustomDialog> {
    final StartUpActivity this$0;
    
    StartUpActivity$showTermDialog$1$onBind$1$1$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(View param1View) {
      System.exit(0);
      throw new RuntimeException("System.exit returned normally, while it was supposed to halt JVM.");
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, StartUpActivity param1StartUpActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1StartUpActivity.agreeTerm();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      StartUpActivity startUpActivity = StartUpActivity.this;
      TextView textView2 = (TextView)param1View.findViewById(R.id.tv_refuse);
      TextView textView1 = (TextView)param1View.findViewById(R.id.tv_agree);
      textView2.setOnClickListener(new StartUpActivity$showTermDialog$1$onBind$1$1$1$$ExternalSyntheticLambda0());
      textView1.setOnClickListener(new StartUpActivity$showTermDialog$1$onBind$1$1$1$$ExternalSyntheticLambda1(param1CustomDialog, startUpActivity));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\main\StartUpActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */