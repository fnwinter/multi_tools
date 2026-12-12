package com.ltwoo.estep.module.mine.info;

import android.app.Activity;
import android.content.Context;
import android.net.Uri;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.PickVisualMediaRequest;
import androidx.activity.result.PickVisualMediaRequestKt;
import androidx.activity.result.contract.ActivityResultContract;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.fragment.app.FragmentActivity;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.aigestudio.wheelpicker.WheelPicker;
import com.blankj.utilcode.util.KeyboardUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestBuilder;
import com.bumptech.glide.RequestManager;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.interfaces.DialogLifecycleCallback;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.base.UploadBean;
import com.ltwoo.estep.databinding.ActMyInfoBinding;
import com.ltwoo.estep.databinding.ItemMenuBinding;
import com.ltwoo.estep.module.mine.MenuBean;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.utils.UploadUtils;
import com.ltwoo.estep.utils.UriToFileConverter;
import com.tencent.mmkv.MMKV;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.io.File;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000V\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\020\016\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\002\n\000\n\002\020\013\n\000\n\002\030\002\n\002\b\007\n\002\020\b\n\000\n\002\020 \n\002\b\002\030\0002\b\022\004\022\0020\0020\001:\001!B\007¢\006\004\b\003\020\004J\b\020\021\032\0020\022H\026J\020\020\023\032\0020\0242\006\020\025\032\0020\026H\026J\b\020\027\032\0020\022H\026J\006\020\030\032\0020\022J\006\020\031\032\0020\022J\b\020\032\032\0020\022H\026J\b\020\033\032\0020\022H\002J\036\020\034\032\0020\0222\006\020\035\032\0020\0362\f\020\037\032\b\022\004\022\0020\b0 H\026R\020\020\005\032\004\030\0010\006X\016¢\006\002\n\000R\016\020\007\032\0020\bX\016¢\006\002\n\000R\022\020\t\032\0060\nR\0020\000X.¢\006\002\n\000R\016\020\013\032\0020\fX.¢\006\002\n\000R\034\020\r\032\020\022\f\022\n \020*\004\030\0010\0170\0170\016X\004¢\006\002\n\000¨\006\""}, d2 = {"Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActMyInfoBinding;", "<init>", "()V", "avatarFile", "Ljava/io/File;", "headImg", "", "mAdapter", "Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;", "mManager", "Landroid/view/inputmethod/InputMethodManager;", "pickMedia", "Landroidx/activity/result/ActivityResultLauncher;", "Landroidx/activity/result/PickVisualMediaRequest;", "kotlin.jvm.PlatformType", "initData", "", "onTouchEvent", "", "event", "Landroid/view/MotionEvent;", "initView", "getInfo", "saveInfo", "initListener", "openAlbum", "onPermissionsGranted", "requestCode", "", "perms", "", "ProfileAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class MyInfoActivity extends BaseBindingActivity<ActMyInfoBinding> {
  private File avatarFile;
  
  private String headImg = "";
  
  private ProfileAdapter mAdapter;
  
  private InputMethodManager mManager;
  
  private final ActivityResultLauncher<PickVisualMediaRequest> pickMedia;
  
  public MyInfoActivity() {
    ActivityResultLauncher<PickVisualMediaRequest> activityResultLauncher = registerForActivityResult((ActivityResultContract)new ActivityResultContracts.PickVisualMedia(), new MyInfoActivity$$ExternalSyntheticLambda6(this));
    Intrinsics.checkNotNullExpressionValue(activityResultLauncher, "registerForActivityResult(...)");
    this.pickMedia = activityResultLauncher;
  }
  
  private static final void initListener$lambda$4(MyInfoActivity paramMyInfoActivity, View paramView) {
    paramMyInfoActivity.finish();
  }
  
  private static final void initListener$lambda$5(MyInfoActivity paramMyInfoActivity, View paramView) {
    paramMyInfoActivity.saveInfo();
  }
  
  private static final void initListener$lambda$6(MyInfoActivity paramMyInfoActivity, View paramView) {
    paramMyInfoActivity.openAlbum();
  }
  
  private final void openAlbum() {
    this.pickMedia.launch(PickVisualMediaRequestKt.PickVisualMediaRequest((ActivityResultContracts.PickVisualMedia.VisualMediaType)ActivityResultContracts.PickVisualMedia.ImageOnly.INSTANCE));
  }
  
  private static final void pickMedia$lambda$3(MyInfoActivity paramMyInfoActivity, Uri paramUri) {
    if (paramUri != null) {
      File file = UriToFileConverter.INSTANCE.uriToFile((Context)paramMyInfoActivity, paramUri);
      paramMyInfoActivity.avatarFile = file;
      ExtensionsKt.compressImage(file, new MyInfoActivity$$ExternalSyntheticLambda0(paramMyInfoActivity), new MyInfoActivity$$ExternalSyntheticLambda1());
    } else {
      Context context = (Context)paramMyInfoActivity;
      String str = paramMyInfoActivity.getString(R.string.cancel);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
    } 
  }
  
  private static final Unit pickMedia$lambda$3$lambda$1(MyInfoActivity paramMyInfoActivity, File paramFile) {
    Intrinsics.checkNotNullParameter(paramFile, "compressFile");
    paramMyInfoActivity.avatarFile = paramFile;
    UploadUtils uploadUtils = UploadUtils.INSTANCE;
    Context context = (Context)paramMyInfoActivity;
    File file = paramMyInfoActivity.avatarFile;
    Intrinsics.checkNotNull(file);
    uploadUtils.uploadFile(context, file, "1", new MyInfoActivity$$ExternalSyntheticLambda5(paramMyInfoActivity));
    return Unit.INSTANCE;
  }
  
  private static final Unit pickMedia$lambda$3$lambda$1$lambda$0(MyInfoActivity paramMyInfoActivity, UploadBean paramUploadBean) {
    Intrinsics.checkNotNullParameter(paramUploadBean, "result");
    if (paramUploadBean.code == 200) {
      Context context = (Context)paramMyInfoActivity;
      String str = paramMyInfoActivity.getString(R.string.bike_head_img_upload_success);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      paramMyInfoActivity.headImg = paramUploadBean.data.picUrl;
      Glide.with((FragmentActivity)paramMyInfoActivity).load(ExtensionsKt.getNetImg(paramMyInfoActivity.headImg)).into(((ActMyInfoBinding)paramMyInfoActivity.getBinding()).ivHead);
    } else {
      Context context = (Context)paramMyInfoActivity;
      String str = paramMyInfoActivity.getString(R.string.fail);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
    } 
    return Unit.INSTANCE;
  }
  
  private static final Unit pickMedia$lambda$3$lambda$2(Throwable paramThrowable) {
    Intrinsics.checkNotNullParameter(paramThrowable, "e");
    String str = paramThrowable.getMessage();
    Log.e("MyInfoActivity", "Image compression failed: " + str);
    return Unit.INSTANCE;
  }
  
  public final void getInfo() {
    RetrofitManager.INSTANCE.getService().getUserInfo(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new MyInfoActivity$getInfo$1());
  }
  
  public void initData() {
    Object object = getSystemService("input_method");
    Intrinsics.checkNotNull(object, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
    this.mManager = (InputMethodManager)object;
    ((ActMyInfoBinding)getBinding()).include.tvTitle.setText(getString(R.string.menu_my_info));
    ((ActMyInfoBinding)getBinding()).rvProfile.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager((Context)this));
    this.mAdapter = new ProfileAdapter(CollectionsKt.arrayListOf((Object[])new MenuBean[] { new MenuBean(getString(R.string.sex), 1) }));
    RecyclerView recyclerView = ((ActMyInfoBinding)getBinding()).rvProfile;
    ProfileAdapter profileAdapter = this.mAdapter;
    object = profileAdapter;
    if (profileAdapter == null) {
      Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
      object = null;
    } 
    recyclerView.setAdapter((RecyclerView.Adapter)object);
  }
  
  public void initListener() {
    ((ActMyInfoBinding)getBinding()).include.ivBack.setOnClickListener(new MyInfoActivity$$ExternalSyntheticLambda2(this));
    ((ActMyInfoBinding)getBinding()).tvSave.setOnClickListener(new MyInfoActivity$$ExternalSyntheticLambda3(this));
    ((ActMyInfoBinding)getBinding()).ivHead.setOnClickListener(new MyInfoActivity$$ExternalSyntheticLambda4(this));
  }
  
  public void initView() {
    getInfo();
  }
  
  public void onPermissionsGranted(int paramInt, List<String> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "perms");
    openAlbum();
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    Intrinsics.checkNotNullParameter(paramMotionEvent, "event");
    if (paramMotionEvent.getAction() == 0 && getCurrentFocus() != null) {
      View view = getCurrentFocus();
      Intrinsics.checkNotNull(view);
      if (view.getWindowToken() != null) {
        InputMethodManager inputMethodManager2 = this.mManager;
        InputMethodManager inputMethodManager1 = inputMethodManager2;
        if (inputMethodManager2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("mManager");
          inputMethodManager1 = null;
        } 
        View view1 = getCurrentFocus();
        Intrinsics.checkNotNull(view1);
        inputMethodManager1.hideSoftInputFromWindow(view1.getWindowToken(), 2);
      } 
    } 
    return super.onTouchEvent(paramMotionEvent);
  }
  
  public final void saveInfo() {
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    String str2 = String.valueOf(((ActMyInfoBinding)getBinding()).etNickname.getText());
    if (Intrinsics.areEqual(str2, "")) {
      Context context = (Context)this;
      String str = getString(R.string.nickname_not_null);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      return;
    } 
    HashMap<Object, Object> hashMap2 = hashMap1;
    hashMap2.put("nickName", str2);
    hashMap2.put("userImg", this.headImg);
    ProfileAdapter profileAdapter2 = this.mAdapter;
    ProfileAdapter profileAdapter1 = profileAdapter2;
    if (profileAdapter2 == null) {
      Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
      profileAdapter1 = null;
    } 
    String str1 = ((MenuBean)profileAdapter1.getItems().get(0)).getValue();
    if (Intrinsics.areEqual(str1, getString(R.string.man))) {
      hashMap2.put("sex", "1");
    } else if (Intrinsics.areEqual(str1, getString(R.string.woman))) {
      hashMap2.put("sex", "2");
    } else if (Intrinsics.areEqual(str1, getString(R.string.secrecy))) {
      hashMap2.put("sex", "3");
    } 
    RetrofitManager.INSTANCE.getService().updateUserInfo(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new MyInfoActivity$saveInfo$1(str2));
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/mine/MenuBean;", "Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$VH;", "Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class ProfileAdapter extends BaseQuickAdapter<MenuBean, ProfileAdapter.VH> {
    final MyInfoActivity this$0;
    
    public ProfileAdapter(List<MenuBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(MyInfoActivity param1MyInfoActivity, MenuBean param1MenuBean, ProfileAdapter param1ProfileAdapter, View param1View) {
      KeyboardUtils.hideSoftInput((Activity)param1MyInfoActivity);
      if (param1MenuBean.getType() == 1)
        CustomDialog.build().setMaskColor(param1MyInfoActivity.getColor(R.color.dialogMaskColor)).setCustomView(new MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1(param1MenuBean, param1ProfileAdapter, R.layout.dialog_menu)).setDialogLifecycleCallback(new MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2()).show(); 
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, MenuBean param1MenuBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemMenuBinding itemMenuBinding = param1VH.getBinding();
      itemMenuBinding.menuIcon.setVisibility(8);
      TextView textView = itemMenuBinding.menuTitle;
      Intrinsics.checkNotNull(param1MenuBean);
      textView.setText(param1MenuBean.getTitle());
      itemMenuBinding.menuValue.setText(param1MenuBean.getValue());
      param1VH.itemView.setOnClickListener(new MyInfoActivity$ProfileAdapter$$ExternalSyntheticLambda0(MyInfoActivity.this, param1MenuBean, this));
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMenuBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemMenuBinding binding;
      
      final MyInfoActivity.ProfileAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemMenuBinding param2ItemMenuBinding) {
        super((View)param2ItemMenuBinding.getRoot());
        this.binding = param2ItemMenuBinding;
      }
      
      public final ItemMenuBinding getBinding() {
        return this.binding;
      }
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1 extends OnBindView<CustomDialog> {
      final MenuBean $item;
      
      final MyInfoActivity this$0;
      
      final MyInfoActivity.ProfileAdapter this$1;
      
      MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1(MenuBean param2MenuBean, MyInfoActivity.ProfileAdapter param2ProfileAdapter, int param2Int) {
        super(param2Int);
      }
      
      private static final void onBind$lambda$2$lambda$0(CustomDialog param2CustomDialog, View param2View) {
        Intrinsics.checkNotNull(param2CustomDialog);
        param2CustomDialog.dismiss();
      }
      
      private static final void onBind$lambda$2$lambda$1(CustomDialog param2CustomDialog, MenuBean param2MenuBean, WheelPicker param2WheelPicker, MyInfoActivity.ProfileAdapter param2ProfileAdapter, View param2View) {
        Intrinsics.checkNotNull(param2CustomDialog);
        param2CustomDialog.dismiss();
        param2MenuBean.setValue(String.valueOf(param2WheelPicker.getData().get(param2WheelPicker.getCurrentItemPosition())));
        param2ProfileAdapter.notifyItemChanged(0);
      }
      
      public void onBind(CustomDialog param2CustomDialog, View param2View) {
        Intrinsics.checkNotNull(param2View);
        MyInfoActivity myInfoActivity = this.this$0;
        MenuBean menuBean = this.$item;
        MyInfoActivity.ProfileAdapter profileAdapter = MyInfoActivity.ProfileAdapter.this;
        WheelPicker wheelPicker = (WheelPicker)param2View.findViewById(R.id.wp_menu);
        wheelPicker.setData(CollectionsKt.arrayListOf((Object[])new String[] { myInfoActivity.getString(R.string.man), myInfoActivity.getString(R.string.woman), myInfoActivity.getString(R.string.secrecy) }));
        ((TextView)param2View.findViewById(R.id.menu_title)).setText(myInfoActivity.getString(R.string.choice_sex));
        ((ImageView)param2View.findViewById(R.id.iv_cancel)).setOnClickListener(new MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1$$ExternalSyntheticLambda0(param2CustomDialog));
        ((ImageView)param2View.findViewById(R.id.iv_confirm)).setOnClickListener(new MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1$$ExternalSyntheticLambda1(param2CustomDialog, menuBean, wheelPicker, profileAdapter));
      }
    }
    
    @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onShow", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2 extends DialogLifecycleCallback<CustomDialog> {
      final MyInfoActivity this$0;
      
      private static final void onShow$lambda$1(CustomDialog param2CustomDialog, MyInfoActivity param2MyInfoActivity) {
        Intrinsics.checkNotNull(param2CustomDialog);
        WheelPicker wheelPicker = (WheelPicker)param2CustomDialog.getCustomView().findViewById(R.id.wp_menu);
        List list = wheelPicker.getData();
        Intrinsics.checkNotNullExpressionValue(list, "getData(...)");
        Iterator<Object> iterator = list.iterator();
        for (byte b = 0; iterator.hasNext(); b++) {
          String str2 = (String)iterator.next();
          if (b)
            CollectionsKt.throwIndexOverflow(); 
          MyInfoActivity.ProfileAdapter profileAdapter2 = param2MyInfoActivity.mAdapter;
          MyInfoActivity.ProfileAdapter profileAdapter1 = profileAdapter2;
          if (profileAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
            profileAdapter1 = null;
          } 
          String str1 = ((MenuBean)profileAdapter1.getItems().get(0)).getValue();
          Intrinsics.checkNotNull(str2, "null cannot be cast to non-null type kotlin.String");
          if (Intrinsics.areEqual(str1, str2))
            wheelPicker.setSelectedItemPosition(b); 
        } 
      }
      
      public void onShow(CustomDialog param2CustomDialog) {
        super.onShow((BaseDialog)param2CustomDialog);
        ThreadUtils.runOnUiThreadDelayed(new MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2$$ExternalSyntheticLambda0(param2CustomDialog, MyInfoActivity.this), 200L);
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMenuBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemMenuBinding binding;
    
    final MyInfoActivity.ProfileAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemMenuBinding param1ItemMenuBinding) {
      super((View)param1ItemMenuBinding.getRoot());
      this.binding = param1ItemMenuBinding;
    }
    
    public final ItemMenuBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1 extends OnBindView<CustomDialog> {
    final MenuBean $item;
    
    final MyInfoActivity this$0;
    
    final MyInfoActivity.ProfileAdapter this$1;
    
    MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1(MenuBean param1MenuBean, MyInfoActivity.ProfileAdapter param1ProfileAdapter, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, MenuBean param1MenuBean, WheelPicker param1WheelPicker, MyInfoActivity.ProfileAdapter param1ProfileAdapter, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1MenuBean.setValue(String.valueOf(param1WheelPicker.getData().get(param1WheelPicker.getCurrentItemPosition())));
      param1ProfileAdapter.notifyItemChanged(0);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      MyInfoActivity myInfoActivity = MyInfoActivity.this;
      MenuBean menuBean = this.$item;
      MyInfoActivity.ProfileAdapter profileAdapter = MyInfoActivity.ProfileAdapter.this;
      WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
      wheelPicker.setData(CollectionsKt.arrayListOf((Object[])new String[] { myInfoActivity.getString(R.string.man), myInfoActivity.getString(R.string.woman), myInfoActivity.getString(R.string.secrecy) }));
      ((TextView)param1View.findViewById(R.id.menu_title)).setText(myInfoActivity.getString(R.string.choice_sex));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new MyInfoActivity$ProfileAdapter$onBindViewHolder$1$1$$ExternalSyntheticLambda1(param1CustomDialog, menuBean, wheelPicker, profileAdapter));
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/mine/info/MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onShow", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2 extends DialogLifecycleCallback<CustomDialog> {
    final MyInfoActivity this$0;
    
    private static final void onShow$lambda$1(CustomDialog param1CustomDialog, MyInfoActivity param1MyInfoActivity) {
      Intrinsics.checkNotNull(param1CustomDialog);
      WheelPicker wheelPicker = (WheelPicker)param1CustomDialog.getCustomView().findViewById(R.id.wp_menu);
      List list = wheelPicker.getData();
      Intrinsics.checkNotNullExpressionValue(list, "getData(...)");
      Iterator<Object> iterator = list.iterator();
      for (byte b = 0; iterator.hasNext(); b++) {
        String str2 = (String)iterator.next();
        if (b)
          CollectionsKt.throwIndexOverflow(); 
        MyInfoActivity.ProfileAdapter profileAdapter2 = param1MyInfoActivity.mAdapter;
        MyInfoActivity.ProfileAdapter profileAdapter1 = profileAdapter2;
        if (profileAdapter2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
          profileAdapter1 = null;
        } 
        String str1 = ((MenuBean)profileAdapter1.getItems().get(0)).getValue();
        Intrinsics.checkNotNull(str2, "null cannot be cast to non-null type kotlin.String");
        if (Intrinsics.areEqual(str1, str2))
          wheelPicker.setSelectedItemPosition(b); 
      } 
    }
    
    public void onShow(CustomDialog param1CustomDialog) {
      super.onShow((BaseDialog)param1CustomDialog);
      ThreadUtils.runOnUiThreadDelayed(new MyInfoActivity$ProfileAdapter$onBindViewHolder$1$2$$ExternalSyntheticLambda0(param1CustomDialog, MyInfoActivity.this), 200L);
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/info/MyInfoActivity$getInfo$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/mine/info/MyInfoBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MyInfoActivity$getInfo$1 extends RxSubscriber<MyInfoBean> {
    final MyInfoActivity this$0;
    
    MyInfoActivity$getInfo$1() {
      super((Context)param1MyInfoActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(MyInfoBean param1MyInfoBean) {
      if (param1MyInfoBean != null) {
        MyInfoActivity myInfoActivity = MyInfoActivity.this;
        if (param1MyInfoBean.code == 200) {
          RequestManager requestManager1;
          (MyInfoActivity.access$getBinding(myInfoActivity)).tvAccount.setText(param1MyInfoBean.data.account);
          (MyInfoActivity.access$getBinding(myInfoActivity)).etNickname.setText(param1MyInfoBean.data.nickName);
          MMKV.defaultMMKV().putString("avatar", param1MyInfoBean.data.userImg);
          MMKV.defaultMMKV().putString("account", param1MyInfoBean.data.account);
          myInfoActivity.headImg = param1MyInfoBean.data.userImg;
          RequestManager requestManager2 = Glide.with((FragmentActivity)myInfoActivity);
          String str = param1MyInfoBean.data.userImg;
          Intrinsics.checkNotNullExpressionValue(str, "userImg");
          ((RequestBuilder)requestManager2.load(ExtensionsKt.getNetImg(str)).error(R.drawable.ic_un_login)).into((MyInfoActivity.access$getBinding(myInfoActivity)).ivHead);
          int i = param1MyInfoBean.data.sex;
          requestManager2 = null;
          if (i != 1) {
            if (i != 2) {
              MyInfoActivity.ProfileAdapter profileAdapter2 = myInfoActivity.mAdapter;
              MyInfoActivity.ProfileAdapter profileAdapter1 = profileAdapter2;
              if (profileAdapter2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
                profileAdapter1 = null;
              } 
              ((MenuBean)profileAdapter1.getItems().get(0)).setValue(myInfoActivity.getString(R.string.secrecy));
            } else {
              MyInfoActivity.ProfileAdapter profileAdapter2 = myInfoActivity.mAdapter;
              MyInfoActivity.ProfileAdapter profileAdapter1 = profileAdapter2;
              if (profileAdapter2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
                profileAdapter1 = null;
              } 
              ((MenuBean)profileAdapter1.getItems().get(0)).setValue(myInfoActivity.getString(R.string.woman));
            } 
          } else {
            MyInfoActivity.ProfileAdapter profileAdapter2 = myInfoActivity.mAdapter;
            MyInfoActivity.ProfileAdapter profileAdapter1 = profileAdapter2;
            if (profileAdapter2 == null) {
              Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
              profileAdapter1 = null;
            } 
            ((MenuBean)profileAdapter1.getItems().get(0)).setValue(myInfoActivity.getString(R.string.man));
          } 
          MyInfoActivity.ProfileAdapter profileAdapter = myInfoActivity.mAdapter;
          if (profileAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
            requestManager1 = requestManager2;
          } 
          requestManager1.notifyItemChanged(0);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/info/MyInfoActivity$saveInfo$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MyInfoActivity$saveInfo$1 extends RxSubscriber<BaseBean> {
    final String $name;
    
    final MyInfoActivity this$0;
    
    MyInfoActivity$saveInfo$1(String param1String) {
      super((Context)param1MyInfoActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        String str1;
        MyInfoActivity myInfoActivity = MyInfoActivity.this;
        String str2 = this.$name;
        if (param1BaseBean.code == 200) {
          MMKV.defaultMMKV().putString("avatar", myInfoActivity.headImg);
          MMKV.defaultMMKV().putString("nickName", str2);
          Context context = (Context)myInfoActivity;
          str1 = myInfoActivity.getString(R.string.save_success);
          Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
          ExtensionsKt.showToast(context, str1);
        } else {
          Context context = (Context)str1;
          str1 = str1.getString(R.string.fail);
          Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
          ExtensionsKt.showToast(context, str1);
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\info\MyInfoActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */