package com.ltwoo.estep.module.mine.setting;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.aigestudio.wheelpicker.WheelPicker;
import com.blankj.utilcode.util.ActivityUtils;
import com.blankj.utilcode.util.AdaptScreenUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.hjq.language.MultiLanguages;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.interfaces.DialogLifecycleCallback;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.ActSettingBinding;
import com.ltwoo.estep.databinding.ItemMenuBinding;
import com.ltwoo.estep.module.login.GuideActivity;
import com.ltwoo.estep.module.main.MainActivity;
import com.ltwoo.estep.module.mine.MenuBean;
import com.ltwoo.estep.module.mine.feedback.FeedbackActivity;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.tencent.mmkv.MMKV;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\006\030\0002\b\022\004\022\0020\0020\001:\001\013B\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\b\020\007\032\0020\006H\002J\b\020\b\032\0020\006H\026J\b\020\t\032\0020\006H\026J\b\020\n\032\0020\006H\002¨\006\f"}, d2 = {"Lcom/ltwoo/estep/module/mine/setting/SettingActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActSettingBinding;", "<init>", "()V", "initData", "", "cancelAccount", "initView", "initListener", "userLogout", "MenuAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class SettingActivity extends BaseBindingActivity<ActSettingBinding> {
  private final void cancelAccount() {
    RetrofitManager.INSTANCE.getService().userCancellation(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new SettingActivity$cancelAccount$1());
  }
  
  private static final void initListener$lambda$0(SettingActivity paramSettingActivity, View paramView) {
    paramSettingActivity.finish();
  }
  
  private static final void initListener$lambda$1(SettingActivity paramSettingActivity, View paramView) {
    CustomDialog.build().setMaskColor(paramSettingActivity.getColor(R.color.dialogMaskColor)).setCustomView(new SettingActivity$initListener$2$1(R.layout.dialog_menu)).setDialogLifecycleCallback(new SettingActivity$initListener$2$2()).setAlignBaseViewGravity((View)((ActSettingBinding)paramSettingActivity.getBinding()).tvLang, 80).setBaseViewMarginTop(AdaptScreenUtils.pt2Px(8.0F)).show();
  }
  
  private static final void initListener$lambda$2(SettingActivity paramSettingActivity, View paramView) {
    CustomDialog.build().setMaskColor(paramSettingActivity.getColor(R.color.dialogMaskColor)).setCustomView(new SettingActivity$initListener$3$1(R.layout.dialog_tip)).show();
  }
  
  private final void userLogout() {
    RetrofitManager.INSTANCE.getService().userLogout(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new SettingActivity$userLogout$1());
  }
  
  public void initData() {
    ((ActSettingBinding)getBinding()).include.tvTitle.setText(getString(R.string.menu_setting));
    ((ActSettingBinding)getBinding()).rvSetting.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager((Context)this));
    ((ActSettingBinding)getBinding()).rvSetting.setAdapter((RecyclerView.Adapter)new MenuAdapter(CollectionsKt.arrayListOf((Object[])new MenuBean[] { new MenuBean(2, 0, getString(R.string.cancel_account)), new MenuBean(4, 0, getString(R.string.reset_password)) })));
  }
  
  public void initListener() {
    ((ActSettingBinding)getBinding()).include.ivBack.setOnClickListener(new SettingActivity$$ExternalSyntheticLambda0(this));
    ((ActSettingBinding)getBinding()).llLang.setOnClickListener(new SettingActivity$$ExternalSyntheticLambda1(this));
    ((ActSettingBinding)getBinding()).llLogout.setOnClickListener(new SettingActivity$$ExternalSyntheticLambda2(this));
  }
  
  public void initView() {
    String str = MMKV.mmkvWithID("language").getString("SP_LANGUAGE", MultiLanguages.getSystemLanguage().getLanguage());
    if (str != null) {
      int i = str.hashCode();
      if (i != 3241) {
        if (i != 3246) {
          if (i != 3428) {
            if (i == 3886 && str.equals("zh")) {
              str = MMKV.mmkvWithID("language").getString("SP_COUNTRY", MultiLanguages.getSystemLanguage().getCountry());
              if (str != null && str.hashCode() == 2155 && str.equals("CN")) {
                ((ActSettingBinding)getBinding()).tvLang.setText("Simplified Chinese");
              } else {
                ((ActSettingBinding)getBinding()).tvLang.setText("English");
              } 
            } 
          } else if (str.equals("ko")) {
            ((ActSettingBinding)getBinding()).tvLang.setText("한국어");
          } 
        } else if (str.equals("es")) {
          ((ActSettingBinding)getBinding()).tvLang.setText("Español");
        } 
      } else if (str.equals("en")) {
        ((ActSettingBinding)getBinding()).tvLang.setText("English");
      } 
    } 
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/mine/setting/SettingActivity$MenuAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/mine/MenuBean;", "Lcom/ltwoo/estep/module/mine/setting/SettingActivity$MenuAdapter$VH;", "Lcom/ltwoo/estep/module/mine/setting/SettingActivity;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/mine/setting/SettingActivity;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class MenuAdapter extends BaseQuickAdapter<MenuBean, MenuAdapter.VH> {
    final SettingActivity this$0;
    
    public MenuAdapter(List<MenuBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(MenuBean param1MenuBean, SettingActivity param1SettingActivity, ItemMenuBinding param1ItemMenuBinding, View param1View) {
      int i = param1MenuBean.getType();
      if (i != 2) {
        if (i != 3) {
          if (i == 4)
            ExtensionsKt.startActivity((Context)param1SettingActivity, ResetPasswordActivity.class); 
        } else {
          ExtensionsKt.startActivity((Context)param1SettingActivity, FeedbackActivity.class);
        } 
      } else {
        CustomDialog.build().setMaskColor(param1SettingActivity.getColor(R.color.dialogMaskColor)).setCustomView(new SettingActivity$MenuAdapter$onBindViewHolder$1$1(R.layout.dialog_tip)).setAlignBaseViewGravity((View)param1ItemMenuBinding.menuTitle, 80).setBaseViewMarginTop(AdaptScreenUtils.pt2Px(8.0F)).show();
      } 
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, MenuBean param1MenuBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemMenuBinding itemMenuBinding = param1VH.getBinding();
      TextView textView = itemMenuBinding.menuTitle;
      Intrinsics.checkNotNull(param1MenuBean);
      textView.setText(param1MenuBean.getTitle());
      itemMenuBinding.menuIcon.setVisibility(8);
      param1VH.itemView.setOnClickListener(new SettingActivity$MenuAdapter$$ExternalSyntheticLambda0(param1MenuBean, SettingActivity.this, itemMenuBinding));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/setting/SettingActivity$MenuAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/setting/SettingActivity$MenuAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMenuBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemMenuBinding binding;
      
      final SettingActivity.MenuAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemMenuBinding param2ItemMenuBinding) {
        super((View)param2ItemMenuBinding.getRoot());
        this.binding = param2ItemMenuBinding;
      }
      
      public final ItemMenuBinding getBinding() {
        return this.binding;
      }
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/mine/setting/SettingActivity$MenuAdapter$onBindViewHolder$1$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class SettingActivity$MenuAdapter$onBindViewHolder$1$1 extends OnBindView<CustomDialog> {
      final SettingActivity this$0;
      
      SettingActivity$MenuAdapter$onBindViewHolder$1$1(int param2Int) {
        super(param2Int);
      }
      
      private static final void onBind$lambda$2$lambda$0(CustomDialog param2CustomDialog, View param2View) {
        Intrinsics.checkNotNull(param2CustomDialog);
        param2CustomDialog.dismiss();
      }
      
      private static final void onBind$lambda$2$lambda$1(CustomDialog param2CustomDialog, SettingActivity param2SettingActivity, View param2View) {
        Intrinsics.checkNotNull(param2CustomDialog);
        param2CustomDialog.dismiss();
        param2SettingActivity.cancelAccount();
      }
      
      public void onBind(CustomDialog param2CustomDialog, View param2View) {
        Intrinsics.checkNotNull(param2View);
        SettingActivity settingActivity = SettingActivity.this;
        ((ImageView)param2View.findViewById(R.id.iv_cancel)).setOnClickListener(new SettingActivity$MenuAdapter$onBindViewHolder$1$1$$ExternalSyntheticLambda0(param2CustomDialog));
        ((ImageView)param2View.findViewById(R.id.iv_confirm)).setOnClickListener(new SettingActivity$MenuAdapter$onBindViewHolder$1$1$$ExternalSyntheticLambda1(param2CustomDialog, settingActivity));
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/setting/SettingActivity$MenuAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/setting/SettingActivity$MenuAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMenuBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemMenuBinding binding;
    
    final SettingActivity.MenuAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemMenuBinding param1ItemMenuBinding) {
      super((View)param1ItemMenuBinding.getRoot());
      this.binding = param1ItemMenuBinding;
    }
    
    public final ItemMenuBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/mine/setting/SettingActivity$MenuAdapter$onBindViewHolder$1$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class SettingActivity$MenuAdapter$onBindViewHolder$1$1 extends OnBindView<CustomDialog> {
    final SettingActivity this$0;
    
    SettingActivity$MenuAdapter$onBindViewHolder$1$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, SettingActivity param1SettingActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1SettingActivity.cancelAccount();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      SettingActivity settingActivity = SettingActivity.this;
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new SettingActivity$MenuAdapter$onBindViewHolder$1$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new SettingActivity$MenuAdapter$onBindViewHolder$1$1$$ExternalSyntheticLambda1(param1CustomDialog, settingActivity));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/setting/SettingActivity$cancelAccount$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class SettingActivity$cancelAccount$1 extends RxSubscriber<BaseBean> {
    final SettingActivity this$0;
    
    SettingActivity$cancelAccount$1() {
      super((Context)param1SettingActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        String str;
        SettingActivity settingActivity = SettingActivity.this;
        if (param1BaseBean.code == 200) {
          Context context = (Context)settingActivity;
          str = settingActivity.getString(R.string.success);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context, str);
          MMKV.defaultMMKV().clearAll();
          ActivityUtils.finishAllActivities();
          ExtensionsKt.startActivity(context, GuideActivity.class);
        } else {
          Context context = (Context)str;
          str = str.getString(R.string.fail);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context, str);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class SettingActivity$initListener$2$1 extends OnBindView<CustomDialog> {
    final SettingActivity this$0;
    
    SettingActivity$initListener$2$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(WheelPicker param1WheelPicker, SettingActivity param1SettingActivity, View param1View) {
      param1WheelPicker = param1WheelPicker.getData().get(param1WheelPicker.getCurrentItemPosition());
      if (Intrinsics.areEqual(param1WheelPicker, "Simplified Chinese")) {
        ExtensionsKt.changeLanguage((Context)param1SettingActivity, "zh", "CN");
      } else if (Intrinsics.areEqual(param1WheelPicker, "English")) {
        ExtensionsKt.changeLanguage((Context)param1SettingActivity, "en", "US");
      } else if (Intrinsics.areEqual(param1WheelPicker, "Español")) {
        ExtensionsKt.changeLanguage((Context)param1SettingActivity, "es", "ES");
      } else if (Intrinsics.areEqual(param1WheelPicker, "한국어")) {
        ExtensionsKt.changeLanguage((Context)param1SettingActivity, "ko", "KR");
      } 
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      SettingActivity settingActivity = SettingActivity.this;
      WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
      wheelPicker.setData(CollectionsKt.arrayListOf((Object[])new String[] { "Simplified Chinese", "English", "Español", "한국어" }));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new SettingActivity$initListener$2$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.menu_title)).setText(settingActivity.getString(R.string.menu_language));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new SettingActivity$initListener$2$1$$ExternalSyntheticLambda1(wheelPicker, settingActivity));
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/mine/setting/SettingActivity$initListener$2$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onShow", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class SettingActivity$initListener$2$2 extends DialogLifecycleCallback<CustomDialog> {
    final SettingActivity this$0;
    
    private static final void onShow$lambda$1(CustomDialog param1CustomDialog, SettingActivity param1SettingActivity) {
      Intrinsics.checkNotNull(param1CustomDialog);
      WheelPicker wheelPicker = (WheelPicker)param1CustomDialog.getCustomView().findViewById(R.id.wp_menu);
      List list = wheelPicker.getData();
      Intrinsics.checkNotNullExpressionValue(list, "getData(...)");
      Iterator<Object> iterator = list.iterator();
      for (byte b = 0; iterator.hasNext(); b++) {
        String str2 = (String)iterator.next();
        if (b)
          CollectionsKt.throwIndexOverflow(); 
        String str1 = (SettingActivity.access$getBinding(param1SettingActivity)).tvLang.getText().toString();
        Intrinsics.checkNotNull(str2, "null cannot be cast to non-null type kotlin.String");
        if (Intrinsics.areEqual(str1, str2))
          wheelPicker.setSelectedItemPosition(b); 
      } 
    }
    
    public void onShow(CustomDialog param1CustomDialog) {
      super.onShow((BaseDialog)param1CustomDialog);
      ThreadUtils.runOnUiThreadDelayed(new SettingActivity$initListener$2$2$$ExternalSyntheticLambda0(param1CustomDialog, SettingActivity.this), 200L);
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/mine/setting/SettingActivity$initListener$3$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class SettingActivity$initListener$3$1 extends OnBindView<CustomDialog> {
    final SettingActivity this$0;
    
    SettingActivity$initListener$3$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, SettingActivity param1SettingActivity, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1SettingActivity.userLogout();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      SettingActivity settingActivity = SettingActivity.this;
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new SettingActivity$initListener$3$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(settingActivity.getString(R.string.logout_hint));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new SettingActivity$initListener$3$1$$ExternalSyntheticLambda1(param1CustomDialog, settingActivity));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/setting/SettingActivity$userLogout$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class SettingActivity$userLogout$1 extends RxSubscriber<BaseBean> {
    final SettingActivity this$0;
    
    SettingActivity$userLogout$1() {
      super((Context)param1SettingActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        SettingActivity settingActivity = SettingActivity.this;
        if (param1BaseBean.code == 200) {
          MMKV.defaultMMKV().clearAll();
          MMKV.mmkvWithID("term").encode("agree_term", false);
          ActivityUtils.finishAllActivities();
          ExtensionsKt.startActivity((Context)settingActivity, MainActivity.class);
        } else {
          Context context = (Context)settingActivity;
          String str = settingActivity.getString(R.string.fail);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context, str);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\setting\SettingActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */