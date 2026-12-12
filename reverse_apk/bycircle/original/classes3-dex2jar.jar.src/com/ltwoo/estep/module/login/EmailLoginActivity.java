package com.ltwoo.estep.module.login;

import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.os.CountDownTimer;
import android.text.TextPaint;
import android.text.style.UnderlineSpan;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import com.blankj.utilcode.util.ClickUtils;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActEmailLoginBinding;
import com.ltwoo.estep.module.main.MainActivity;
import com.ltwoo.estep.module.main.WebViewActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.tencent.mmkv.MMKV;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.HashMap;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000B\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\013\n\002\b\004\n\002\020\b\n\002\b\005\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\020\t\n\002\b\004\n\002\020 \n\002\020\016\n\002\b\006\030\0002\b\022\004\022\0020\0020\001:\001!B\007¢\006\004\b\003\020\004J\b\020\022\032\0020\023H\026J\020\020\024\032\0020\0232\006\020\025\032\0020\026H\002J\006\020\027\032\0020\023J\036\020\030\032\0020\0232\006\020\031\032\0020\0132\f\020\032\032\b\022\004\022\0020\0340\033H\026J\b\020\035\032\0020\023H\026J\b\020\036\032\0020\023H\027J\b\020\037\032\0020\023H\002J\b\020 \032\0020\023H\024R\032\020\005\032\0020\006X\016¢\006\016\n\000\032\004\b\005\020\007\"\004\b\b\020\tR\032\020\n\032\0020\013X\016¢\006\016\n\000\032\004\b\f\020\r\"\004\b\016\020\017R\020\020\020\032\004\030\0010\021X\016¢\006\002\n\000¨\006\""}, d2 = {"Lcom/ltwoo/estep/module/login/EmailLoginActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActEmailLoginBinding;", "<init>", "()V", "isCheck", "", "()Z", "setCheck", "(Z)V", "login_error_num", "", "getLogin_error_num", "()I", "setLogin_error_num", "(I)V", "timer", "Landroid/os/CountDownTimer;", "initData", "", "startTimer", "remainingTime", "", "enableLogin", "onPermissionsDenied", "requestCode", "perms", "", "", "initView", "initListener", "sendCode", "onDestroy", "NoUnderlineSpan", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class EmailLoginActivity extends BaseBindingActivity<ActEmailLoginBinding> {
  private boolean isCheck;
  
  private int login_error_num;
  
  private CountDownTimer timer;
  
  private static final void initListener$lambda$0(EmailLoginActivity paramEmailLoginActivity, View paramView) {
    ExtensionsKt.startActivity((Context)paramEmailLoginActivity, MainActivity.class);
  }
  
  private static final void initListener$lambda$1(EmailLoginActivity paramEmailLoginActivity, View paramView) {
    paramEmailLoginActivity.startActivity((new Intent((Context)paramEmailLoginActivity, WebViewActivity.class)).putExtra("title", paramEmailLoginActivity.getString(R.string.user_agreement_title)).putExtra("url", AppConfig.getTerm_1_html_url()));
  }
  
  private static final void initListener$lambda$2(EmailLoginActivity paramEmailLoginActivity, View paramView) {
    paramEmailLoginActivity.startActivity((new Intent((Context)paramEmailLoginActivity, WebViewActivity.class)).putExtra("title", paramEmailLoginActivity.getString(R.string.privacy_policy_title)).putExtra("url", AppConfig.getTerm_2_html_url()));
  }
  
  private static final void initListener$lambda$3(EmailLoginActivity paramEmailLoginActivity, View paramView) {
    if (paramEmailLoginActivity.isCheck) {
      ((ActEmailLoginBinding)paramEmailLoginActivity.getBinding()).ivCheck.setImageResource(R.drawable.ic_uncheck);
    } else {
      ((ActEmailLoginBinding)paramEmailLoginActivity.getBinding()).ivCheck.setImageResource(R.drawable.ic_check);
    } 
    paramEmailLoginActivity.isCheck ^= 0x1;
  }
  
  private static final void initListener$lambda$4(EmailLoginActivity paramEmailLoginActivity, View paramView) {
    paramEmailLoginActivity.finish();
  }
  
  private static final void initListener$lambda$5(EmailLoginActivity paramEmailLoginActivity, View paramView) {
    if (paramEmailLoginActivity.isCheck) {
      paramEmailLoginActivity.sendCode();
    } else {
      Context context = (Context)paramEmailLoginActivity;
      String str = paramEmailLoginActivity.getString(R.string.check_term_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
    } 
  }
  
  private final void sendCode() {
    Context context;
    String str = ((ActEmailLoginBinding)getBinding()).etAccount.getText().toString();
    if (Intrinsics.areEqual(str, "")) {
      Context context1 = (Context)this;
      str = getString(R.string.email_address_cannot_be_empty);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context1, str);
      return;
    } 
    if (!ExtensionsKt.isEmail(str)) {
      context = (Context)this;
      String str1 = getString(R.string.incorrect_email_format);
      Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
      ExtensionsKt.showToast(context, str1);
      return;
    } 
    HashMap<Object, Object> hashMap = new HashMap<>();
    hashMap.put("mail", context);
    RetrofitManager.INSTANCE.getService().sendMail(hashMap).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new EmailLoginActivity$sendCode$1((String)context));
  }
  
  private final void startTimer(long paramLong) {
    this.timer = (new EmailLoginActivity$startTimer$1(this)).start();
  }
  
  public final void enableLogin() {
    ((ActEmailLoginBinding)getBinding()).btnLogin.setEnabled(true);
    ((ActEmailLoginBinding)getBinding()).btnLogin.setText(getString(R.string.get_verification_code));
    ((ActEmailLoginBinding)getBinding()).btnLogin.setBackgroundResource(R.drawable.btn_confirm_shape);
    this.login_error_num = 0;
    MMKV.mmkvWithID("error_login").encode("login_error_num", this.login_error_num);
  }
  
  public final int getLogin_error_num() {
    return this.login_error_num;
  }
  
  public void initData() {
    this.login_error_num = MMKV.mmkvWithID("error_login").decodeInt("login_error_num", 0);
    long l = MMKV.mmkvWithID("error_login").decodeLong("login_error_last_time");
    if (ExtensionsKt.isTimeDifferenceGreaterThanFiveMinutes(l)) {
      ((ActEmailLoginBinding)getBinding()).btnLogin.setEnabled(true);
      ((ActEmailLoginBinding)getBinding()).btnLogin.setBackgroundResource(R.drawable.btn_confirm_shape);
    } else {
      ((ActEmailLoginBinding)getBinding()).btnLogin.setEnabled(false);
      ((ActEmailLoginBinding)getBinding()).btnLogin.setBackgroundResource(R.drawable.btn_grey_shape_solid);
      startTimer(l + 300000L - System.currentTimeMillis());
    } 
  }
  
  public void initListener() {
    ((ActEmailLoginBinding)getBinding()).tvSkip.setOnClickListener(new EmailLoginActivity$$ExternalSyntheticLambda0(this));
    ((ActEmailLoginBinding)getBinding()).term.tvTerm1.setOnClickListener(new EmailLoginActivity$$ExternalSyntheticLambda1(this));
    ((ActEmailLoginBinding)getBinding()).term.tvTerm2.setOnClickListener(new EmailLoginActivity$$ExternalSyntheticLambda2(this));
    ClickUtils.applySingleDebouncing((View)((ActEmailLoginBinding)getBinding()).ivCheck, 500L, new EmailLoginActivity$$ExternalSyntheticLambda3(this));
    ((ActEmailLoginBinding)getBinding()).include3.ivBack.setOnClickListener(new EmailLoginActivity$$ExternalSyntheticLambda4(this));
    ClickUtils.applySingleDebouncing((View)((ActEmailLoginBinding)getBinding()).btnLogin, 1000L, new EmailLoginActivity$$ExternalSyntheticLambda5(this));
  }
  
  public void initView() {
    int i;
    ((ActEmailLoginBinding)getBinding()).include3.tvTitle.setVisibility(8);
    this.isCheck = MMKV.mmkvWithID("term").decodeBool("agree_term", false);
    ImageView imageView = ((ActEmailLoginBinding)getBinding()).ivCheck;
    if (this.isCheck) {
      i = R.drawable.ic_check;
    } else {
      i = R.drawable.ic_uncheck;
    } 
    imageView.setImageResource(i);
  }
  
  public final boolean isCheck() {
    return this.isCheck;
  }
  
  protected void onDestroy() {
    super.onDestroy();
    CountDownTimer countDownTimer = this.timer;
    if (countDownTimer != null) {
      Intrinsics.checkNotNull(countDownTimer);
      countDownTimer.cancel();
      this.timer = null;
    } 
  }
  
  public void onPermissionsDenied(int paramInt, List<String> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "perms");
  }
  
  public final void setCheck(boolean paramBoolean) {
    this.isCheck = paramBoolean;
  }
  
  public final void setLogin_error_num(int paramInt) {
    this.login_error_num = paramInt;
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\000\n\002\030\002\n\000\b\004\030\0002\0020\001B\007¢\006\004\b\002\020\003J\020\020\004\032\0020\0052\006\020\006\032\0020\007H\026¨\006\b"}, d2 = {"Lcom/ltwoo/estep/module/login/EmailLoginActivity$NoUnderlineSpan;", "Landroid/text/style/UnderlineSpan;", "<init>", "(Lcom/ltwoo/estep/module/login/EmailLoginActivity;)V", "updateDrawState", "", "ds", "Landroid/text/TextPaint;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class NoUnderlineSpan extends UnderlineSpan {
    final EmailLoginActivity this$0;
    
    public void updateDrawState(TextPaint param1TextPaint) {
      Intrinsics.checkNotNullParameter(param1TextPaint, "ds");
      param1TextPaint.setColor(Color.parseColor("#5FA7FA"));
      param1TextPaint.setUnderlineText(false);
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/login/EmailLoginActivity$sendCode$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class EmailLoginActivity$sendCode$1 extends RxSubscriber<BaseBean> {
    final String $account;
    
    final EmailLoginActivity this$0;
    
    EmailLoginActivity$sendCode$1(String param1String) {
      super((Context)param1EmailLoginActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        Context context;
        EmailLoginActivity emailLoginActivity = EmailLoginActivity.this;
        String str = this.$account;
        int i = param1BaseBean.code;
        if (i != 200) {
          Context context1;
          String str1;
          if (i != 202) {
            context1 = (Context)emailLoginActivity;
            str1 = emailLoginActivity.getString(R.string.fail);
            Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
            ExtensionsKt.showToast(context1, str1);
          } else {
            context = (Context)str1;
            String str2 = ((BaseBean)context1).msg;
            Intrinsics.checkNotNullExpressionValue(str2, "msg");
            ExtensionsKt.showToast(context, str2);
          } 
        } else {
          Context context1 = context;
          String str1 = context.getString(R.string.send_success);
          Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
          ExtensionsKt.showToast(context1, str1);
          context.startActivity((new Intent(context1, InputVerifyActivity.class)).putExtra("type", "email").putExtra("email", str));
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\t\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/login/EmailLoginActivity$startTimer$1", "Landroid/os/CountDownTimer;", "onTick", "", "millisUntilFinished", "", "onFinish", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class EmailLoginActivity$startTimer$1 extends CountDownTimer {
    final EmailLoginActivity this$0;
    
    EmailLoginActivity$startTimer$1(EmailLoginActivity param1EmailLoginActivity) {
      super(param1Long, 1000L);
    }
    
    public void onFinish() {
      EmailLoginActivity.this.enableLogin();
    }
    
    public void onTick(long param1Long) {
      TextView textView = (EmailLoginActivity.access$getBinding(EmailLoginActivity.this)).btnLogin;
      param1Long /= 1000L;
      textView.setText(param1Long + " s");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\login\EmailLoginActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */