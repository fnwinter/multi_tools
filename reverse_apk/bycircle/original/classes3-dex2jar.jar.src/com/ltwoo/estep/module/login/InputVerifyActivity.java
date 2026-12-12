package com.ltwoo.estep.module.login;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.CountDownTimer;
import android.util.Base64;
import android.view.View;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import com.blankj.utilcode.util.ActivityUtils;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.KeyboardUtils;
import com.bumptech.glide.Glide;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActInputVertifyBinding;
import com.ltwoo.estep.module.main.MainActivity;
import com.ltwoo.estep.module.mine.setting.SentObtainBean;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.utils.RxTimerUtil;
import com.tencent.mmkv.MMKV;
import com.wynsbin.vciv.VerificationCodeInputView;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.HashMap;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;

@Metadata(d1 = {"\000>\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\016\n\002\b\016\n\002\020\013\n\002\b\004\n\002\020\b\n\002\b\005\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\020\t\n\002\b\020\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020!\032\0020\"H\026J\020\020#\032\0020\"2\006\020$\032\0020%H\002J\b\020&\032\0020\"H\026J\b\020'\032\0020\"H\026J\b\020(\032\0020\"H\002J\020\020)\032\0020\"2\006\020*\032\0020\006H\002J\020\020+\032\0020\"2\006\020,\032\0020\006H\002J\b\020-\032\0020\"H\002J\b\020.\032\0020\"H\002J\016\020/\032\0020\"2\006\0200\032\0020\006J\b\0201\032\0020\"H\002J\b\0202\032\0020\"H\003J\006\0203\032\0020\"J\b\0204\032\0020\"H\024R\032\020\005\032\0020\006X\016¢\006\016\n\000\032\004\b\007\020\b\"\004\b\t\020\nR\032\020\013\032\0020\006X\016¢\006\016\n\000\032\004\b\f\020\b\"\004\b\r\020\nR\032\020\016\032\0020\006X\016¢\006\016\n\000\032\004\b\017\020\b\"\004\b\020\020\nR\032\020\021\032\0020\006X\016¢\006\016\n\000\032\004\b\022\020\b\"\004\b\023\020\nR\032\020\024\032\0020\025X\016¢\006\016\n\000\032\004\b\024\020\026\"\004\b\027\020\030R\032\020\031\032\0020\032X\016¢\006\016\n\000\032\004\b\033\020\034\"\004\b\035\020\036R\020\020\037\032\004\030\0010 X\016¢\006\002\n\000¨\0065"}, d2 = {"Lcom/ltwoo/estep/module/login/InputVerifyActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;", "<init>", "()V", "mobile", "", "getMobile", "()Ljava/lang/String;", "setMobile", "(Ljava/lang/String;)V", "country", "getCountry", "setCountry", "email", "getEmail", "setEmail", "smsCode", "getSmsCode", "setSmsCode", "isMobileLogin", "", "()Z", "setMobileLogin", "(Z)V", "login_error_num", "", "getLogin_error_num", "()I", "setLogin_error_num", "(I)V", "timer", "Landroid/os/CountDownTimer;", "initData", "", "startTimer", "remainingTime", "", "initView", "initListener", "captcha", "showImgDialog", "base64Img", "sendSMS", "imgCode", "mobileLogin", "emailLogin", "loginErrorToast", "msg", "sendEmail", "smsTiming", "enableLogin", "onDestroy", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class InputVerifyActivity extends BaseBindingActivity<ActInputVertifyBinding> {
  private String country = "";
  
  private String email = "";
  
  private boolean isMobileLogin = true;
  
  private int login_error_num;
  
  private String mobile = "";
  
  private String smsCode = "";
  
  private CountDownTimer timer;
  
  private final void captcha() {
    HashMap<Object, Object> hashMap = new HashMap<>();
    hashMap.put("mobile", this.mobile);
    RetrofitManager.INSTANCE.getService().captcha(hashMap).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new InputVerifyActivity$captcha$1());
  }
  
  private final void emailLogin() {
    if (Intrinsics.areEqual(this.email, "")) {
      Context context = (Context)this;
      String str = getString(R.string.enter_your_email);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      return;
    } 
    if (Intrinsics.areEqual(this.smsCode, "")) {
      Context context = (Context)this;
      String str = getString(R.string.notify_code_null_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      return;
    } 
    HashMap<Object, Object> hashMap2 = new HashMap<>();
    HashMap<Object, Object> hashMap1 = hashMap2;
    hashMap1.put("account", this.email);
    hashMap1.put("type", "2");
    hashMap1.put("code", this.smsCode);
    RetrofitManager.INSTANCE.getService().login(hashMap2).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new InputVerifyActivity$emailLogin$1());
  }
  
  private static final void initListener$lambda$0(InputVerifyActivity paramInputVerifyActivity, View paramView) {
    paramInputVerifyActivity.finish();
  }
  
  private static final void initListener$lambda$1(InputVerifyActivity paramInputVerifyActivity, View paramView) {
    if (paramInputVerifyActivity.isMobileLogin) {
      paramInputVerifyActivity.captcha();
    } else {
      paramInputVerifyActivity.sendEmail();
    } 
  }
  
  private static final void initListener$lambda$2(InputVerifyActivity paramInputVerifyActivity, View paramView) {
    if (paramInputVerifyActivity.isMobileLogin) {
      paramInputVerifyActivity.mobileLogin();
    } else {
      paramInputVerifyActivity.emailLogin();
    } 
  }
  
  private final void mobileLogin() {
    if (Intrinsics.areEqual(this.mobile, "")) {
      Context context = (Context)this;
      String str = getString(R.string.account_null_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      return;
    } 
    if (Intrinsics.areEqual(this.smsCode, "")) {
      Context context = (Context)this;
      String str = getString(R.string.notify_code_null_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      return;
    } 
    HashMap<Object, Object> hashMap2 = new HashMap<>();
    HashMap<Object, Object> hashMap1 = hashMap2;
    hashMap1.put("account", this.mobile);
    hashMap1.put("type", "0");
    hashMap1.put("code", this.smsCode);
    RetrofitManager.INSTANCE.getService().login(hashMap2).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new InputVerifyActivity$mobileLogin$1());
  }
  
  private final void sendEmail() {
    Context context;
    String str = this.email;
    if (Intrinsics.areEqual(str, "")) {
      context = (Context)this;
      String str1 = getString(R.string.email_address_cannot_be_empty);
      Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
      ExtensionsKt.showToast(context, str1);
      return;
    } 
    if (!ExtensionsKt.isEmail((String)context)) {
      context = (Context)this;
      String str1 = getString(R.string.incorrect_email_format);
      Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
      ExtensionsKt.showToast(context, str1);
      return;
    } 
    HashMap<Object, Object> hashMap = new HashMap<>();
    hashMap.put("mail", context);
    RetrofitManager.INSTANCE.getService().sendMail(hashMap).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new InputVerifyActivity$sendEmail$1());
  }
  
  private final void sendSMS(String paramString) {
    Context context;
    if (Intrinsics.areEqual(this.mobile, "")) {
      context = (Context)this;
      String str = getString(R.string.account_null_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      return;
    } 
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    HashMap<Object, Object> hashMap2 = hashMap1;
    hashMap2.put("type", "2");
    hashMap2.put("mobile", this.mobile);
    hashMap2.put("country", this.country);
    hashMap2.put("imageCode", context);
    RetrofitManager.INSTANCE.getService().sendSMS(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new InputVerifyActivity$sendSMS$1());
  }
  
  private final void showImgDialog(String paramString) {
    CustomDialog.build().setMaskColor(getColor(R.color.dialogMaskColor)).setCustomView(new InputVerifyActivity$showImgDialog$1(this, R.layout.dialog_image_verification_input)).show();
  }
  
  private final void smsTiming() {
    Ref.IntRef intRef = new Ref.IntRef();
    intRef.element = 60;
    RxTimerUtil.interval(1000L, new InputVerifyActivity$$ExternalSyntheticLambda3(intRef, this));
  }
  
  private static final void smsTiming$lambda$3(Ref.IntRef paramIntRef, InputVerifyActivity paramInputVerifyActivity) {
    paramIntRef.element--;
    ((ActInputVertifyBinding)paramInputVerifyActivity.getBinding()).tvResend.setEnabled(false);
    TextView textView = ((ActInputVertifyBinding)paramInputVerifyActivity.getBinding()).tvResend;
    int i = paramIntRef.element;
    textView.setText(i + "s");
    if (paramIntRef.element == 0) {
      ((ActInputVertifyBinding)paramInputVerifyActivity.getBinding()).tvResend.setEnabled(true);
      ((ActInputVertifyBinding)paramInputVerifyActivity.getBinding()).tvResend.setText(paramInputVerifyActivity.getString(R.string.resend));
      RxTimerUtil.cancel();
    } 
  }
  
  private final void startTimer(long paramLong) {
    this.timer = (new InputVerifyActivity$startTimer$1(this)).start();
  }
  
  public final void enableLogin() {
    ((ActInputVertifyBinding)getBinding()).btnLogin.setEnabled(true);
    ((ActInputVertifyBinding)getBinding()).btnLogin.setText(getString(R.string.confirm));
    ((ActInputVertifyBinding)getBinding()).btnLogin.setBackgroundResource(R.drawable.btn_confirm_shape);
    this.login_error_num = 0;
    MMKV.mmkvWithID("error_login").encode("login_error_num", this.login_error_num);
  }
  
  public final String getCountry() {
    return this.country;
  }
  
  public final String getEmail() {
    return this.email;
  }
  
  public final int getLogin_error_num() {
    return this.login_error_num;
  }
  
  public final String getMobile() {
    return this.mobile;
  }
  
  public final String getSmsCode() {
    return this.smsCode;
  }
  
  public void initData() {
    boolean bool = Intrinsics.areEqual(getIntent().getStringExtra("type"), "mobile");
    this.isMobileLogin = bool;
    String str = "";
    if (bool) {
      String str2 = getIntent().getStringExtra("mobile");
      String str1 = str2;
      if (str2 == null)
        str1 = ""; 
      this.mobile = str1;
      str1 = getIntent().getStringExtra("country");
      if (str1 != null)
        str = str1; 
      this.country = str;
      TextView textView = ((ActInputVertifyBinding)getBinding()).textView24;
      CharSequence charSequence = ((ActInputVertifyBinding)getBinding()).textView24.getText();
      str1 = this.mobile;
      textView.setText(charSequence + str1);
    } else {
      String str1 = getIntent().getStringExtra("email");
      if (str1 != null)
        str = str1; 
      this.email = str;
      TextView textView = ((ActInputVertifyBinding)getBinding()).textView24;
      CharSequence charSequence = ((ActInputVertifyBinding)getBinding()).textView24.getText();
      str1 = this.email;
      textView.setText(charSequence + str1);
    } 
    smsTiming();
  }
  
  public void initListener() {
    ((ActInputVertifyBinding)getBinding()).include3.ivBack.setOnClickListener(new InputVerifyActivity$$ExternalSyntheticLambda0(this));
    ((ActInputVertifyBinding)getBinding()).tvResend.setOnClickListener(new InputVerifyActivity$$ExternalSyntheticLambda1(this));
    ClickUtils.applySingleDebouncing((View)((ActInputVertifyBinding)getBinding()).btnLogin, 1000L, new InputVerifyActivity$$ExternalSyntheticLambda2(this));
    ((ActInputVertifyBinding)getBinding()).mCodeView.setOnInputListener(new InputVerifyActivity$initListener$4());
  }
  
  public void initView() {
    this.login_error_num = MMKV.mmkvWithID("error_login").decodeInt("login_error_num", 0);
    long l = MMKV.mmkvWithID("error_login").decodeLong("login_error_last_time");
    if (ExtensionsKt.isTimeDifferenceGreaterThanFiveMinutes(l)) {
      ((ActInputVertifyBinding)getBinding()).btnLogin.setEnabled(true);
      ((ActInputVertifyBinding)getBinding()).btnLogin.setBackgroundResource(R.drawable.btn_confirm_shape);
    } else {
      ((ActInputVertifyBinding)getBinding()).btnLogin.setEnabled(false);
      ((ActInputVertifyBinding)getBinding()).btnLogin.setBackgroundResource(R.drawable.btn_grey_shape_solid);
      startTimer(l + 300000L - System.currentTimeMillis());
    } 
  }
  
  public final boolean isMobileLogin() {
    return this.isMobileLogin;
  }
  
  public final void loginErrorToast(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "msg");
    this.login_error_num++;
    MMKV.mmkvWithID("error_login").encode("login_error_num", this.login_error_num);
    if (this.login_error_num >= 5) {
      MMKV.mmkvWithID("error_login").encode("login_error_last_time", System.currentTimeMillis());
      Context context = (Context)this;
      paramString = getString(R.string.login_falied_many_times);
      Intrinsics.checkNotNullExpressionValue(paramString, "getString(...)");
      ExtensionsKt.showToast(context, paramString);
      startTimer(300000L);
      ((ActInputVertifyBinding)getBinding()).btnLogin.setEnabled(false);
      ((ActInputVertifyBinding)getBinding()).btnLogin.setBackgroundResource(R.drawable.btn_grey_shape_solid);
    } else {
      ExtensionsKt.showToast((Context)this, paramString);
    } 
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
  
  public final void setCountry(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    this.country = paramString;
  }
  
  public final void setEmail(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    this.email = paramString;
  }
  
  public final void setLogin_error_num(int paramInt) {
    this.login_error_num = paramInt;
  }
  
  public final void setMobile(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    this.mobile = paramString;
  }
  
  public final void setMobileLogin(boolean paramBoolean) {
    this.isMobileLogin = paramBoolean;
  }
  
  public final void setSmsCode(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    this.smsCode = paramString;
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/login/InputVerifyActivity$captcha$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class InputVerifyActivity$captcha$1 extends RxSubscriber<BaseBean> {
    final InputVerifyActivity this$0;
    
    InputVerifyActivity$captcha$1() {
      super((Context)param1InputVerifyActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        String str;
        Context context;
        InputVerifyActivity inputVerifyActivity = InputVerifyActivity.this;
        int i = param1BaseBean.code;
        if (i != 200) {
          Context context1;
          String str1;
          if (i != 202) {
            context1 = (Context)inputVerifyActivity;
            str1 = inputVerifyActivity.getString(R.string.fail);
            Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
            ExtensionsKt.showToast(context1, str1);
          } else {
            context = (Context)str1;
            str = ((BaseBean)context1).msg;
            Intrinsics.checkNotNullExpressionValue(str, "msg");
            ExtensionsKt.showToast(context, str);
          } 
        } else {
          context.showImgDialog(((BaseBean)str).data.toString());
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/login/InputVerifyActivity$emailLogin$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/login/LoginBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class InputVerifyActivity$emailLogin$1 extends RxSubscriber<LoginBean> {
    final InputVerifyActivity this$0;
    
    InputVerifyActivity$emailLogin$1() {
      super((Context)param1InputVerifyActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(LoginBean param1LoginBean) {
      if (param1LoginBean != null) {
        String str;
        InputVerifyActivity inputVerifyActivity = InputVerifyActivity.this;
        int i = param1LoginBean.code;
        if (i != 200) {
          if (i != 202) {
            str = inputVerifyActivity.getString(R.string.please_enter_correct_verification_code);
            Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
            inputVerifyActivity.loginErrorToast(str);
          } else {
            str = ((LoginBean)str).msg;
            Intrinsics.checkNotNullExpressionValue(str, "msg");
            inputVerifyActivity.loginErrorToast(str);
          } 
        } else {
          MMKV.mmkvWithID("term").encode("agree_term", true);
          if (((LoginBean)str).data.isPassword == 1) {
            inputVerifyActivity.startActivity((new Intent((Context)inputVerifyActivity, SetPasswordActivity.class)).putExtra("account", inputVerifyActivity.getEmail()).putExtra("data", ((LoginBean)str).data));
          } else {
            MMKV.defaultMMKV().putString("avatar", ((LoginBean)str).data.userImg);
            MMKV.defaultMMKV().putString("account", inputVerifyActivity.getEmail());
            MMKV.defaultMMKV().putString("nickName", ((LoginBean)str).data.nickName);
            MMKV.defaultMMKV().putString("login_code", ((LoginBean)str).data.loginCode);
            MMKV.defaultMMKV().putString("token", ((LoginBean)str).data.token);
            ActivityUtils.finishAllActivities();
            ExtensionsKt.startActivity((Context)inputVerifyActivity, MainActivity.class);
          } 
          inputVerifyActivity.finish();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/login/InputVerifyActivity$initListener$4", "Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;", "onComplete", "", "code", "", "onInput", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class InputVerifyActivity$initListener$4 implements VerificationCodeInputView.OnInputListener {
    final InputVerifyActivity this$0;
    
    public void onComplete(String param1String) {
      Intrinsics.checkNotNullParameter(param1String, "code");
      KeyboardUtils.hideSoftInput((Activity)InputVerifyActivity.this);
      InputVerifyActivity.this.setSmsCode(param1String);
    }
    
    public void onInput() {}
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/login/InputVerifyActivity$mobileLogin$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/login/LoginBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class InputVerifyActivity$mobileLogin$1 extends RxSubscriber<LoginBean> {
    final InputVerifyActivity this$0;
    
    InputVerifyActivity$mobileLogin$1() {
      super((Context)param1InputVerifyActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(LoginBean param1LoginBean) {
      if (param1LoginBean != null) {
        String str;
        InputVerifyActivity inputVerifyActivity = InputVerifyActivity.this;
        int i = param1LoginBean.code;
        if (i != 200) {
          if (i != 202) {
            str = inputVerifyActivity.getString(R.string.please_enter_correct_verification_code);
            Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
            inputVerifyActivity.loginErrorToast(str);
          } else {
            str = ((LoginBean)str).msg;
            Intrinsics.checkNotNullExpressionValue(str, "msg");
            inputVerifyActivity.loginErrorToast(str);
          } 
        } else {
          MMKV.mmkvWithID("term").encode("agree_term", true);
          if (((LoginBean)str).data.isPassword == 1) {
            inputVerifyActivity.startActivity((new Intent((Context)inputVerifyActivity, SetPasswordActivity.class)).putExtra("account", inputVerifyActivity.getMobile()).putExtra("data", ((LoginBean)str).data));
          } else {
            MMKV.defaultMMKV().putString("avatar", ((LoginBean)str).data.userImg);
            MMKV.defaultMMKV().putString("account", inputVerifyActivity.getMobile());
            MMKV.defaultMMKV().putString("nickName", ((LoginBean)str).data.nickName);
            MMKV.defaultMMKV().putString("login_code", ((LoginBean)str).data.loginCode);
            MMKV.defaultMMKV().putString("token", ((LoginBean)str).data.token);
            ActivityUtils.finishAllActivities();
            ExtensionsKt.startActivity((Context)inputVerifyActivity, MainActivity.class);
          } 
          inputVerifyActivity.finish();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/login/InputVerifyActivity$sendEmail$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class InputVerifyActivity$sendEmail$1 extends RxSubscriber<BaseBean> {
    final InputVerifyActivity this$0;
    
    InputVerifyActivity$sendEmail$1() {
      super((Context)param1InputVerifyActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        Context context;
        InputVerifyActivity inputVerifyActivity = InputVerifyActivity.this;
        int i = param1BaseBean.code;
        if (i != 200) {
          Context context1;
          String str;
          if (i != 202) {
            context1 = (Context)inputVerifyActivity;
            str = inputVerifyActivity.getString(R.string.fail);
            Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
            ExtensionsKt.showToast(context1, str);
          } else {
            context = (Context)str;
            String str1 = ((BaseBean)context1).msg;
            Intrinsics.checkNotNullExpressionValue(str1, "msg");
            ExtensionsKt.showToast(context, str1);
          } 
        } else {
          Context context1 = context;
          String str = context.getString(R.string.send_success);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context1, str);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/login/InputVerifyActivity$sendSMS$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class InputVerifyActivity$sendSMS$1 extends RxSubscriber<SentObtainBean> {
    final InputVerifyActivity this$0;
    
    InputVerifyActivity$sendSMS$1() {
      super((Context)param1InputVerifyActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(SentObtainBean param1SentObtainBean) {
      if (param1SentObtainBean != null) {
        Context context;
        InputVerifyActivity inputVerifyActivity = InputVerifyActivity.this;
        int i = param1SentObtainBean.code;
        if (i != 200) {
          Context context1;
          String str;
          if (i != 202) {
            context1 = (Context)inputVerifyActivity;
            str = inputVerifyActivity.getString(R.string.fail);
            Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
            ExtensionsKt.showToast(context1, str);
          } else {
            context = (Context)str;
            String str1 = ((SentObtainBean)context1).msg;
            Intrinsics.checkNotNullExpressionValue(str1, "msg");
            ExtensionsKt.showToast(context, str1);
          } 
        } else {
          Context context1 = context;
          String str = context.getString(R.string.send_success);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context1, str);
          context.smsTiming();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/login/InputVerifyActivity$showImgDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class InputVerifyActivity$showImgDialog$1 extends OnBindView<CustomDialog> {
    final String $base64Img;
    
    final InputVerifyActivity this$0;
    
    InputVerifyActivity$showImgDialog$1(InputVerifyActivity param1InputVerifyActivity, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(EditText param1EditText, InputVerifyActivity param1InputVerifyActivity, CustomDialog param1CustomDialog, View param1View) {
      Context context;
      String str;
      if (param1EditText.getText().toString().length() == 0) {
        context = (Context)param1InputVerifyActivity;
        str = param1InputVerifyActivity.getString(R.string.please_enter_the_verification_code);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToast(context, str);
        return;
      } 
      str.sendSMS(context.getText().toString());
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      String str = this.$base64Img;
      InputVerifyActivity inputVerifyActivity = InputVerifyActivity.this;
      ImageView imageView = (ImageView)param1View.findViewById(R.id.iv_code);
      byte[] arrayOfByte = Base64.decode(str, 0);
      Intrinsics.checkNotNullExpressionValue(arrayOfByte, "decode(...)");
      Bitmap bitmap = BitmapFactory.decodeByteArray(arrayOfByte, 0, arrayOfByte.length);
      Glide.with((FragmentActivity)inputVerifyActivity).load(bitmap).into(imageView);
      EditText editText = (EditText)param1View.findViewById(R.id.et_content);
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new InputVerifyActivity$showImgDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new InputVerifyActivity$showImgDialog$1$$ExternalSyntheticLambda1(editText, inputVerifyActivity, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\031\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\t\n\002\b\002*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J\b\020\006\032\0020\003H\026¨\006\007"}, d2 = {"com/ltwoo/estep/module/login/InputVerifyActivity$startTimer$1", "Landroid/os/CountDownTimer;", "onTick", "", "millisUntilFinished", "", "onFinish", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class InputVerifyActivity$startTimer$1 extends CountDownTimer {
    final InputVerifyActivity this$0;
    
    InputVerifyActivity$startTimer$1(InputVerifyActivity param1InputVerifyActivity) {
      super(param1Long, 1000L);
    }
    
    public void onFinish() {
      InputVerifyActivity.this.enableLogin();
    }
    
    public void onTick(long param1Long) {
      TextView textView = (InputVerifyActivity.access$getBinding(InputVerifyActivity.this)).btnLogin;
      param1Long /= 1000L;
      textView.setText(param1Long + " s");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\login\InputVerifyActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */