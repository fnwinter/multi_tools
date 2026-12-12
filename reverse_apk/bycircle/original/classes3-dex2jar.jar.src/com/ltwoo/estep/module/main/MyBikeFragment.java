package com.ltwoo.estep.module.main;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.PickVisualMediaRequest;
import androidx.activity.result.PickVisualMediaRequestKt;
import androidx.activity.result.contract.ActivityResultContract;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.fragment.app.Fragment;
import androidx.viewbinding.ViewBinding;
import com.angcyo.tablayout.DslTabLayout;
import com.blankj.utilcode.util.ConvertUtils;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestManager;
import com.bumptech.glide.load.Transformation;
import com.bumptech.glide.load.resource.bitmap.RoundedCorners;
import com.bumptech.glide.request.BaseRequestOptions;
import com.bumptech.glide.request.RequestOptions;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.ApiService;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.base.UploadBean;
import com.ltwoo.estep.databinding.FragMyBikeBinding;
import com.ltwoo.estep.module.bicycle.BicycleDetailActivity;
import com.ltwoo.estep.module.bicycle.BicycleListBean;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.utils.UploadUtils;
import com.ltwoo.estep.utils.UriToFileConverter;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;

@Metadata(d1 = {"\000B\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\005\n\002\020!\n\002\b\005\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\002\n\002\b\007\n\002\030\002\n\000\n\002\030\002\n\002\b\002\030\0002\b\022\004\022\0020\0020\001B\007¢\006\004\b\003\020\004J\b\020\025\032\0020\026H\026J\b\020\027\032\0020\026H\026J\b\020\030\032\0020\026H\002J\b\020\031\032\0020\026H\026J\b\020\032\032\0020\026H\026J\b\020\033\032\0020\026H\002J\b\020\r\032\0020\026H\002J\032\020\034\032\0020\0022\006\020\035\032\0020\0362\b\020\037\032\004\030\0010 H\024J\b\020!\032\0020\026H\002R\034\020\005\032\004\030\0010\006X\016¢\006\016\n\000\032\004\b\007\020\b\"\004\b\t\020\nR \020\013\032\b\022\004\022\0020\0060\fX\016¢\006\016\n\000\032\004\b\r\020\016\"\004\b\017\020\020R\034\020\021\032\020\022\f\022\n \024*\004\030\0010\0230\0230\022X\004¢\006\002\n\000¨\006\""}, d2 = {"Lcom/ltwoo/estep/module/main/MyBikeFragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/FragMyBikeBinding;", "<init>", "()V", "currentBike", "Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;", "getCurrentBike", "()Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;", "setCurrentBike", "(Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;)V", "bikeList", "", "getBikeList", "()Ljava/util/List;", "setBikeList", "(Ljava/util/List;)V", "pickMedia", "Landroidx/activity/result/ActivityResultLauncher;", "Landroidx/activity/result/PickVisualMediaRequest;", "kotlin.jvm.PlatformType", "initView", "", "initListener", "updateBike", "lazyLoad", "onStart", "delBike", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "openAlbum", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class MyBikeFragment extends BaseBindingFragment<FragMyBikeBinding> {
  private List<BicycleListBean.DataBean> bikeList = new ArrayList<>();
  
  private BicycleListBean.DataBean currentBike;
  
  private final ActivityResultLauncher<PickVisualMediaRequest> pickMedia;
  
  public MyBikeFragment() {
    ActivityResultLauncher<PickVisualMediaRequest> activityResultLauncher = registerForActivityResult((ActivityResultContract)new ActivityResultContracts.PickVisualMedia(), new MyBikeFragment$$ExternalSyntheticLambda8(this));
    Intrinsics.checkNotNullExpressionValue(activityResultLauncher, "registerForActivityResult(...)");
    this.pickMedia = activityResultLauncher;
  }
  
  private final void delBike() {
    ApiService apiService = RetrofitManager.INSTANCE.getService();
    BicycleListBean.DataBean dataBean = this.currentBike;
    Intrinsics.checkNotNull(dataBean);
    apiService.deleteBicycleTag(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("id", String.valueOf(dataBean.id)) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new MyBikeFragment$delBike$1(requireContext()));
  }
  
  private final void getBikeList() {
    RetrofitManager.INSTANCE.getService().listBicycleTag(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new MyBikeFragment$getBikeList$1(requireContext()));
  }
  
  private static final Unit initListener$lambda$4(MyBikeFragment paramMyBikeFragment, int paramInt1, int paramInt2, boolean paramBoolean1, boolean paramBoolean2) {
    if (paramInt1 != -1) {
      paramMyBikeFragment.currentBike = paramMyBikeFragment.bikeList.get(paramInt2);
      TextView textView = ((FragMyBikeBinding)paramMyBikeFragment.getBinding()).tvBikeName;
      BicycleListBean.DataBean dataBean = paramMyBikeFragment.currentBike;
      Intrinsics.checkNotNull(dataBean);
      textView.setText(dataBean.name);
      RequestManager requestManager = Glide.with((Fragment)paramMyBikeFragment);
      dataBean = paramMyBikeFragment.currentBike;
      Intrinsics.checkNotNull(dataBean);
      String str = dataBean.bicycleImg;
      Intrinsics.checkNotNullExpressionValue(str, "bicycleImg");
      requestManager.load(ExtensionsKt.getNetImg(str)).apply((BaseRequestOptions)RequestOptions.bitmapTransform((Transformation)new RoundedCorners(ConvertUtils.dp2px(20.0F)))).into(((FragMyBikeBinding)paramMyBikeFragment.getBinding()).ivBike);
    } 
    return Unit.INSTANCE;
  }
  
  private static final void initListener$lambda$5(MyBikeFragment paramMyBikeFragment, View paramView) {
    Intent intent2 = new Intent(paramMyBikeFragment.requireContext(), BicycleDetailActivity.class);
    BicycleListBean.DataBean dataBean1 = paramMyBikeFragment.currentBike;
    Intrinsics.checkNotNull(dataBean1);
    Intent intent1 = intent2.putExtra("title", dataBean1.name);
    BicycleListBean.DataBean dataBean2 = paramMyBikeFragment.currentBike;
    Intrinsics.checkNotNull(dataBean2);
    paramMyBikeFragment.startActivity(intent1.putExtra("bicycleId", String.valueOf(dataBean2.id)));
  }
  
  private static final void initListener$lambda$6(MyBikeFragment paramMyBikeFragment, View paramView) {
    CustomDialog.build().setMaskColor(paramMyBikeFragment.requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new MyBikeFragment$initListener$3$1(R.layout.dialog_tip)).show();
  }
  
  private static final void initListener$lambda$7(MyBikeFragment paramMyBikeFragment, View paramView) {
    CustomDialog.build().setMaskColor(paramMyBikeFragment.requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new MyBikeFragment$initListener$4$1(R.layout.dialog_input)).show();
  }
  
  private static final void initListener$lambda$8(MyBikeFragment paramMyBikeFragment, View paramView) {
    paramMyBikeFragment.openAlbum();
  }
  
  private final void openAlbum() {
    this.pickMedia.launch(PickVisualMediaRequestKt.PickVisualMediaRequest((ActivityResultContracts.PickVisualMedia.VisualMediaType)ActivityResultContracts.PickVisualMedia.ImageOnly.INSTANCE));
  }
  
  private static final void pickMedia$lambda$3(MyBikeFragment paramMyBikeFragment, Uri paramUri) {
    if (paramUri != null) {
      Ref.ObjectRef objectRef = new Ref.ObjectRef();
      UriToFileConverter uriToFileConverter = UriToFileConverter.INSTANCE;
      Context context = paramMyBikeFragment.requireContext();
      Intrinsics.checkNotNullExpressionValue(context, "requireContext(...)");
      objectRef.element = uriToFileConverter.uriToFile(context, paramUri);
      ExtensionsKt.compressImage((File)objectRef.element, new MyBikeFragment$$ExternalSyntheticLambda0(objectRef, paramMyBikeFragment), new MyBikeFragment$$ExternalSyntheticLambda1());
    } else {
      Fragment fragment = (Fragment)paramMyBikeFragment;
      String str = paramMyBikeFragment.getString(R.string.cancel);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(fragment, str);
    } 
  }
  
  private static final Unit pickMedia$lambda$3$lambda$1(Ref.ObjectRef paramObjectRef, MyBikeFragment paramMyBikeFragment, File paramFile) {
    Intrinsics.checkNotNullParameter(paramFile, "compressFile");
    paramObjectRef.element = paramFile;
    UploadUtils uploadUtils = UploadUtils.INSTANCE;
    Context context = paramMyBikeFragment.requireContext();
    Intrinsics.checkNotNullExpressionValue(context, "requireContext(...)");
    uploadUtils.uploadFile(context, (File)paramObjectRef.element, "7", new MyBikeFragment$$ExternalSyntheticLambda7(paramMyBikeFragment));
    return Unit.INSTANCE;
  }
  
  private static final Unit pickMedia$lambda$3$lambda$1$lambda$0(MyBikeFragment paramMyBikeFragment, UploadBean paramUploadBean) {
    Intrinsics.checkNotNullParameter(paramUploadBean, "result");
    if (paramUploadBean.code == 200) {
      Fragment fragment = (Fragment)paramMyBikeFragment;
      String str = paramMyBikeFragment.getString(R.string.save_success);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(fragment, str);
      BicycleListBean.DataBean dataBean = paramMyBikeFragment.currentBike;
      Intrinsics.checkNotNull(dataBean);
      dataBean.bicycleImg = paramUploadBean.data.picUrl;
      paramMyBikeFragment.updateBike();
    } else {
      Fragment fragment = (Fragment)paramMyBikeFragment;
      String str = paramMyBikeFragment.getString(R.string.fail);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(fragment, str);
    } 
    return Unit.INSTANCE;
  }
  
  private static final Unit pickMedia$lambda$3$lambda$2(Throwable paramThrowable) {
    Intrinsics.checkNotNullParameter(paramThrowable, "e");
    String str = paramThrowable.getMessage();
    Log.e("MyInfoActivity", "Image compression failed: " + str);
    return Unit.INSTANCE;
  }
  
  private final void updateBike() {
    ApiService apiService = RetrofitManager.INSTANCE.getService();
    BicycleListBean.DataBean dataBean1 = this.currentBike;
    Intrinsics.checkNotNull(dataBean1);
    Pair pair1 = TuplesKt.to("id", String.valueOf(dataBean1.id));
    BicycleListBean.DataBean dataBean2 = this.currentBike;
    Intrinsics.checkNotNull(dataBean2);
    Pair pair2 = TuplesKt.to("name", dataBean2.name);
    BicycleListBean.DataBean dataBean3 = this.currentBike;
    Intrinsics.checkNotNull(dataBean3);
    apiService.updateBicycleTag(MapsKt.hashMapOf(new Pair[] { pair1, pair2, TuplesKt.to("bicycleImg", dataBean3.bicycleImg) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new MyBikeFragment$updateBike$1(requireContext()));
  }
  
  public final List<BicycleListBean.DataBean> getBikeList() {
    return this.bikeList;
  }
  
  public final BicycleListBean.DataBean getCurrentBike() {
    return this.currentBike;
  }
  
  public void initListener() {
    DslTabLayout.observeIndexChange$default(((FragMyBikeBinding)getBinding()).tabLayout, null, new MyBikeFragment$$ExternalSyntheticLambda2(this), 1, null);
    ((FragMyBikeBinding)getBinding()).ivBike.setOnClickListener(new MyBikeFragment$$ExternalSyntheticLambda3(this));
    ((FragMyBikeBinding)getBinding()).ivDel.setOnClickListener(new MyBikeFragment$$ExternalSyntheticLambda4(this));
    ((FragMyBikeBinding)getBinding()).ivEdit.setOnClickListener(new MyBikeFragment$$ExternalSyntheticLambda5(this));
    ((FragMyBikeBinding)getBinding()).ivMore.setOnClickListener(new MyBikeFragment$$ExternalSyntheticLambda6(this));
  }
  
  public void initView() {}
  
  public void lazyLoad() {}
  
  protected FragMyBikeBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    FragMyBikeBinding fragMyBikeBinding = FragMyBikeBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(fragMyBikeBinding, "inflate(...)");
    return fragMyBikeBinding;
  }
  
  public void onStart() {
    super.onStart();
    getBikeList();
  }
  
  public final void setBikeList(List<BicycleListBean.DataBean> paramList) {
    Intrinsics.checkNotNullParameter(paramList, "<set-?>");
    this.bikeList = paramList;
  }
  
  public final void setCurrentBike(BicycleListBean.DataBean paramDataBean) {
    this.currentBike = paramDataBean;
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/main/MyBikeFragment$delBike$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MyBikeFragment$delBike$1 extends RxSubscriber<BaseBean> {
    final MyBikeFragment this$0;
    
    MyBikeFragment$delBike$1(Context param1Context) {
      super(param1Context, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        MyBikeFragment myBikeFragment = MyBikeFragment.this;
        if (param1BaseBean.code == 200)
          myBikeFragment.getBikeList(); 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/main/MyBikeFragment$getBikeList$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/bicycle/BicycleListBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MyBikeFragment$getBikeList$1 extends RxSubscriber<BicycleListBean> {
    final MyBikeFragment this$0;
    
    MyBikeFragment$getBikeList$1(Context param1Context) {
      super(param1Context, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BicycleListBean param1BicycleListBean) {
      if (param1BicycleListBean != null) {
        MyBikeFragment myBikeFragment = MyBikeFragment.this;
        if (param1BicycleListBean.code == 200) {
          List list = param1BicycleListBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          if (!list.isEmpty()) {
            ((FragMyBikeBinding)myBikeFragment.getBinding()).clGroup.setVisibility(0);
            list = param1BicycleListBean.data;
            Intrinsics.checkNotNullExpressionValue(list, "data");
            myBikeFragment.setBikeList(CollectionsKt.toMutableList(list));
            ((FragMyBikeBinding)myBikeFragment.getBinding()).tabLayout.removeAllViews();
            List list1 = param1BicycleListBean.data;
            Intrinsics.checkNotNullExpressionValue(list1, "data");
            for (BicycleListBean.DataBean dataBean : list1) {
              View view = myBikeFragment.getLayoutInflater().inflate(R.layout.item_home_bike, null);
              RequestManager requestManager1 = Glide.with((Fragment)myBikeFragment);
              String str1 = dataBean.bicycleImg;
              Intrinsics.checkNotNullExpressionValue(str1, "bicycleImg");
              requestManager1.load(ExtensionsKt.getNetImg(str1)).apply((BaseRequestOptions)RequestOptions.bitmapTransform((Transformation)new RoundedCorners(ConvertUtils.dp2px(20.0F)))).into((ImageView)view.findViewById(R.id.iv_content));
              ((FragMyBikeBinding)myBikeFragment.getBinding()).tabLayout.addView(view);
            } 
            myBikeFragment.setCurrentBike(myBikeFragment.getBikeList().get(0));
            TextView textView = ((FragMyBikeBinding)myBikeFragment.getBinding()).tvBikeName;
            BicycleListBean.DataBean dataBean1 = myBikeFragment.getCurrentBike();
            Intrinsics.checkNotNull(dataBean1);
            textView.setText(dataBean1.name);
            RequestManager requestManager = Glide.with((Fragment)myBikeFragment);
            BicycleListBean.DataBean dataBean2 = myBikeFragment.getCurrentBike();
            Intrinsics.checkNotNull(dataBean2);
            String str = dataBean2.bicycleImg;
            Intrinsics.checkNotNullExpressionValue(str, "bicycleImg");
            Intrinsics.checkNotNull(requestManager.load(ExtensionsKt.getNetImg(str)).apply((BaseRequestOptions)RequestOptions.bitmapTransform((Transformation)new RoundedCorners(ConvertUtils.dp2px(20.0F)))).into(((FragMyBikeBinding)myBikeFragment.getBinding()).ivBike));
          } else {
            ((FragMyBikeBinding)myBikeFragment.getBinding()).clGroup.setVisibility(8);
          } 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/main/MyBikeFragment$initListener$3$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MyBikeFragment$initListener$3$1 extends OnBindView<CustomDialog> {
    final MyBikeFragment this$0;
    
    MyBikeFragment$initListener$3$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, MyBikeFragment param1MyBikeFragment, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      param1MyBikeFragment.delBike();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      MyBikeFragment myBikeFragment = MyBikeFragment.this;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText("Delete bike?");
      textView.setGravity(17);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new MyBikeFragment$initListener$3$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new MyBikeFragment$initListener$3$1$$ExternalSyntheticLambda1(param1CustomDialog, myBikeFragment));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/main/MyBikeFragment$initListener$4$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MyBikeFragment$initListener$4$1 extends OnBindView<CustomDialog> {
    final MyBikeFragment this$0;
    
    MyBikeFragment$initListener$4$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(EditText param1EditText, MyBikeFragment param1MyBikeFragment, CustomDialog param1CustomDialog, View param1View) {
      if (Intrinsics.areEqual(param1EditText.getText().toString(), "")) {
        ExtensionsKt.showToast((Fragment)param1MyBikeFragment, "Please enter bike name");
        return;
      } 
      BicycleListBean.DataBean dataBean = param1MyBikeFragment.getCurrentBike();
      Intrinsics.checkNotNull(dataBean);
      dataBean.name = param1EditText.getText().toString();
      param1MyBikeFragment.updateBike();
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      MyBikeFragment myBikeFragment = MyBikeFragment.this;
      EditText editText = (EditText)param1View.findViewById(R.id.et_content);
      BicycleListBean.DataBean dataBean = myBikeFragment.getCurrentBike();
      if (dataBean != null) {
        String str = dataBean.name;
      } else {
        dataBean = null;
      } 
      editText.setText((CharSequence)dataBean);
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new MyBikeFragment$initListener$4$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new MyBikeFragment$initListener$4$1$$ExternalSyntheticLambda1(editText, myBikeFragment, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/main/MyBikeFragment$updateBike$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MyBikeFragment$updateBike$1 extends RxSubscriber<BaseBean> {
    final MyBikeFragment this$0;
    
    MyBikeFragment$updateBike$1(Context param1Context) {
      super(param1Context, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        MyBikeFragment myBikeFragment = MyBikeFragment.this;
        if (param1BaseBean.code == 200)
          myBikeFragment.getBikeList(); 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\main\MyBikeFragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */