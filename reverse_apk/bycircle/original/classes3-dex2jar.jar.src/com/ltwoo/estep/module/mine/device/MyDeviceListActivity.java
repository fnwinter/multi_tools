package com.ltwoo.estep.module.mine.device;

import android.content.Context;
import android.content.Intent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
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
import com.ltwoo.estep.databinding.ActMyDeviceListBinding;
import com.ltwoo.estep.databinding.ItemMyDeviceBinding;
import com.ltwoo.estep.module.device.detail_2601.add_device_info.UpdateDeviceInfo2601Activity;
import com.ltwoo.estep.module.device.detail_2606.UpdateDeviceInfo2606Activity;
import com.ltwoo.estep.utils.ExtensionsKt;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000 \n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\005\n\002\020\016\n\002\b\002\030\0002\b\022\004\022\0020\0020\001:\001\rB\007¢\006\004\b\003\020\004J\b\020\005\032\0020\006H\026J\b\020\007\032\0020\006H\026J\b\020\b\032\0020\006H\026J\b\020\t\032\0020\006H\002J\016\020\n\032\0020\0062\006\020\013\032\0020\f¨\006\016"}, d2 = {"Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/ActMyDeviceListBinding;", "<init>", "()V", "initData", "", "initView", "initListener", "getMyEquipmentList", "relieveEquipment", "sn", "", "DeviceAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class MyDeviceListActivity extends BaseBindingActivity<ActMyDeviceListBinding> {
  private final void getMyEquipmentList() {
    RetrofitManager.INSTANCE.getService().getMyEquipmentList(new HashMap<>()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new MyDeviceListActivity$getMyEquipmentList$1());
  }
  
  private static final void initListener$lambda$0(MyDeviceListActivity paramMyDeviceListActivity, View paramView) {
    paramMyDeviceListActivity.finish();
  }
  
  public void initData() {}
  
  public void initListener() {
    ((ActMyDeviceListBinding)getBinding()).include.ivBack.setOnClickListener(new MyDeviceListActivity$$ExternalSyntheticLambda0(this));
  }
  
  public void initView() {
    ((ActMyDeviceListBinding)getBinding()).include.tvTitle.setText(getString(R.string.devices_list));
    ((ActMyDeviceListBinding)getBinding()).rvDevice.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager((Context)this));
    getMyEquipmentList();
  }
  
  public final void relieveEquipment(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "sn");
    HashMap<Object, Object> hashMap = new HashMap<>();
    hashMap.put("snNumber", paramString);
    RetrofitManager.INSTANCE.getService().relieveEquipment(hashMap).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new MyDeviceListActivity$relieveEquipment$1());
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity$DeviceAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/mine/device/MyDeviceBean$DataBean;", "Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity$DeviceAdapter$VH;", "Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class DeviceAdapter extends BaseQuickAdapter<MyDeviceBean.DataBean, DeviceAdapter.VH> {
    final MyDeviceListActivity this$0;
    
    public DeviceAdapter(List<MyDeviceBean.DataBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(MyDeviceListActivity param1MyDeviceListActivity, MyDeviceBean.DataBean param1DataBean, View param1View) {
      param1MyDeviceListActivity.startActivity((new Intent((Context)param1MyDeviceListActivity, UpdateDeviceInfo2601Activity.class)).putExtra("deviceId", String.valueOf(param1DataBean.id)));
    }
    
    private static final void onBindViewHolder$lambda$1(MyDeviceListActivity param1MyDeviceListActivity, MyDeviceBean.DataBean param1DataBean, View param1View) {
      param1MyDeviceListActivity.startActivity((new Intent((Context)param1MyDeviceListActivity, UpdateDeviceInfo2606Activity.class)).putExtra("deviceId", String.valueOf(param1DataBean.id)));
    }
    
    private static final void onBindViewHolder$lambda$2(MyDeviceListActivity param1MyDeviceListActivity, MyDeviceBean.DataBean param1DataBean, View param1View) {
      param1MyDeviceListActivity.startActivity((new Intent((Context)param1MyDeviceListActivity, DeviceInfo2501Activity.class)).putExtra("deviceId", String.valueOf(param1DataBean.id)));
    }
    
    private static final void onBindViewHolder$lambda$3(MyDeviceListActivity param1MyDeviceListActivity, MyDeviceBean.DataBean param1DataBean, ItemMyDeviceBinding param1ItemMyDeviceBinding, View param1View) {
      CustomDialog.build().setMaskColor(param1MyDeviceListActivity.getColor(R.color.dialogMaskColor)).setCustomView(new MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$1(param1DataBean, R.layout.dialog_tip)).setDialogLifecycleCallback(new MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$2(param1ItemMyDeviceBinding)).show();
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, MyDeviceBean.DataBean param1DataBean) {
      // Byte code:
      //   0: aload_1
      //   1: ldc 'holder'
      //   3: invokestatic checkNotNullParameter : (Ljava/lang/Object;Ljava/lang/String;)V
      //   6: aload_1
      //   7: invokevirtual getBinding : ()Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;
      //   10: astore_1
      //   11: aload_1
      //   12: getfield itemDevicePwd : Landroid/widget/TextView;
      //   15: astore #5
      //   17: aload_0
      //   18: getfield this$0 : Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;
      //   21: getstatic com/ltwoo/estep/R$string.current_device_password : I
      //   24: invokevirtual getString : (I)Ljava/lang/String;
      //   27: astore #4
      //   29: aload_3
      //   30: invokestatic checkNotNull : (Ljava/lang/Object;)V
      //   33: aload_3
      //   34: getfield password : Ljava/lang/String;
      //   37: astore #6
      //   39: aload #5
      //   41: new java/lang/StringBuilder
      //   44: dup
      //   45: invokespecial <init> : ()V
      //   48: aload #4
      //   50: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
      //   53: ldc '：'
      //   55: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
      //   58: aload #6
      //   60: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
      //   63: invokevirtual toString : ()Ljava/lang/String;
      //   66: checkcast java/lang/CharSequence
      //   69: invokevirtual setText : (Ljava/lang/CharSequence;)V
      //   72: aload_1
      //   73: getfield itemDeviceSn : Landroid/widget/TextView;
      //   76: aload_3
      //   77: getfield number : Ljava/lang/String;
      //   80: checkcast java/lang/CharSequence
      //   83: invokevirtual setText : (Ljava/lang/CharSequence;)V
      //   86: aload_1
      //   87: getfield itemDeviceName2 : Landroid/widget/TextView;
      //   90: aload_3
      //   91: getfield model : Ljava/lang/String;
      //   94: checkcast java/lang/CharSequence
      //   97: invokevirtual setText : (Ljava/lang/CharSequence;)V
      //   100: aload_0
      //   101: getfield this$0 : Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;
      //   104: checkcast androidx/fragment/app/FragmentActivity
      //   107: invokestatic with : (Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
      //   110: astore #5
      //   112: invokestatic getBASE_FILE_URL : ()Ljava/lang/String;
      //   115: astore #4
      //   117: aload_3
      //   118: getfield img : Ljava/lang/String;
      //   121: astore #6
      //   123: aload #5
      //   125: new java/lang/StringBuilder
      //   128: dup
      //   129: invokespecial <init> : ()V
      //   132: aload #4
      //   134: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
      //   137: aload #6
      //   139: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
      //   142: invokevirtual toString : ()Ljava/lang/String;
      //   145: invokevirtual load : (Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
      //   148: aload_1
      //   149: getfield itemDeviceImg : Landroid/widget/ImageView;
      //   152: invokevirtual into : (Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
      //   155: pop
      //   156: aload_3
      //   157: getfield number : Ljava/lang/String;
      //   160: astore #4
      //   162: aload #4
      //   164: ldc_w 'number'
      //   167: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
      //   170: aload #4
      //   172: checkcast java/lang/CharSequence
      //   175: ldc_w 'LTOED2601'
      //   178: checkcast java/lang/CharSequence
      //   181: iconst_0
      //   182: iconst_2
      //   183: aconst_null
      //   184: invokestatic contains$default : (Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
      //   187: ifne -> 349
      //   190: aload_3
      //   191: getfield number : Ljava/lang/String;
      //   194: astore #4
      //   196: aload #4
      //   198: ldc_w 'number'
      //   201: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
      //   204: aload #4
      //   206: checkcast java/lang/CharSequence
      //   209: ldc_w 'LTOED00'
      //   212: checkcast java/lang/CharSequence
      //   215: iconst_0
      //   216: iconst_2
      //   217: aconst_null
      //   218: invokestatic contains$default : (Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
      //   221: ifeq -> 227
      //   224: goto -> 349
      //   227: aload_3
      //   228: getfield number : Ljava/lang/String;
      //   231: astore #4
      //   233: aload #4
      //   235: ldc_w 'number'
      //   238: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
      //   241: aload #4
      //   243: checkcast java/lang/CharSequence
      //   246: ldc_w 'LTOED2606'
      //   249: checkcast java/lang/CharSequence
      //   252: iconst_0
      //   253: iconst_2
      //   254: aconst_null
      //   255: invokestatic contains$default : (Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
      //   258: ifeq -> 305
      //   261: aload_1
      //   262: getfield ivEdit : Landroid/widget/ImageView;
      //   265: iconst_0
      //   266: invokevirtual setVisibility : (I)V
      //   269: aload_1
      //   270: getfield itemDevicePwd : Landroid/widget/TextView;
      //   273: iconst_4
      //   274: invokevirtual setVisibility : (I)V
      //   277: aload_1
      //   278: getfield itemDevice : Landroidx/constraintlayout/widget/ConstraintLayout;
      //   281: checkcast android/view/View
      //   284: ldc2_w 500
      //   287: new com/ltwoo/estep/module/mine/device/MyDeviceListActivity$DeviceAdapter$$ExternalSyntheticLambda1
      //   290: dup
      //   291: aload_0
      //   292: getfield this$0 : Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;
      //   295: aload_3
      //   296: invokespecial <init> : (Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;Lcom/ltwoo/estep/module/mine/device/MyDeviceBean$DataBean;)V
      //   299: invokestatic applySingleDebouncing : (Landroid/view/View;JLandroid/view/View$OnClickListener;)V
      //   302: goto -> 390
      //   305: aload_1
      //   306: getfield ivEdit : Landroid/widget/ImageView;
      //   309: iconst_4
      //   310: invokevirtual setVisibility : (I)V
      //   313: aload_1
      //   314: getfield itemDevicePwd : Landroid/widget/TextView;
      //   317: iconst_0
      //   318: invokevirtual setVisibility : (I)V
      //   321: aload_1
      //   322: getfield itemDevice : Landroidx/constraintlayout/widget/ConstraintLayout;
      //   325: checkcast android/view/View
      //   328: ldc2_w 500
      //   331: new com/ltwoo/estep/module/mine/device/MyDeviceListActivity$DeviceAdapter$$ExternalSyntheticLambda2
      //   334: dup
      //   335: aload_0
      //   336: getfield this$0 : Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;
      //   339: aload_3
      //   340: invokespecial <init> : (Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;Lcom/ltwoo/estep/module/mine/device/MyDeviceBean$DataBean;)V
      //   343: invokestatic applySingleDebouncing : (Landroid/view/View;JLandroid/view/View$OnClickListener;)V
      //   346: goto -> 390
      //   349: aload_1
      //   350: getfield ivEdit : Landroid/widget/ImageView;
      //   353: iconst_0
      //   354: invokevirtual setVisibility : (I)V
      //   357: aload_1
      //   358: getfield itemDevicePwd : Landroid/widget/TextView;
      //   361: iconst_4
      //   362: invokevirtual setVisibility : (I)V
      //   365: aload_1
      //   366: getfield itemDevice : Landroidx/constraintlayout/widget/ConstraintLayout;
      //   369: checkcast android/view/View
      //   372: ldc2_w 500
      //   375: new com/ltwoo/estep/module/mine/device/MyDeviceListActivity$DeviceAdapter$$ExternalSyntheticLambda0
      //   378: dup
      //   379: aload_0
      //   380: getfield this$0 : Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;
      //   383: aload_3
      //   384: invokespecial <init> : (Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;Lcom/ltwoo/estep/module/mine/device/MyDeviceBean$DataBean;)V
      //   387: invokestatic applySingleDebouncing : (Landroid/view/View;JLandroid/view/View$OnClickListener;)V
      //   390: aload_1
      //   391: getfield deleteLayout : Landroid/widget/FrameLayout;
      //   394: checkcast android/view/View
      //   397: ldc2_w 500
      //   400: new com/ltwoo/estep/module/mine/device/MyDeviceListActivity$DeviceAdapter$$ExternalSyntheticLambda3
      //   403: dup
      //   404: aload_0
      //   405: getfield this$0 : Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;
      //   408: aload_3
      //   409: aload_1
      //   410: invokespecial <init> : (Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity;Lcom/ltwoo/estep/module/mine/device/MyDeviceBean$DataBean;Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;)V
      //   413: invokestatic applySingleDebouncing : (Landroid/view/View;JLandroid/view/View$OnClickListener;)V
      //   416: return
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity$DeviceAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity$DeviceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemMyDeviceBinding binding;
      
      final MyDeviceListActivity.DeviceAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemMyDeviceBinding param2ItemMyDeviceBinding) {
        super((View)param2ItemMyDeviceBinding.getRoot());
        this.binding = param2ItemMyDeviceBinding;
      }
      
      public final ItemMyDeviceBinding getBinding() {
        return this.binding;
      }
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/mine/device/MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$1 extends OnBindView<CustomDialog> {
      final MyDeviceBean.DataBean $item;
      
      final MyDeviceListActivity this$0;
      
      MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$1(MyDeviceBean.DataBean param2DataBean, int param2Int) {
        super(param2Int);
      }
      
      private static final void onBind$lambda$2$lambda$0(CustomDialog param2CustomDialog, View param2View) {
        Intrinsics.checkNotNull(param2CustomDialog);
        param2CustomDialog.dismiss();
      }
      
      private static final void onBind$lambda$2$lambda$1(CustomDialog param2CustomDialog, MyDeviceListActivity param2MyDeviceListActivity, MyDeviceBean.DataBean param2DataBean, View param2View) {
        Intrinsics.checkNotNull(param2CustomDialog);
        param2CustomDialog.dismiss();
        String str = param2DataBean.number;
        Intrinsics.checkNotNullExpressionValue(str, "number");
        param2MyDeviceListActivity.relieveEquipment(str);
      }
      
      public void onBind(CustomDialog param2CustomDialog, View param2View) {
        Intrinsics.checkNotNull(param2View);
        MyDeviceListActivity myDeviceListActivity = MyDeviceListActivity.this;
        MyDeviceBean.DataBean dataBean = this.$item;
        TextView textView = (TextView)param2View.findViewById(R.id.dialog_tip);
        textView.setText(myDeviceListActivity.getString(R.string.unbinding_device_hint));
        textView.setGravity(17);
        ((ImageView)param2View.findViewById(R.id.iv_cancel)).setOnClickListener(new MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$1$$ExternalSyntheticLambda0(param2CustomDialog));
        ((ImageView)param2View.findViewById(R.id.iv_confirm)).setOnClickListener(new MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$1$$ExternalSyntheticLambda1(param2CustomDialog, myDeviceListActivity, dataBean));
      }
    }
    
    @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/mine/device/MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$2 extends DialogLifecycleCallback<CustomDialog> {
      final ItemMyDeviceBinding $itemView;
      
      MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$2(ItemMyDeviceBinding param2ItemMyDeviceBinding) {}
      
      public void onDismiss(CustomDialog param2CustomDialog) {
        super.onDismiss((BaseDialog)param2CustomDialog);
        this.$itemView.swipeLayout.close(true);
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity$DeviceAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;", "<init>", "(Lcom/ltwoo/estep/module/mine/device/MyDeviceListActivity$DeviceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemMyDeviceBinding binding;
    
    final MyDeviceListActivity.DeviceAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemMyDeviceBinding param1ItemMyDeviceBinding) {
      super((View)param1ItemMyDeviceBinding.getRoot());
      this.binding = param1ItemMyDeviceBinding;
    }
    
    public final ItemMyDeviceBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/mine/device/MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$1 extends OnBindView<CustomDialog> {
    final MyDeviceBean.DataBean $item;
    
    final MyDeviceListActivity this$0;
    
    MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$1(MyDeviceBean.DataBean param1DataBean, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, MyDeviceListActivity param1MyDeviceListActivity, MyDeviceBean.DataBean param1DataBean, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
      String str = param1DataBean.number;
      Intrinsics.checkNotNullExpressionValue(str, "number");
      param1MyDeviceListActivity.relieveEquipment(str);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      MyDeviceListActivity myDeviceListActivity = MyDeviceListActivity.this;
      MyDeviceBean.DataBean dataBean = this.$item;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(myDeviceListActivity.getString(R.string.unbinding_device_hint));
      textView.setGravity(17);
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$1$$ExternalSyntheticLambda1(param1CustomDialog, myDeviceListActivity, dataBean));
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/mine/device/MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$2 extends DialogLifecycleCallback<CustomDialog> {
    final ItemMyDeviceBinding $itemView;
    
    MyDeviceListActivity$DeviceAdapter$onBindViewHolder$4$2(ItemMyDeviceBinding param1ItemMyDeviceBinding) {}
    
    public void onDismiss(CustomDialog param1CustomDialog) {
      super.onDismiss((BaseDialog)param1CustomDialog);
      this.$itemView.swipeLayout.close(true);
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/device/MyDeviceListActivity$getMyEquipmentList$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/mine/device/MyDeviceBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MyDeviceListActivity$getMyEquipmentList$1 extends RxSubscriber<MyDeviceBean> {
    final MyDeviceListActivity this$0;
    
    MyDeviceListActivity$getMyEquipmentList$1() {
      super((Context)param1MyDeviceListActivity, true);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(MyDeviceBean param1MyDeviceBean) {
      if (param1MyDeviceBean != null) {
        MyDeviceListActivity myDeviceListActivity = MyDeviceListActivity.this;
        if (param1MyDeviceBean.code == 200) {
          List<MyDeviceBean.DataBean> list = param1MyDeviceBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          if (!list.isEmpty()) {
            List<MyDeviceBean.DataBean> list1 = param1MyDeviceBean.data;
            Intrinsics.checkNotNullExpressionValue(list1, "data");
            MyDeviceListActivity.DeviceAdapter deviceAdapter = new MyDeviceListActivity.DeviceAdapter(list1);
            (MyDeviceListActivity.access$getBinding(myDeviceListActivity)).rvDevice.setAdapter((RecyclerView.Adapter)deviceAdapter);
          } else {
            MyDeviceListActivity.DeviceAdapter deviceAdapter = new MyDeviceListActivity.DeviceAdapter(new ArrayList<>());
            (MyDeviceListActivity.access$getBinding(myDeviceListActivity)).rvDevice.setAdapter((RecyclerView.Adapter)deviceAdapter);
            deviceAdapter.setStateViewLayout((Context)myDeviceListActivity, R.layout.find_device_empty_view);
          } 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/mine/device/MyDeviceListActivity$relieveEquipment$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class MyDeviceListActivity$relieveEquipment$1 extends RxSubscriber<BaseBean> {
    final MyDeviceListActivity this$0;
    
    MyDeviceListActivity$relieveEquipment$1() {
      super((Context)param1MyDeviceListActivity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        Context context;
        MyDeviceListActivity myDeviceListActivity = MyDeviceListActivity.this;
        int i = param1BaseBean.code;
        if (i != 200) {
          Context context1;
          String str;
          if (i != 202) {
            context1 = (Context)myDeviceListActivity;
            str = myDeviceListActivity.getString(R.string.unbinding_the_device_failed);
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
          String str = context.getString(R.string.unbinding_the_device_success);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context1, str);
          context.getMyEquipmentList();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\mine\device\MyDeviceListActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */