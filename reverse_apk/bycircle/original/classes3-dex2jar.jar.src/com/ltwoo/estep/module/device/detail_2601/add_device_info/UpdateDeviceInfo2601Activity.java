package com.ltwoo.estep.module.device.detail_2601.add_device_info;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.aigestudio.wheelpicker.WheelPicker;
import com.blankj.utilcode.util.AdaptScreenUtils;
import com.blankj.utilcode.util.ClickUtils;
import com.bumptech.glide.Glide;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingActivity;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.databinding.Act2601AddDeviceInfoBinding;
import com.ltwoo.estep.databinding.ItemMenuBinding;
import com.ltwoo.estep.module.mine.MenuBean;
import com.ltwoo.estep.module.mine.device.DeviceDetailBean;
import com.ltwoo.estep.utils.ExtensionsKt;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.TimeUnit;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

@Metadata(d1 = {"\000.\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\020\016\n\002\b\004\n\002\020\002\n\002\b\002\n\002\030\002\n\002\b\b\030\0002\b\022\004\022\0020\0020\001:\001\027B\007¢\006\004\b\003\020\004J\b\020\f\032\0020\rH\026J\020\020\016\032\0020\r2\006\020\017\032\0020\020H\002J\020\020\021\032\0020\r2\006\020\017\032\0020\020H\002J\020\020\022\032\0020\r2\006\020\017\032\0020\020H\002J\b\020\023\032\0020\rH\002J\b\020\024\032\0020\rH\002J\b\020\025\032\0020\rH\026J\b\020\026\032\0020\rH\026R\022\020\005\032\0060\006R\0020\000X.¢\006\002\n\000R\016\020\007\032\0020\bX\016¢\006\002\n\000R\016\020\t\032\0020\bX\016¢\006\002\n\000R\016\020\n\032\0020\bX\016¢\006\002\n\000R\016\020\013\032\0020\bX\016¢\006\002\n\000¨\006\030"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;", "Lcom/ltwoo/estep/base/BaseBindingActivity;", "Lcom/ltwoo/estep/databinding/Act2601AddDeviceInfoBinding;", "<init>", "()V", "menuAdapter", "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;", "dbId", "", "dbcId", "dmId", "id", "initData", "", "getDerailleurBrandList", "tv", "Landroid/widget/TextView;", "getDerailleurBrandCateList", "getDerailleurModelList", "updateEquipment", "getEquipmentDetails", "initView", "initListener", "MenuAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class UpdateDeviceInfo2601Activity extends BaseBindingActivity<Act2601AddDeviceInfoBinding> {
  private String dbId = "";
  
  private String dbcId = "";
  
  private String dmId = "";
  
  private String id = "";
  
  private MenuAdapter menuAdapter;
  
  private final void getDerailleurBrandCateList(TextView paramTextView) {
    String str;
    if (StringsKt.isBlank(this.dbId)) {
      Context context = (Context)this;
      str = getString(R.string.choice_brand_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      return;
    } 
    RetrofitManager.INSTANCE.getService().getDerailleurBrandCateList(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("page", "1"), TuplesKt.to("pageSize", "50"), TuplesKt.to("dbId", this.dbId) })).throttleFirst(1300L, TimeUnit.MILLISECONDS).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1((TextView)str));
  }
  
  private final void getDerailleurBrandList(TextView paramTextView) {
    RetrofitManager.INSTANCE.getService().getDerailleurBrandList(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("page", "1"), TuplesKt.to("pageSize", "50") })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new UpdateDeviceInfo2601Activity$getDerailleurBrandList$1(paramTextView));
  }
  
  private final void getDerailleurModelList(TextView paramTextView) {
    String str;
    if (StringsKt.isBlank(this.dbcId)) {
      Context context = (Context)this;
      str = getString(R.string.choice_type_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      return;
    } 
    RetrofitManager.INSTANCE.getService().getDerailleurModelList(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("page", "1"), TuplesKt.to("pageSize", "50"), TuplesKt.to("dbId", this.dbId), TuplesKt.to("dbcId", this.dbcId) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new UpdateDeviceInfo2601Activity$getDerailleurModelList$1((TextView)str));
  }
  
  private final void getEquipmentDetails() {
    RetrofitManager.INSTANCE.getService().getEquipmentDetails(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("id", this.id) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new UpdateDeviceInfo2601Activity$getEquipmentDetails$1());
  }
  
  private static final void initListener$lambda$0(UpdateDeviceInfo2601Activity paramUpdateDeviceInfo2601Activity, View paramView) {
    paramUpdateDeviceInfo2601Activity.finish();
  }
  
  private static final void initListener$lambda$1(UpdateDeviceInfo2601Activity paramUpdateDeviceInfo2601Activity, View paramView) {
    String str;
    if (StringsKt.isBlank(paramUpdateDeviceInfo2601Activity.dbId)) {
      Context context = (Context)paramUpdateDeviceInfo2601Activity;
      str = paramUpdateDeviceInfo2601Activity.getString(R.string.choice_brand_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      return;
    } 
    if (StringsKt.isBlank(((UpdateDeviceInfo2601Activity)str).dbcId)) {
      Context context = (Context)str;
      str = str.getString(R.string.choice_type_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      return;
    } 
    if (StringsKt.isBlank(((UpdateDeviceInfo2601Activity)str).dmId)) {
      Context context = (Context)str;
      str = str.getString(R.string.choice_bike_model_hint);
      Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
      ExtensionsKt.showToast(context, str);
      return;
    } 
    str.updateEquipment();
  }
  
  private final void updateEquipment() {
    RetrofitManager.INSTANCE.getService().updateEquipment(MapsKt.hashMapOf(new Pair[] { TuplesKt.to("id", this.id), TuplesKt.to("dmId", this.dmId) })).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new UpdateDeviceInfo2601Activity$updateEquipment$1());
  }
  
  public void initData() {
    ((Act2601AddDeviceInfoBinding)getBinding()).include.tvTitle.setText(getString(R.string.device_information));
    String str = getIntent().getStringExtra("deviceId");
    Intrinsics.checkNotNull(str);
    this.id = str;
    ((Act2601AddDeviceInfoBinding)getBinding()).rvMenu.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager((Context)this));
    this.menuAdapter = new MenuAdapter(CollectionsKt.arrayListOf((Object[])new MenuBean[] { new MenuBean(1, R.drawable.menu_device, getString(R.string.menu_brand), "", R.drawable.ic_down), new MenuBean(2, R.drawable.menu_bike, getString(R.string.menu_type), "", R.drawable.ic_down), new MenuBean(3, R.drawable.menu_gear, getString(R.string.menu_model), "", R.drawable.ic_down) }));
    RecyclerView recyclerView = ((Act2601AddDeviceInfoBinding)getBinding()).rvMenu;
    MenuAdapter menuAdapter2 = this.menuAdapter;
    MenuAdapter menuAdapter1 = menuAdapter2;
    if (menuAdapter2 == null) {
      Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
      menuAdapter1 = null;
    } 
    recyclerView.setAdapter((RecyclerView.Adapter)menuAdapter1);
  }
  
  public void initListener() {
    ((Act2601AddDeviceInfoBinding)getBinding()).include.ivBack.setOnClickListener(new UpdateDeviceInfo2601Activity$$ExternalSyntheticLambda0(this));
    ClickUtils.applySingleDebouncing((View)((Act2601AddDeviceInfoBinding)getBinding()).tvSave, 1000L, new UpdateDeviceInfo2601Activity$$ExternalSyntheticLambda1(this));
  }
  
  public void initView() {
    getEquipmentDetails();
  }
  
  @Metadata(d1 = {"\000<\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020!\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\025B\025\022\f\020\005\032\b\022\004\022\0020\0020\006¢\006\004\b\007\020\bJ*\020\t\032\0020\n2\016\020\013\032\n0\003R\0060\000R\0020\0042\006\020\f\032\0020\r2\b\020\016\032\004\030\0010\002H\024J(\020\017\032\n0\003R\0060\000R\0020\0042\006\020\020\032\0020\0212\006\020\022\032\0020\0232\006\020\024\032\0020\rH\024¨\006\026"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/mine/MenuBean;", "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter$VH;", "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;", "data", "", "<init>", "(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Ljava/util/List;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class MenuAdapter extends BaseQuickAdapter<MenuBean, MenuAdapter.VH> {
    final UpdateDeviceInfo2601Activity this$0;
    
    public MenuAdapter(List<MenuBean> param1List) {
      super(param1List);
    }
    
    private static final void onBindViewHolder$lambda$0(UpdateDeviceInfo2601Activity param1UpdateDeviceInfo2601Activity, ItemMenuBinding param1ItemMenuBinding, View param1View) {
      TextView textView = param1ItemMenuBinding.menuValue;
      Intrinsics.checkNotNullExpressionValue(textView, "menuValue");
      param1UpdateDeviceInfo2601Activity.getDerailleurBrandList(textView);
    }
    
    private static final void onBindViewHolder$lambda$1(UpdateDeviceInfo2601Activity param1UpdateDeviceInfo2601Activity, ItemMenuBinding param1ItemMenuBinding, View param1View) {
      TextView textView = param1ItemMenuBinding.menuValue;
      Intrinsics.checkNotNullExpressionValue(textView, "menuValue");
      param1UpdateDeviceInfo2601Activity.getDerailleurBrandCateList(textView);
    }
    
    private static final void onBindViewHolder$lambda$2(UpdateDeviceInfo2601Activity param1UpdateDeviceInfo2601Activity, ItemMenuBinding param1ItemMenuBinding, View param1View) {
      TextView textView = param1ItemMenuBinding.menuValue;
      Intrinsics.checkNotNullExpressionValue(textView, "menuValue");
      param1UpdateDeviceInfo2601Activity.getDerailleurModelList(textView);
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, MenuBean param1MenuBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemMenuBinding itemMenuBinding = param1VH.getBinding();
      TextView textView = itemMenuBinding.menuTitle;
      Intrinsics.checkNotNull(param1MenuBean);
      textView.setText(param1MenuBean.getTitle());
      itemMenuBinding.menuValue.setText(param1MenuBean.getValue());
      Glide.with(getContext()).load(Integer.valueOf(param1MenuBean.getTitleIcon())).into(itemMenuBinding.menuIcon);
      param1Int = param1MenuBean.getType();
      if (param1Int != 1) {
        if (param1Int != 2) {
          if (param1Int == 3)
            ClickUtils.applySingleDebouncing(param1VH.itemView, 200L, new UpdateDeviceInfo2601Activity$MenuAdapter$$ExternalSyntheticLambda2(UpdateDeviceInfo2601Activity.this, itemMenuBinding)); 
        } else {
          ClickUtils.applySingleDebouncing(param1VH.itemView, 200L, new UpdateDeviceInfo2601Activity$MenuAdapter$$ExternalSyntheticLambda1(UpdateDeviceInfo2601Activity.this, itemMenuBinding));
        } 
      } else {
        ClickUtils.applySingleDebouncing(param1VH.itemView, 200L, new UpdateDeviceInfo2601Activity$MenuAdapter$$ExternalSyntheticLambda0(UpdateDeviceInfo2601Activity.this, itemMenuBinding));
      } 
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "<init>", "(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMenuBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemMenuBinding binding;
      
      final UpdateDeviceInfo2601Activity.MenuAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemMenuBinding param2ItemMenuBinding) {
        super((View)param2ItemMenuBinding.getRoot());
        this.binding = param2ItemMenuBinding;
      }
      
      public final ItemMenuBinding getBinding() {
        return this.binding;
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "<init>", "(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemMenuBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemMenuBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemMenuBinding binding;
    
    final UpdateDeviceInfo2601Activity.MenuAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemMenuBinding param1ItemMenuBinding) {
      super((View)param1ItemMenuBinding.getRoot());
      this.binding = param1ItemMenuBinding;
    }
    
    public final ItemMenuBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1 extends RxSubscriber<DerailleurBrandCateBean> {
    final TextView $tv;
    
    final UpdateDeviceInfo2601Activity this$0;
    
    UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1(TextView param1TextView) {
      super((Context)param1UpdateDeviceInfo2601Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DerailleurBrandCateBean param1DerailleurBrandCateBean) {
      if (param1DerailleurBrandCateBean != null) {
        UpdateDeviceInfo2601Activity updateDeviceInfo2601Activity = UpdateDeviceInfo2601Activity.this;
        TextView textView = this.$tv;
        if (param1DerailleurBrandCateBean.code == 200) {
          List<DerailleurBrandCateBean.DataBean> list = param1DerailleurBrandCateBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          if (!list.isEmpty()) {
            list = new ArrayList<>();
            List<DerailleurBrandCateBean.DataBean> list1 = param1DerailleurBrandCateBean.data;
            Intrinsics.checkNotNullExpressionValue(list1, "data");
            Iterator<DerailleurBrandCateBean.DataBean> iterator = list1.iterator();
            while (iterator.hasNext())
              list.add(((DerailleurBrandCateBean.DataBean)iterator.next()).name); 
            CustomDialog.build().setMaskColor(updateDeviceInfo2601Activity.getColor(R.color.dialogMaskColor)).setCustomView(new UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1$_onNext$1$2(updateDeviceInfo2601Activity, textView, param1DerailleurBrandCateBean, R.layout.dialog_menu)).setAlignBaseViewGravity((View)textView, 80).setBaseViewMarginTop(AdaptScreenUtils.pt2Px(10.0F)).show();
          } else {
            Context context = (Context)updateDeviceInfo2601Activity;
            String str = updateDeviceInfo2601Activity.getString(R.string.currently_no_data);
            Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
            ExtensionsKt.showToast(context, str);
          } 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1$_onNext$1$2", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1$_onNext$1$2 extends OnBindView<CustomDialog> {
      final DerailleurBrandCateBean $t;
      
      final TextView $tv;
      
      final ArrayList<String> $wpData;
      
      final UpdateDeviceInfo2601Activity this$0;
      
      UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1$_onNext$1$2(UpdateDeviceInfo2601Activity param1UpdateDeviceInfo2601Activity, TextView param1TextView, DerailleurBrandCateBean param1DerailleurBrandCateBean, int param1Int) {
        super(param1Int);
      }
      
      private static final void onBind$lambda$2$lambda$0(TextView param1TextView, WheelPicker param1WheelPicker, UpdateDeviceInfo2601Activity param1UpdateDeviceInfo2601Activity, DerailleurBrandCateBean param1DerailleurBrandCateBean, CustomDialog param1CustomDialog, View param1View) {
        WheelPicker wheelPicker;
        param1TextView.setText(String.valueOf(param1WheelPicker.getData().get(param1WheelPicker.getCurrentItemPosition())));
        param1UpdateDeviceInfo2601Activity.dbcId = String.valueOf(((DerailleurBrandCateBean.DataBean)param1DerailleurBrandCateBean.data.get(param1WheelPicker.getCurrentItemPosition())).id);
        param1UpdateDeviceInfo2601Activity.dmId = "";
        UpdateDeviceInfo2601Activity.MenuAdapter menuAdapter2 = param1UpdateDeviceInfo2601Activity.menuAdapter;
        param1WheelPicker = null;
        UpdateDeviceInfo2601Activity.MenuAdapter menuAdapter1 = menuAdapter2;
        if (menuAdapter2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
          menuAdapter1 = null;
        } 
        ((MenuBean)menuAdapter1.getItems().get(2)).setValue("");
        menuAdapter1 = param1UpdateDeviceInfo2601Activity.menuAdapter;
        if (menuAdapter1 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
          wheelPicker = param1WheelPicker;
        } 
        wheelPicker.notifyItemChanged(2);
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
      }
      
      private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
      }
      
      public void onBind(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1View);
        ArrayList<String> arrayList = this.$wpData;
        UpdateDeviceInfo2601Activity updateDeviceInfo2601Activity = UpdateDeviceInfo2601Activity.this;
        TextView textView = this.$tv;
        DerailleurBrandCateBean derailleurBrandCateBean = this.$t;
        WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
        wheelPicker.setData(arrayList);
        ((TextView)param1View.findViewById(R.id.menu_title)).setText(updateDeviceInfo2601Activity.getString(R.string.menu_type));
        ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1$_onNext$1$2$$ExternalSyntheticLambda0(textView, wheelPicker, updateDeviceInfo2601Activity, derailleurBrandCateBean, param1CustomDialog));
        ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1$_onNext$1$2$$ExternalSyntheticLambda1(param1CustomDialog));
      }
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1$_onNext$1$2", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1$_onNext$1$2 extends OnBindView<CustomDialog> {
    final DerailleurBrandCateBean $t;
    
    final TextView $tv;
    
    final ArrayList<String> $wpData;
    
    final UpdateDeviceInfo2601Activity this$0;
    
    UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1$_onNext$1$2(UpdateDeviceInfo2601Activity param1UpdateDeviceInfo2601Activity, TextView param1TextView, DerailleurBrandCateBean param1DerailleurBrandCateBean, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(TextView param1TextView, WheelPicker param1WheelPicker, UpdateDeviceInfo2601Activity param1UpdateDeviceInfo2601Activity, DerailleurBrandCateBean param1DerailleurBrandCateBean, CustomDialog param1CustomDialog, View param1View) {
      WheelPicker wheelPicker;
      param1TextView.setText(String.valueOf(param1WheelPicker.getData().get(param1WheelPicker.getCurrentItemPosition())));
      param1UpdateDeviceInfo2601Activity.dbcId = String.valueOf(((DerailleurBrandCateBean.DataBean)param1DerailleurBrandCateBean.data.get(param1WheelPicker.getCurrentItemPosition())).id);
      param1UpdateDeviceInfo2601Activity.dmId = "";
      UpdateDeviceInfo2601Activity.MenuAdapter menuAdapter2 = param1UpdateDeviceInfo2601Activity.menuAdapter;
      param1WheelPicker = null;
      UpdateDeviceInfo2601Activity.MenuAdapter menuAdapter1 = menuAdapter2;
      if (menuAdapter2 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
        menuAdapter1 = null;
      } 
      ((MenuBean)menuAdapter1.getItems().get(2)).setValue("");
      menuAdapter1 = param1UpdateDeviceInfo2601Activity.menuAdapter;
      if (menuAdapter1 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
        wheelPicker = param1WheelPicker;
      } 
      wheelPicker.notifyItemChanged(2);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      ArrayList<String> arrayList = this.$wpData;
      UpdateDeviceInfo2601Activity updateDeviceInfo2601Activity = UpdateDeviceInfo2601Activity.this;
      TextView textView = this.$tv;
      DerailleurBrandCateBean derailleurBrandCateBean = this.$t;
      WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
      wheelPicker.setData(arrayList);
      ((TextView)param1View.findViewById(R.id.menu_title)).setText(updateDeviceInfo2601Activity.getString(R.string.menu_type));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1$_onNext$1$2$$ExternalSyntheticLambda0(textView, wheelPicker, updateDeviceInfo2601Activity, derailleurBrandCateBean, param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1$_onNext$1$2$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandList$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandList;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class UpdateDeviceInfo2601Activity$getDerailleurBrandList$1 extends RxSubscriber<DerailleurBrandList> {
    final TextView $tv;
    
    final UpdateDeviceInfo2601Activity this$0;
    
    UpdateDeviceInfo2601Activity$getDerailleurBrandList$1(TextView param1TextView) {
      super((Context)param1UpdateDeviceInfo2601Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DerailleurBrandList param1DerailleurBrandList) {
      if (param1DerailleurBrandList != null) {
        UpdateDeviceInfo2601Activity updateDeviceInfo2601Activity = UpdateDeviceInfo2601Activity.this;
        TextView textView = this.$tv;
        if (param1DerailleurBrandList.code == 200) {
          ArrayList<String> arrayList = new ArrayList();
          List<DerailleurBrandList.DataBean> list = param1DerailleurBrandList.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          Iterator<DerailleurBrandList.DataBean> iterator = list.iterator();
          while (iterator.hasNext())
            arrayList.add(((DerailleurBrandList.DataBean)iterator.next()).name); 
          CustomDialog.build().setMaskColor(updateDeviceInfo2601Activity.getColor(R.color.dialogMaskColor)).setCustomView(new UpdateDeviceInfo2601Activity$getDerailleurBrandList$1$_onNext$1$2(updateDeviceInfo2601Activity, textView, param1DerailleurBrandList, R.layout.dialog_menu)).setAlignBaseViewGravity((View)textView, 80).setBaseViewMarginTop(AdaptScreenUtils.pt2Px(10.0F)).show();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandList$1$_onNext$1$2", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class UpdateDeviceInfo2601Activity$getDerailleurBrandList$1$_onNext$1$2 extends OnBindView<CustomDialog> {
      final DerailleurBrandList $t;
      
      final TextView $tv;
      
      final ArrayList<String> $wpData;
      
      final UpdateDeviceInfo2601Activity this$0;
      
      UpdateDeviceInfo2601Activity$getDerailleurBrandList$1$_onNext$1$2(UpdateDeviceInfo2601Activity param1UpdateDeviceInfo2601Activity, TextView param1TextView, DerailleurBrandList param1DerailleurBrandList, int param1Int) {
        super(param1Int);
      }
      
      private static final void onBind$lambda$2$lambda$0(TextView param1TextView, WheelPicker param1WheelPicker, UpdateDeviceInfo2601Activity param1UpdateDeviceInfo2601Activity, DerailleurBrandList param1DerailleurBrandList, CustomDialog param1CustomDialog, View param1View) {
        DerailleurBrandList derailleurBrandList;
        param1TextView.setText(String.valueOf(param1WheelPicker.getData().get(param1WheelPicker.getCurrentItemPosition())));
        param1UpdateDeviceInfo2601Activity.dbId = String.valueOf(((DerailleurBrandList.DataBean)param1DerailleurBrandList.data.get(param1WheelPicker.getCurrentItemPosition())).id);
        param1UpdateDeviceInfo2601Activity.dbcId = "";
        param1UpdateDeviceInfo2601Activity.dmId = "";
        UpdateDeviceInfo2601Activity.MenuAdapter menuAdapter3 = param1UpdateDeviceInfo2601Activity.menuAdapter;
        param1DerailleurBrandList = null;
        UpdateDeviceInfo2601Activity.MenuAdapter menuAdapter2 = menuAdapter3;
        if (menuAdapter3 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
          menuAdapter2 = null;
        } 
        ((MenuBean)menuAdapter2.getItems().get(0)).setValue(param1TextView.getText().toString());
        menuAdapter2 = param1UpdateDeviceInfo2601Activity.menuAdapter;
        UpdateDeviceInfo2601Activity.MenuAdapter menuAdapter1 = menuAdapter2;
        if (menuAdapter2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
          menuAdapter1 = null;
        } 
        ((MenuBean)menuAdapter1.getItems().get(1)).setValue("");
        menuAdapter2 = param1UpdateDeviceInfo2601Activity.menuAdapter;
        menuAdapter1 = menuAdapter2;
        if (menuAdapter2 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
          menuAdapter1 = null;
        } 
        ((MenuBean)menuAdapter1.getItems().get(2)).setValue("");
        menuAdapter1 = param1UpdateDeviceInfo2601Activity.menuAdapter;
        if (menuAdapter1 == null) {
          Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
          derailleurBrandList = param1DerailleurBrandList;
        } 
        derailleurBrandList.notifyDataSetChanged();
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
      }
      
      private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
      }
      
      public void onBind(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1View);
        ArrayList<String> arrayList = this.$wpData;
        UpdateDeviceInfo2601Activity updateDeviceInfo2601Activity = UpdateDeviceInfo2601Activity.this;
        TextView textView = this.$tv;
        DerailleurBrandList derailleurBrandList = this.$t;
        WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
        wheelPicker.setData(arrayList);
        ((TextView)param1View.findViewById(R.id.menu_title)).setText(updateDeviceInfo2601Activity.getString(R.string.menu_brand));
        ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new UpdateDeviceInfo2601Activity$getDerailleurBrandList$1$_onNext$1$2$$ExternalSyntheticLambda0(textView, wheelPicker, updateDeviceInfo2601Activity, derailleurBrandList, param1CustomDialog));
        ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new UpdateDeviceInfo2601Activity$getDerailleurBrandList$1$_onNext$1$2$$ExternalSyntheticLambda1(param1CustomDialog));
      }
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandList$1$_onNext$1$2", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class UpdateDeviceInfo2601Activity$getDerailleurBrandList$1$_onNext$1$2 extends OnBindView<CustomDialog> {
    final DerailleurBrandList $t;
    
    final TextView $tv;
    
    final ArrayList<String> $wpData;
    
    final UpdateDeviceInfo2601Activity this$0;
    
    UpdateDeviceInfo2601Activity$getDerailleurBrandList$1$_onNext$1$2(UpdateDeviceInfo2601Activity param1UpdateDeviceInfo2601Activity, TextView param1TextView, DerailleurBrandList param1DerailleurBrandList, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(TextView param1TextView, WheelPicker param1WheelPicker, UpdateDeviceInfo2601Activity param1UpdateDeviceInfo2601Activity, DerailleurBrandList param1DerailleurBrandList, CustomDialog param1CustomDialog, View param1View) {
      DerailleurBrandList derailleurBrandList;
      param1TextView.setText(String.valueOf(param1WheelPicker.getData().get(param1WheelPicker.getCurrentItemPosition())));
      param1UpdateDeviceInfo2601Activity.dbId = String.valueOf(((DerailleurBrandList.DataBean)param1DerailleurBrandList.data.get(param1WheelPicker.getCurrentItemPosition())).id);
      param1UpdateDeviceInfo2601Activity.dbcId = "";
      param1UpdateDeviceInfo2601Activity.dmId = "";
      UpdateDeviceInfo2601Activity.MenuAdapter menuAdapter3 = param1UpdateDeviceInfo2601Activity.menuAdapter;
      param1DerailleurBrandList = null;
      UpdateDeviceInfo2601Activity.MenuAdapter menuAdapter2 = menuAdapter3;
      if (menuAdapter3 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
        menuAdapter2 = null;
      } 
      ((MenuBean)menuAdapter2.getItems().get(0)).setValue(param1TextView.getText().toString());
      menuAdapter2 = param1UpdateDeviceInfo2601Activity.menuAdapter;
      UpdateDeviceInfo2601Activity.MenuAdapter menuAdapter1 = menuAdapter2;
      if (menuAdapter2 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
        menuAdapter1 = null;
      } 
      ((MenuBean)menuAdapter1.getItems().get(1)).setValue("");
      menuAdapter2 = param1UpdateDeviceInfo2601Activity.menuAdapter;
      menuAdapter1 = menuAdapter2;
      if (menuAdapter2 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
        menuAdapter1 = null;
      } 
      ((MenuBean)menuAdapter1.getItems().get(2)).setValue("");
      menuAdapter1 = param1UpdateDeviceInfo2601Activity.menuAdapter;
      if (menuAdapter1 == null) {
        Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
        derailleurBrandList = param1DerailleurBrandList;
      } 
      derailleurBrandList.notifyDataSetChanged();
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      ArrayList<String> arrayList = this.$wpData;
      UpdateDeviceInfo2601Activity updateDeviceInfo2601Activity = UpdateDeviceInfo2601Activity.this;
      TextView textView = this.$tv;
      DerailleurBrandList derailleurBrandList = this.$t;
      WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
      wheelPicker.setData(arrayList);
      ((TextView)param1View.findViewById(R.id.menu_title)).setText(updateDeviceInfo2601Activity.getString(R.string.menu_brand));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new UpdateDeviceInfo2601Activity$getDerailleurBrandList$1$_onNext$1$2$$ExternalSyntheticLambda0(textView, wheelPicker, updateDeviceInfo2601Activity, derailleurBrandList, param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new UpdateDeviceInfo2601Activity$getDerailleurBrandList$1$_onNext$1$2$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurModelList$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurModelBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class UpdateDeviceInfo2601Activity$getDerailleurModelList$1 extends RxSubscriber<DerailleurModelBean> {
    final TextView $tv;
    
    final UpdateDeviceInfo2601Activity this$0;
    
    UpdateDeviceInfo2601Activity$getDerailleurModelList$1(TextView param1TextView) {
      super((Context)param1UpdateDeviceInfo2601Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DerailleurModelBean param1DerailleurModelBean) {
      if (param1DerailleurModelBean != null) {
        UpdateDeviceInfo2601Activity updateDeviceInfo2601Activity = UpdateDeviceInfo2601Activity.this;
        TextView textView = this.$tv;
        if (param1DerailleurModelBean.code == 200) {
          List<DerailleurModelBean.DataBean> list = param1DerailleurModelBean.data;
          Intrinsics.checkNotNullExpressionValue(list, "data");
          if (!list.isEmpty()) {
            list = new ArrayList<>();
            List<DerailleurModelBean.DataBean> list1 = param1DerailleurModelBean.data;
            Intrinsics.checkNotNullExpressionValue(list1, "data");
            Iterator<DerailleurModelBean.DataBean> iterator = list1.iterator();
            while (iterator.hasNext())
              list.add(((DerailleurModelBean.DataBean)iterator.next()).name); 
            CustomDialog.build().setMaskColor(updateDeviceInfo2601Activity.getColor(R.color.dialogMaskColor)).setCustomView(new UpdateDeviceInfo2601Activity$getDerailleurModelList$1$_onNext$1$2(updateDeviceInfo2601Activity, textView, param1DerailleurModelBean, R.layout.dialog_menu)).setAlignBaseViewGravity((View)textView, 80).setBaseViewMarginTop(AdaptScreenUtils.pt2Px(10.0F)).show();
          } else {
            Context context = (Context)updateDeviceInfo2601Activity;
            String str = updateDeviceInfo2601Activity.getString(R.string.currently_no_data);
            Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
            ExtensionsKt.showToast(context, str);
          } 
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
    
    @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurModelList$1$_onNext$1$2", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class UpdateDeviceInfo2601Activity$getDerailleurModelList$1$_onNext$1$2 extends OnBindView<CustomDialog> {
      final DerailleurModelBean $t;
      
      final TextView $tv;
      
      final ArrayList<String> $wpData;
      
      final UpdateDeviceInfo2601Activity this$0;
      
      UpdateDeviceInfo2601Activity$getDerailleurModelList$1$_onNext$1$2(UpdateDeviceInfo2601Activity param1UpdateDeviceInfo2601Activity, TextView param1TextView, DerailleurModelBean param1DerailleurModelBean, int param1Int) {
        super(param1Int);
      }
      
      private static final void onBind$lambda$2$lambda$0(TextView param1TextView, WheelPicker param1WheelPicker, UpdateDeviceInfo2601Activity param1UpdateDeviceInfo2601Activity, DerailleurModelBean param1DerailleurModelBean, CustomDialog param1CustomDialog, View param1View) {
        param1TextView.setText(String.valueOf(param1WheelPicker.getData().get(param1WheelPicker.getCurrentItemPosition())));
        param1UpdateDeviceInfo2601Activity.dmId = String.valueOf(((DerailleurModelBean.DataBean)param1DerailleurModelBean.data.get(param1WheelPicker.getCurrentItemPosition())).id);
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
      }
      
      private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1CustomDialog);
        param1CustomDialog.dismiss();
      }
      
      public void onBind(CustomDialog param1CustomDialog, View param1View) {
        Intrinsics.checkNotNull(param1View);
        ArrayList<String> arrayList = this.$wpData;
        UpdateDeviceInfo2601Activity updateDeviceInfo2601Activity = UpdateDeviceInfo2601Activity.this;
        TextView textView = this.$tv;
        DerailleurModelBean derailleurModelBean = this.$t;
        WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
        wheelPicker.setData(arrayList);
        ((TextView)param1View.findViewById(R.id.menu_title)).setText(updateDeviceInfo2601Activity.getString(R.string.choice_speed));
        ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new UpdateDeviceInfo2601Activity$getDerailleurModelList$1$_onNext$1$2$$ExternalSyntheticLambda0(textView, wheelPicker, updateDeviceInfo2601Activity, derailleurModelBean, param1CustomDialog));
        ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new UpdateDeviceInfo2601Activity$getDerailleurModelList$1$_onNext$1$2$$ExternalSyntheticLambda1(param1CustomDialog));
      }
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurModelList$1$_onNext$1$2", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class UpdateDeviceInfo2601Activity$getDerailleurModelList$1$_onNext$1$2 extends OnBindView<CustomDialog> {
    final DerailleurModelBean $t;
    
    final TextView $tv;
    
    final ArrayList<String> $wpData;
    
    final UpdateDeviceInfo2601Activity this$0;
    
    UpdateDeviceInfo2601Activity$getDerailleurModelList$1$_onNext$1$2(UpdateDeviceInfo2601Activity param1UpdateDeviceInfo2601Activity, TextView param1TextView, DerailleurModelBean param1DerailleurModelBean, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(TextView param1TextView, WheelPicker param1WheelPicker, UpdateDeviceInfo2601Activity param1UpdateDeviceInfo2601Activity, DerailleurModelBean param1DerailleurModelBean, CustomDialog param1CustomDialog, View param1View) {
      param1TextView.setText(String.valueOf(param1WheelPicker.getData().get(param1WheelPicker.getCurrentItemPosition())));
      param1UpdateDeviceInfo2601Activity.dmId = String.valueOf(((DerailleurModelBean.DataBean)param1DerailleurModelBean.data.get(param1WheelPicker.getCurrentItemPosition())).id);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      ArrayList<String> arrayList = this.$wpData;
      UpdateDeviceInfo2601Activity updateDeviceInfo2601Activity = UpdateDeviceInfo2601Activity.this;
      TextView textView = this.$tv;
      DerailleurModelBean derailleurModelBean = this.$t;
      WheelPicker wheelPicker = (WheelPicker)param1View.findViewById(R.id.wp_menu);
      wheelPicker.setData(arrayList);
      ((TextView)param1View.findViewById(R.id.menu_title)).setText(updateDeviceInfo2601Activity.getString(R.string.choice_speed));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new UpdateDeviceInfo2601Activity$getDerailleurModelList$1$_onNext$1$2$$ExternalSyntheticLambda0(textView, wheelPicker, updateDeviceInfo2601Activity, derailleurModelBean, param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new UpdateDeviceInfo2601Activity$getDerailleurModelList$1$_onNext$1$2$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getEquipmentDetails$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class UpdateDeviceInfo2601Activity$getEquipmentDetails$1 extends RxSubscriber<DeviceDetailBean> {
    final UpdateDeviceInfo2601Activity this$0;
    
    UpdateDeviceInfo2601Activity$getEquipmentDetails$1() {
      super((Context)param1UpdateDeviceInfo2601Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(DeviceDetailBean param1DeviceDetailBean) {
      if (param1DeviceDetailBean != null) {
        UpdateDeviceInfo2601Activity updateDeviceInfo2601Activity = UpdateDeviceInfo2601Activity.this;
        if (param1DeviceDetailBean.code == 200) {
          UpdateDeviceInfo2601Activity.MenuAdapter menuAdapter4 = updateDeviceInfo2601Activity.menuAdapter;
          UpdateDeviceInfo2601Activity.MenuAdapter menuAdapter3 = null;
          UpdateDeviceInfo2601Activity.MenuAdapter menuAdapter2 = menuAdapter4;
          if (menuAdapter4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
            menuAdapter2 = null;
          } 
          ((MenuBean)menuAdapter2.getItems().get(0)).setValue(param1DeviceDetailBean.data.dbName);
          menuAdapter4 = updateDeviceInfo2601Activity.menuAdapter;
          menuAdapter2 = menuAdapter4;
          if (menuAdapter4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
            menuAdapter2 = null;
          } 
          ((MenuBean)menuAdapter2.getItems().get(1)).setValue(param1DeviceDetailBean.data.dbcName);
          menuAdapter4 = updateDeviceInfo2601Activity.menuAdapter;
          menuAdapter2 = menuAdapter4;
          if (menuAdapter4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
            menuAdapter2 = null;
          } 
          ((MenuBean)menuAdapter2.getItems().get(2)).setValue(param1DeviceDetailBean.data.dmName);
          updateDeviceInfo2601Activity.dbId = String.valueOf(param1DeviceDetailBean.data.dbId);
          updateDeviceInfo2601Activity.dbcId = String.valueOf(param1DeviceDetailBean.data.dbcId);
          updateDeviceInfo2601Activity.dmId = String.valueOf(param1DeviceDetailBean.data.dmId);
          UpdateDeviceInfo2601Activity.MenuAdapter menuAdapter1 = updateDeviceInfo2601Activity.menuAdapter;
          if (menuAdapter1 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("menuAdapter");
            menuAdapter1 = menuAdapter3;
          } 
          menuAdapter1.notifyDataSetChanged();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$updateEquipment$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class UpdateDeviceInfo2601Activity$updateEquipment$1 extends RxSubscriber<BaseBean> {
    final UpdateDeviceInfo2601Activity this$0;
    
    UpdateDeviceInfo2601Activity$updateEquipment$1() {
      super((Context)param1UpdateDeviceInfo2601Activity, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        UpdateDeviceInfo2601Activity updateDeviceInfo2601Activity = UpdateDeviceInfo2601Activity.this;
        if (param1BaseBean.code == 200) {
          Context context = (Context)updateDeviceInfo2601Activity;
          String str = updateDeviceInfo2601Activity.getString(R.string.success);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(context, str);
          updateDeviceInfo2601Activity.finish();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2601\add_device_info\UpdateDeviceInfo2601Activity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */