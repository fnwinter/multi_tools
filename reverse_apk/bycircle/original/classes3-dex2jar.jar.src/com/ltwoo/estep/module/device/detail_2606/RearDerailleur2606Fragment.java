package com.ltwoo.estep.module.device.detail_2606;

import android.content.Context;
import android.text.Editable;
import android.text.TextWatcher;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatSeekBar;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import com.angcyo.tablayout.DslTabLayout;
import com.blankj.utilcode.util.ClickUtils;
import com.blankj.utilcode.util.LogUtils;
import com.blankj.utilcode.util.NumberUtils;
import com.blankj.utilcode.util.ThreadUtils;
import com.blankj.utilcode.util.VibrateUtils;
import com.chad.library.adapter4.BaseQuickAdapter;
import com.clj.fastble.BleManager;
import com.clj.fastble.callback.BleWriteCallback;
import com.clj.fastble.data.BleDevice;
import com.clj.fastble.exception.BleException;
import com.clj.fastble.utils.HexUtil;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.dialogs.WaitDialog;
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.interfaces.DialogLifecycleCallback;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.api.RetrofitManager;
import com.ltwoo.estep.base.BaseBean;
import com.ltwoo.estep.base.BaseBindingFragment;
import com.ltwoo.estep.base.RxSubscriber;
import com.ltwoo.estep.ble.BleAnswerEvent;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.Command_2601;
import com.ltwoo.estep.ble.InstructChar;
import com.ltwoo.estep.databinding.Frag2601RearBinding;
import com.ltwoo.estep.databinding.ItemSetWireDistanceBinding;
import com.ltwoo.estep.module.device.detail_2601.CusWireDistanceBean;
import com.ltwoo.estep.module.device.detail_2601.event.DefaultGearDistanceEvent;
import com.ltwoo.estep.module.device.detail_2601.event.DisConnectBleTimeEvent;
import com.ltwoo.estep.module.device.detail_2601.event.SetGearEvent;
import com.ltwoo.estep.module.device.detail_2601.fragment.FineTuningControlType;
import com.ltwoo.estep.utils.EditTextUtil;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.ltwoo.estep.utils.RxTimerUtil;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.StringsKt;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

@Metadata(d1 = {"\000v\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\013\n\000\n\002\020\b\n\002\b\003\n\002\020\016\n\002\b\002\n\002\030\002\n\002\030\002\n\002\b\t\n\002\020 \n\002\b\002\n\002\020\002\n\000\n\002\030\002\n\002\b\005\n\002\020\007\n\002\b\b\n\002\030\002\n\002\b\013\n\002\030\002\n\002\b\n\n\002\030\002\n\000\n\002\030\002\n\002\b\004\n\002\030\002\n\002\b\002\030\0002\b\022\004\022\0020\0020\001:\001MB\007¢\006\004\b\003\020\004J\020\020\034\032\0020\0352\006\020\036\032\0020\037H\007J\b\020 \032\0020\035H\026J\020\020\034\032\0020\0352\006\020\036\032\0020.H\007J\020\020/\032\0020\0352\006\0200\032\0020\fH\002J\b\0201\032\0020\035H\002J\020\0202\032\0020\0352\006\0203\032\0020\bH\002J\020\0204\032\0020\0352\006\0200\032\0020\fH\002J\022\0205\032\0020\0352\b\b\002\0206\032\0020\006H\002J\020\0207\032\0020\0352\006\0203\032\0020\bH\002J&\0208\032\0020\0352\n\0209\032\0060:R\0020\0002\006\020;\032\0020\b2\b\b\002\0206\032\0020\006H\002J\016\020<\032\0020\0352\006\020=\032\0020\fJ\006\020>\032\0020\035J\016\020?\032\0020\0352\006\020@\032\0020\fJ\b\020A\032\0020\035H\026J\b\020B\032\0020\035H\026J\032\020C\032\0020\0022\006\020D\032\0020E2\b\020F\032\004\030\0010GH\024J\b\020H\032\0020\035H\027J\b\020I\032\0020\035H\002J\020\020J\032\0020\0352\006\020K\032\0020LH\002R\016\020\005\032\0020\006X\016¢\006\002\n\000R\016\020\007\032\0020\bX\016¢\006\002\n\000R\016\020\t\032\0020\bX\016¢\006\002\n\000R\016\020\n\032\0020\bX\016¢\006\002\n\000R\016\020\013\032\0020\fX\016¢\006\002\n\000R\016\020\r\032\0020\fX\016¢\006\002\n\000R*\020\016\032\022\022\004\022\0020\f0\017j\b\022\004\022\0020\f`\020X\016¢\006\016\n\000\032\004\b\021\020\022\"\004\b\023\020\024R\016\020\025\032\0020\bX\016¢\006\002\n\000R\016\020\026\032\0020\006X\016¢\006\002\n\000R\016\020\027\032\0020\006X\016¢\006\002\n\000R\016\020\030\032\0020\006X\016¢\006\002\n\000R\024\020\031\032\b\022\004\022\0020\f0\032X\016¢\006\002\n\000R\016\020\033\032\0020\006X\016¢\006\002\n\000R*\020!\032\022\022\004\022\0020\f0\017j\b\022\004\022\0020\f`\020X\016¢\006\016\n\000\032\004\b\"\020\022\"\004\b#\020\024R\032\020$\032\0020%X\016¢\006\016\n\000\032\004\b&\020'\"\004\b(\020)R\032\020*\032\0020%X\016¢\006\016\n\000\032\004\b+\020'\"\004\b,\020)R\016\020-\032\0020\006X\016¢\006\002\n\000¨\006N"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;", "Lcom/ltwoo/estep/base/BaseBindingFragment;", "Lcom/ltwoo/estep/databinding/Frag2601RearBinding;", "<init>", "()V", "isSingleFineTuning", "", "currentGear", "", "bikeGear", "GEAR_NUM", "dbcId", "", "dmId", "wireItems", "Ljava/util/ArrayList;", "Lkotlin/collections/ArrayList;", "getWireItems", "()Ljava/util/ArrayList;", "setWireItems", "(Ljava/util/ArrayList;)V", "wireItemNum", "isNewSpeed", "isNewBikeType", "needBinding", "defaultGearList", "", "isFirstAllFineTuning", "onGetMessage", "", "event", "Lcom/ltwoo/estep/module/device/detail_2601/event/DefaultGearDistanceEvent;", "initView", "originalWireItems", "getOriginalWireItems", "setOriginalWireItems", "allFineTuningMaxValue", "", "getAllFineTuningMaxValue", "()F", "setAllFineTuningMaxValue", "(F)V", "allFineTuningMinValue", "getAllFineTuningMinValue", "setAllFineTuningMinValue", "useOriginal", "Lcom/ltwoo/estep/ble/BleAnswerEvent;", "setAllFineTuningDeviationValue", "str", "setWireDistanceAndGetGear", "setDeviceBikeType", "result", "changeUIToSeekBar", "setNetDataToDevice", "needFinishActivity", "getWireDistance", "setWireDistanceToDevice", "mAdapter", "Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$SetWireDistanceAdapter;", "speed", "addEquipment", "version", "getDeviceGearNum", "saveShiftNum", "shiftNum", "onDestroy", "lazyLoad", "onCreateViewBinding", "inflater", "Landroid/view/LayoutInflater;", "parent", "Landroid/view/ViewGroup;", "initListener", "getAllFineTuningData", "fineTuning", "type", "Lcom/ltwoo/estep/module/device/detail_2601/fragment/FineTuningControlType;", "SetWireDistanceAdapter", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class RearDerailleur2606Fragment extends BaseBindingFragment<Frag2601RearBinding> {
  private int GEAR_NUM;
  
  private float allFineTuningMaxValue;
  
  private float allFineTuningMinValue;
  
  private int bikeGear;
  
  private int currentGear = 1;
  
  private String dbcId = "";
  
  private List<String> defaultGearList = CollectionsKt.emptyList();
  
  private String dmId = "";
  
  private boolean isFirstAllFineTuning = true;
  
  private boolean isNewBikeType;
  
  private boolean isNewSpeed;
  
  private boolean isSingleFineTuning = true;
  
  private boolean needBinding;
  
  private ArrayList<String> originalWireItems = new ArrayList<>();
  
  private boolean useOriginal = true;
  
  private int wireItemNum;
  
  private ArrayList<String> wireItems = new ArrayList<>();
  
  private final void changeUIToSeekBar(String paramString) {
    Float float_2;
    String str1 = paramString.substring(paramString.length() - 12, paramString.length() - 8);
    Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
    String str2 = paramString.substring(paramString.length() - 8, paramString.length() - 4);
    Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
    int i = Integer.parseInt(str2, 16);
    paramString = paramString.substring(paramString.length() - 14, paramString.length() - 12);
    Intrinsics.checkNotNullExpressionValue(paramString, "substring(...)");
    boolean bool = Intrinsics.areEqual(paramString, "01");
    float f1 = Integer.parseInt(str1, 16);
    float f2 = 100;
    f1 /= f2;
    StringBuilder stringBuilder = new StringBuilder();
    if (bool) {
      this("+");
    } else {
      this("-");
    } 
    str2 = stringBuilder.append(f1).toString();
    ViewBinding viewBinding2 = getBinding();
    Intrinsics.checkNotNull(viewBinding2);
    ((Frag2601RearBinding)viewBinding2).tvWireDistance.setText(String.valueOf(i / f2));
    viewBinding2 = getBinding();
    Intrinsics.checkNotNull(viewBinding2);
    ((Frag2601RearBinding)viewBinding2).tvBackFineTuningValue.setText(str2);
    int j = this.currentGear;
    if (j == 1) {
      if (bool) {
        viewBinding2 = (ViewBinding)this.wireItems.get(0);
        Intrinsics.checkNotNullExpressionValue(viewBinding2, "get(...)");
        f1 = Float.parseFloat((String)viewBinding2) - f1;
      } else {
        viewBinding2 = (ViewBinding)this.wireItems.get(0);
        Intrinsics.checkNotNullExpressionValue(viewBinding2, "get(...)");
        f1 = Float.parseFloat((String)viewBinding2) + f1;
      } 
      Double double_ = Double.valueOf(f1 + 5.0D);
    } else {
      viewBinding2 = (ViewBinding)this.wireItems.get(j - 2);
      Intrinsics.checkNotNullExpressionValue(viewBinding2, "get(...)");
      float_1 = Float.valueOf(Float.parseFloat((String)viewBinding2));
    } 
    j = this.currentGear;
    if (j == this.bikeGear) {
      Double double_ = Double.valueOf(0.0D);
    } else {
      str1 = this.wireItems.get(j);
      Intrinsics.checkNotNullExpressionValue(str1, "get(...)");
      float_2 = Float.valueOf(Float.parseFloat(str1));
    } 
    Float float_3 = float_1;
    f1 = float_3.floatValue();
    Float float_1 = float_2;
    float f3 = float_1.floatValue();
    Log.e("FineTuneRange", "Fine-tune max: " + (f1 * f2) + "   Fine-tune min: " + (f3 * f2));
    Log.e("ActualLength", String.valueOf(i));
    Log.e("Deviation", str2);
    ViewBinding viewBinding3 = getBinding();
    Intrinsics.checkNotNull(viewBinding3);
    ((Frag2601RearBinding)viewBinding3).sbFineTuning.setMax((int)(float_3.floatValue() * f2));
    viewBinding3 = getBinding();
    Intrinsics.checkNotNull(viewBinding3);
    ((Frag2601RearBinding)viewBinding3).sbFineTuning.setMin((int)(float_1.floatValue() * f2));
    ViewBinding viewBinding1 = getBinding();
    Intrinsics.checkNotNull(viewBinding1);
    ((Frag2601RearBinding)viewBinding1).sbFineTuning.setProgress(i);
  }
  
  private final void fineTuning(FineTuningControlType paramFineTuningControlType) {
    Fragment fragment;
    if (this.isSingleFineTuning) {
      int i = WhenMappings.$EnumSwitchMapping$0[paramFineTuningControlType.ordinal()];
      if (i != 1) {
        if (i == 2) {
          i = this.currentGear;
          if (i != this.bikeGear) {
            paramFineTuningControlType = (FineTuningControlType)this.wireItems.get(i - 1);
            Intrinsics.checkNotNullExpressionValue(paramFineTuningControlType, "get(...)");
            float f = Float.parseFloat(ExtensionsKt.getNoMoreThanTwoDigits(Float.parseFloat((String)paramFineTuningControlType) - 0.1F, true));
            paramFineTuningControlType = (FineTuningControlType)this.wireItems.get(this.currentGear);
            Intrinsics.checkNotNullExpressionValue(paramFineTuningControlType, "get(...)");
            if (f > Float.parseFloat((String)paramFineTuningControlType)) {
              BleTool bleTool = BleTool.INSTANCE;
              String str2 = InstructChar.getSEND_HEAD();
              String str1 = Command_2601.INSTANCE.getC_43420040BF();
              BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
            } else {
              Fragment fragment1 = (Fragment)this;
              String str = getString(R.string.cannot_be_less_than_the_distance_of_the_next_gear);
              Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
              ExtensionsKt.showToast(fragment1, str);
            } 
          } else {
            ViewBinding viewBinding = getBinding();
            Intrinsics.checkNotNull(viewBinding);
            if (Intrinsics.areEqual(((Frag2601RearBinding)viewBinding).tvBackFineTuningValue.getText().toString(), "+0.0")) {
              fragment = (Fragment)this;
              String str = getString(R.string.minimum_stay_distance_reached);
              Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
              ExtensionsKt.showToast(fragment, str);
            } else {
              BleTool bleTool = BleTool.INSTANCE;
              String str2 = InstructChar.getSEND_HEAD();
              String str1 = Command_2601.INSTANCE.getC_43420040BF();
              BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
            } 
          } 
        } else {
          throw new NoWhenBranchMatchedException();
        } 
      } else {
        i = this.currentGear;
        if (i == 1) {
          ViewBinding viewBinding = getBinding();
          Intrinsics.checkNotNull(viewBinding);
          if (Intrinsics.areEqual(((Frag2601RearBinding)viewBinding).tvBackFineTuningValue.getText().toString(), "+5.0")) {
            Fragment fragment1 = (Fragment)this;
            String str = getString(R.string.maximum_pull_distance_reached);
            Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
            ExtensionsKt.showToast(fragment1, str);
          } else {
            BleTool bleTool = BleTool.INSTANCE;
            String str1 = InstructChar.getSEND_HEAD();
            String str2 = Command_2601.INSTANCE.getC_43460040BF();
            BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
          } 
        } else {
          paramFineTuningControlType = (FineTuningControlType)this.wireItems.get(i - 1);
          Intrinsics.checkNotNullExpressionValue(paramFineTuningControlType, "get(...)");
          float f = Float.parseFloat(ExtensionsKt.getNoMoreThanTwoDigits(Float.parseFloat((String)paramFineTuningControlType) + 0.1F, true));
          paramFineTuningControlType = (FineTuningControlType)this.wireItems.get(this.currentGear - 2);
          Intrinsics.checkNotNullExpressionValue(paramFineTuningControlType, "get(...)");
          if (f < Float.parseFloat((String)paramFineTuningControlType)) {
            BleTool bleTool = BleTool.INSTANCE;
            String str1 = InstructChar.getSEND_HEAD();
            String str2 = Command_2601.INSTANCE.getC_43460040BF();
            BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
          } else {
            fragment = (Fragment)this;
            String str = getString(R.string.do_not_exceed_the_distance_of_the_previous_gear);
            Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
            ExtensionsKt.showToast(fragment, str);
          } 
        } 
      } 
    } else {
      int i = WhenMappings.$EnumSwitchMapping$0[fragment.ordinal()];
      String str = "00";
      if (i != 1) {
        if (i == 2) {
          ViewBinding viewBinding = getBinding();
          Intrinsics.checkNotNull(viewBinding);
          i = ((Frag2601RearBinding)viewBinding).sbFineTuning.getProgress() - 10;
          if (i < -((int)((this.allFineTuningMinValue - 0.1D) * 100))) {
            Fragment fragment1 = (Fragment)this;
            String str1 = getString(R.string.minimum_stay_distance_reached);
            Intrinsics.checkNotNullExpressionValue(str1, "getString(...)");
            ExtensionsKt.showToast(fragment1, str1);
          } else {
            if (i >= 0)
              str = "01"; 
            String str1 = Integer.toHexString(Math.abs(i));
            Intrinsics.checkNotNullExpressionValue(str1, "toHexString(...)");
            str1 = str1.toUpperCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
            str1 = ExtensionsKt.addZeroForNum(str1, 4);
            BleTool bleTool = BleTool.INSTANCE;
            String str3 = InstructChar.getSEND_HEAD();
            String str2 = Command_2601.INSTANCE.getC_435403();
            BleTool.sendInstruct$default(bleTool, str3 + str2 + str + str1 + "40BF", null, null, 6, null);
          } 
        } else {
          throw new NoWhenBranchMatchedException();
        } 
      } else {
        ViewBinding viewBinding = getBinding();
        Intrinsics.checkNotNull(viewBinding);
        i = ((Frag2601RearBinding)viewBinding).sbFineTuning.getProgress() + 10;
        if (i > (int)((this.allFineTuningMaxValue - 0.1D) * 100)) {
          Fragment fragment1 = (Fragment)this;
          str = getString(R.string.maximum_pull_distance_reached);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(fragment1, str);
        } else {
          if (i >= 0)
            str = "01"; 
          String str1 = Integer.toHexString(Math.abs(i));
          Intrinsics.checkNotNullExpressionValue(str1, "toHexString(...)");
          str1 = str1.toUpperCase(Locale.ROOT);
          Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
          String str3 = ExtensionsKt.addZeroForNum(str1, 4);
          BleTool bleTool = BleTool.INSTANCE;
          String str2 = InstructChar.getSEND_HEAD();
          str1 = Command_2601.INSTANCE.getC_435403();
          BleTool.sendInstruct$default(bleTool, str2 + str1 + str + str3 + "40BF", null, null, 6, null);
        } 
      } 
    } 
  }
  
  private final void getAllFineTuningData() {
    WaitDialog.show(getString(R.string.loading));
    this.originalWireItems.clear();
    RxTimerUtil.cancel();
    RxTimerUtil.interval(150L, new RearDerailleur2606Fragment$$ExternalSyntheticLambda12(new Ref.IntRef(), this));
  }
  
  private static final void getAllFineTuningData$lambda$14(Ref.IntRef paramIntRef, RearDerailleur2606Fragment paramRearDerailleur2606Fragment) {
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD();
    String str2 = Command_2601.INSTANCE.getC_474701();
    String str3 = Integer.toHexString(paramIntRef.element);
    Intrinsics.checkNotNullExpressionValue(str3, "toHexString(...)");
    str3 = str3.toUpperCase(Locale.ROOT);
    Intrinsics.checkNotNullExpressionValue(str3, "toUpperCase(...)");
    BleTool.sendInstruct$default(bleTool, str1 + str2 + "0" + str3 + "E0C1", null, null, 6, null);
    if (paramIntRef.element == paramRearDerailleur2606Fragment.bikeGear - 1) {
      RxTimerUtil.cancel();
      ThreadUtils.runOnUiThreadDelayed(new RearDerailleur2606Fragment$$ExternalSyntheticLambda2(), 120L);
    } 
    paramIntRef.element++;
  }
  
  private static final void getAllFineTuningData$lambda$14$lambda$13() {
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD();
    String str1 = Command_2601.INSTANCE.getC_47510040BF();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
  }
  
  private static final void getDeviceGearNum$lambda$4() {
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD();
    String str1 = Command_2601.INSTANCE.getC_47540040BF();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
  }
  
  private final void getWireDistance(int paramInt) {
    RxTimerUtil.interval(150L, new RearDerailleur2606Fragment$$ExternalSyntheticLambda11(new Ref.IntRef(), paramInt));
  }
  
  private static final void getWireDistance$lambda$2(Ref.IntRef paramIntRef, int paramInt) {
    BleTool bleTool = BleTool.INSTANCE;
    String str1 = InstructChar.getSEND_HEAD();
    String str2 = Integer.toHexString(paramIntRef.element * 3);
    Intrinsics.checkNotNullExpressionValue(str2, "toHexString(...)");
    str2 = str2.toUpperCase(Locale.ROOT);
    Intrinsics.checkNotNullExpressionValue(str2, "toUpperCase(...)");
    BleTool.sendInstruct$default(bleTool, str1 + "474C010" + str2 + "0C40", null, null, 6, null);
    if (paramIntRef.element == paramInt - 1)
      RxTimerUtil.cancel(); 
    paramIntRef.element++;
  }
  
  private static final void initListener$lambda$10(RearDerailleur2606Fragment paramRearDerailleur2606Fragment) {
    VibrateUtils.vibrate(15L);
    paramRearDerailleur2606Fragment.fineTuning(FineTuningControlType.ADD);
  }
  
  private static final void initListener$lambda$11(RearDerailleur2606Fragment paramRearDerailleur2606Fragment, View paramView) {
    VibrateUtils.vibrate(15L);
    paramRearDerailleur2606Fragment.fineTuning(FineTuningControlType.ADD);
  }
  
  private static final Unit initListener$lambda$12(RearDerailleur2606Fragment paramRearDerailleur2606Fragment, int paramInt1, int paramInt2, boolean paramBoolean1, boolean paramBoolean2) {
    boolean bool;
    if (paramInt2 == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    paramRearDerailleur2606Fragment.isSingleFineTuning = bool;
    if (paramBoolean2 && !paramBoolean1)
      if (bool) {
        BleTool bleTool = BleTool.INSTANCE;
        String str1 = InstructChar.getSEND_HEAD();
        String str2 = Command_2601.INSTANCE.getC_4B450040BF();
        BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
      } else if (paramRearDerailleur2606Fragment.isFirstAllFineTuning) {
        CustomDialog.build().setMaskColor(paramRearDerailleur2606Fragment.requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new RearDerailleur2606Fragment$initListener$8$1(R.layout.dialog_all_fine_tuning_tip)).setDialogLifecycleCallback(new RearDerailleur2606Fragment$initListener$8$2()).show();
      } else {
        paramRearDerailleur2606Fragment.getAllFineTuningData();
      }  
    if (!paramBoolean1) {
      ViewBinding viewBinding;
      if (paramInt2 == 1) {
        ViewBinding viewBinding1 = paramRearDerailleur2606Fragment.getBinding();
        Intrinsics.checkNotNull(viewBinding1);
        ((Frag2601RearBinding)viewBinding1).gearUp.setImageResource(R.drawable.up_gear_grey);
        viewBinding1 = paramRearDerailleur2606Fragment.getBinding();
        Intrinsics.checkNotNull(viewBinding1);
        ((Frag2601RearBinding)viewBinding1).gearUp.setEnabled(false);
        viewBinding1 = paramRearDerailleur2606Fragment.getBinding();
        Intrinsics.checkNotNull(viewBinding1);
        ((Frag2601RearBinding)viewBinding1).gearDown.setImageResource(R.drawable.down_gear_grey);
        viewBinding1 = paramRearDerailleur2606Fragment.getBinding();
        Intrinsics.checkNotNull(viewBinding1);
        ((Frag2601RearBinding)viewBinding1).gearDown.setEnabled(false);
        viewBinding = paramRearDerailleur2606Fragment.getBinding();
        Intrinsics.checkNotNull(viewBinding);
        ((Frag2601RearBinding)viewBinding).gvBack.setSelectImg(R.drawable.gear_view_select_grey_bg);
      } else {
        ViewBinding viewBinding1 = viewBinding.getBinding();
        Intrinsics.checkNotNull(viewBinding1);
        ((Frag2601RearBinding)viewBinding1).gearUp.setImageResource(R.drawable.up_gear);
        viewBinding1 = viewBinding.getBinding();
        Intrinsics.checkNotNull(viewBinding1);
        ((Frag2601RearBinding)viewBinding1).gearUp.setEnabled(true);
        viewBinding1 = viewBinding.getBinding();
        Intrinsics.checkNotNull(viewBinding1);
        ((Frag2601RearBinding)viewBinding1).gearDown.setImageResource(R.drawable.down_gear);
        viewBinding1 = viewBinding.getBinding();
        Intrinsics.checkNotNull(viewBinding1);
        ((Frag2601RearBinding)viewBinding1).gearDown.setEnabled(true);
        viewBinding = viewBinding.getBinding();
        Intrinsics.checkNotNull(viewBinding);
        ((Frag2601RearBinding)viewBinding).gvBack.setSelectImg(R.drawable.gear_view_select_bg);
      } 
    } 
    return Unit.INSTANCE;
  }
  
  private static final void initListener$lambda$5(RearDerailleur2606Fragment paramRearDerailleur2606Fragment, View paramView) {
    CustomDialog.build().setMaskColor(paramRearDerailleur2606Fragment.requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new RearDerailleur2606Fragment$initListener$1$1(R.layout.dialog_tip)).show();
  }
  
  private static final void initListener$lambda$6(RearDerailleur2606Fragment paramRearDerailleur2606Fragment, View paramView) {
    if (paramRearDerailleur2606Fragment.currentGear <= paramRearDerailleur2606Fragment.bikeGear) {
      VibrateUtils.vibrate(15L);
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD();
      String str2 = Command_2601.INSTANCE.getC_4B550040BF();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
    } 
  }
  
  private static final void initListener$lambda$7(RearDerailleur2606Fragment paramRearDerailleur2606Fragment, View paramView) {
    if (paramRearDerailleur2606Fragment.currentGear > 0) {
      VibrateUtils.vibrate(15L);
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD();
      String str1 = Command_2601.INSTANCE.getC_4B440040BF();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    } 
  }
  
  private static final void initListener$lambda$8(RearDerailleur2606Fragment paramRearDerailleur2606Fragment) {
    VibrateUtils.vibrate(15L);
    paramRearDerailleur2606Fragment.fineTuning(FineTuningControlType.REDUCE);
  }
  
  private static final void initListener$lambda$9(RearDerailleur2606Fragment paramRearDerailleur2606Fragment, View paramView) {
    VibrateUtils.vibrate(15L);
    paramRearDerailleur2606Fragment.fineTuning(FineTuningControlType.REDUCE);
  }
  
  private final void setAllFineTuningDeviationValue(String paramString) {
    double d2 = this.allFineTuningMaxValue;
    double d1 = 100;
    int i = (int)((d2 - 0.1D) * d1);
    int j = (int)((this.allFineTuningMinValue - 0.1D) * d1);
    Log.e("FineTuneRange", "Fine-tune max: " + i + "   Fine-tune min: -" + j);
    String str1 = paramString.substring(paramString.length() - 8, paramString.length() - 4);
    Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
    paramString = paramString.substring(paramString.length() - 10, paramString.length() - 8);
    Intrinsics.checkNotNullExpressionValue(paramString, "substring(...)");
    boolean bool = Intrinsics.areEqual(paramString, "01");
    float f2 = Integer.parseInt(str1, 16);
    float f1 = 100;
    paramString = String.valueOf(f2 / f1);
    StringBuilder stringBuilder = new StringBuilder();
    if (bool) {
      this("+");
    } else {
      this("-");
    } 
    String str2 = stringBuilder.append(paramString).toString();
    Log.e("Deviation", str2);
    ViewBinding viewBinding2 = getBinding();
    Intrinsics.checkNotNull(viewBinding2);
    ((Frag2601RearBinding)viewBinding2).tvBackFineTuningValue.setText(str2);
    paramString = NumberUtils.format(Float.parseFloat(paramString) * f1, 0, true);
    Intrinsics.checkNotNullExpressionValue(paramString, "format(...)");
    i = Integer.parseInt(paramString);
    ViewBinding viewBinding1 = getBinding();
    Intrinsics.checkNotNull(viewBinding1);
    AppCompatSeekBar appCompatSeekBar = ((Frag2601RearBinding)viewBinding1).sbFineTuning;
    if (!bool)
      i = -i; 
    appCompatSeekBar.setProgress(i);
    WaitDialog.dismiss();
  }
  
  private final void setDeviceBikeType(int paramInt) {
    String str1 = Integer.toHexString(this.bikeGear);
    Intrinsics.checkNotNullExpressionValue(str1, "toHexString(...)");
    String str2 = str1.toUpperCase(Locale.ROOT);
    Intrinsics.checkNotNullExpressionValue(str2, "toUpperCase(...)");
    String str3 = this.dbcId;
    boolean bool = Intrinsics.areEqual(str3, "1");
    str1 = "02";
    if (!bool && Intrinsics.areEqual(str3, "2"))
      str1 = "01"; 
    BleTool bleTool = BleTool.INSTANCE;
    str3 = InstructChar.getSEND_HEAD();
    BleTool.sendInstruct$default(bleTool, str3 + "5354060" + str2 + str1 + "000000000C40", new RearDerailleur2606Fragment$setDeviceBikeType$1(paramInt), null, 4, null);
  }
  
  private final void setNetDataToDevice(boolean paramBoolean) {
    ArrayList<CusWireDistanceBean> arrayList = new ArrayList();
    this.wireItems.clear();
    Iterator<String> iterator = this.defaultGearList.iterator();
    for (byte b = 0; iterator.hasNext(); b++) {
      String str = (String)iterator.next();
      if (b)
        CollectionsKt.throwIndexOverflow(); 
      str = str;
      this.wireItems.add(b, str);
      arrayList.add(new CusWireDistanceBean("", str));
    } 
    CollectionsKt.reverse(arrayList);
    setWireDistanceToDevice(new SetWireDistanceAdapter(arrayList), this.bikeGear, paramBoolean);
    if (this.wireItems.size() == this.bikeGear) {
      CollectionsKt.reverse(this.wireItems);
      BleTool bleTool = BleTool.INSTANCE;
      String str2 = InstructChar.getSEND_HEAD();
      String str1 = Command_2601.INSTANCE.getC_4B450040BF();
      BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    } 
  }
  
  private final void setWireDistanceAndGetGear() {
    int i = this.bikeGear;
    if (i != this.GEAR_NUM) {
      String str1 = Integer.toHexString(i);
      Intrinsics.checkNotNullExpressionValue(str1, "toHexString(...)");
      String str2 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str2, "toUpperCase(...)");
      String str3 = this.dbcId;
      boolean bool = Intrinsics.areEqual(str3, "1");
      str1 = "02";
      if (!bool && Intrinsics.areEqual(str3, "2"))
        str1 = "01"; 
      BleTool bleTool = BleTool.INSTANCE;
      str3 = InstructChar.getSEND_HEAD();
      BleTool.sendInstruct$default(bleTool, str3 + "5354060" + str2 + str1 + "000000000C40", new RearDerailleur2606Fragment$setWireDistanceAndGetGear$1(), null, 4, null);
    } else {
      setNetDataToDevice$default(this, false, 1, (Object)null);
    } 
  }
  
  private final void setWireDistanceToDevice(SetWireDistanceAdapter paramSetWireDistanceAdapter, int paramInt, boolean paramBoolean) {
    int i = paramInt % 3;
    if (i != 0) {
      paramInt = paramInt / 3 + 1;
    } else {
      paramInt /= 3;
    } 
    LogUtils.eTag("result", new Object[] { String.valueOf(paramInt) });
    WaitDialog.show(getString(R.string.loading));
    Ref.IntRef intRef = new Ref.IntRef();
    RxTimerUtil.cancel("setWireDistanceToDevice");
    RxTimerUtil.interval(150L, new RearDerailleur2606Fragment$$ExternalSyntheticLambda1(paramSetWireDistanceAdapter, this, intRef, paramInt, i, paramBoolean));
  }
  
  private static final void setWireDistanceToDevice$lambda$3(SetWireDistanceAdapter paramSetWireDistanceAdapter, RearDerailleur2606Fragment paramRearDerailleur2606Fragment, Ref.IntRef paramIntRef, int paramInt1, int paramInt2, boolean paramBoolean) {
    String str2 = ((CusWireDistanceBean)paramSetWireDistanceAdapter.getItems().get(BleTool.INSTANCE.getHardwareGearPosition(paramRearDerailleur2606Fragment.bikeGear, paramIntRef.element * 3))).distance;
    Intrinsics.checkNotNullExpressionValue(str2, "distance");
    double d2 = Double.parseDouble(str2);
    double d1 = 100;
    str2 = Integer.toHexString((int)(d2 * d1));
    Intrinsics.checkNotNullExpressionValue(str2, "toHexString(...)");
    String str3 = str2.toUpperCase(Locale.ROOT);
    Intrinsics.checkNotNullExpressionValue(str3, "toUpperCase(...)");
    if (paramIntRef.element == paramInt1 - 1) {
      if (paramInt2 != 0) {
        str2 = "0";
        if (paramInt2 != 1) {
          if (paramInt2 != 2) {
            str1 = "0";
          } else {
            str1 = ((CusWireDistanceBean)str1.getItems().get(BleTool.INSTANCE.getHardwareGearPosition(paramRearDerailleur2606Fragment.bikeGear, paramIntRef.element * 3 + 1))).distance;
            Intrinsics.checkNotNullExpressionValue(str1, "distance");
            str1 = Integer.toHexString((int)(Double.parseDouble(str1) * d1));
            Intrinsics.checkNotNullExpressionValue(str1, "toHexString(...)");
            str1 = str1.toUpperCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
          } 
          str2 = str1;
          str1 = "0";
        } else {
          str1 = "0";
        } 
      } else {
        str2 = ((CusWireDistanceBean)str1.getItems().get(BleTool.INSTANCE.getHardwareGearPosition(paramRearDerailleur2606Fragment.bikeGear, paramIntRef.element * 3 + 1))).distance;
        Intrinsics.checkNotNullExpressionValue(str2, "distance");
        str2 = Integer.toHexString((int)(Double.parseDouble(str2) * d1));
        Intrinsics.checkNotNullExpressionValue(str2, "toHexString(...)");
        str2 = str2.toUpperCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(str2, "toUpperCase(...)");
        str1 = ((CusWireDistanceBean)str1.getItems().get(BleTool.INSTANCE.getHardwareGearPosition(paramRearDerailleur2606Fragment.bikeGear, paramIntRef.element * 3 + 2))).distance;
        Intrinsics.checkNotNullExpressionValue(str1, "distance");
        str1 = Integer.toHexString((int)(Double.parseDouble(str1) * d1));
        Intrinsics.checkNotNullExpressionValue(str1, "toHexString(...)");
        str1 = str1.toUpperCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
      } 
    } else {
      str2 = ((CusWireDistanceBean)str1.getItems().get(BleTool.INSTANCE.getHardwareGearPosition(paramRearDerailleur2606Fragment.bikeGear, paramIntRef.element * 3 + 1))).distance;
      Intrinsics.checkNotNullExpressionValue(str2, "distance");
      str2 = Integer.toHexString((int)(Double.parseDouble(str2) * d1));
      Intrinsics.checkNotNullExpressionValue(str2, "toHexString(...)");
      str2 = str2.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str2, "toUpperCase(...)");
      str1 = ((CusWireDistanceBean)str1.getItems().get(BleTool.INSTANCE.getHardwareGearPosition(paramRearDerailleur2606Fragment.bikeGear, paramIntRef.element * 3 + 2))).distance;
      Intrinsics.checkNotNullExpressionValue(str1, "distance");
      str1 = Integer.toHexString((int)(Double.parseDouble(str1) * d1));
      Intrinsics.checkNotNullExpressionValue(str1, "toHexString(...)");
      str1 = str1.toUpperCase(Locale.ROOT);
      Intrinsics.checkNotNullExpressionValue(str1, "toUpperCase(...)");
    } 
    str3 = ExtensionsKt.addZeroForNum(str3, 4);
    str2 = ExtensionsKt.addZeroForNum(str2, 4);
    String str1 = ExtensionsKt.addZeroForNum(str1, 4);
    LogUtils.eTag("RxTimerUtil", new Object[] { str3 + "   " + str2 + "   " + str1 + "   " });
    BleTool bleTool = BleTool.INSTANCE;
    String str4 = InstructChar.getSEND_HEAD();
    String str5 = Integer.toHexString(paramIntRef.element * 3);
    Intrinsics.checkNotNullExpressionValue(str5, "toHexString(...)");
    str5 = str5.toUpperCase(Locale.ROOT);
    Intrinsics.checkNotNullExpressionValue(str5, "toUpperCase(...)");
    BleTool.sendInstruct$default(bleTool, str4 + "534C070" + str5 + str3 + str2 + str1 + "0C40", new RearDerailleur2606Fragment$setWireDistanceToDevice$1$1(paramInt1, paramBoolean, paramRearDerailleur2606Fragment), null, 4, null);
  }
  
  public final void addEquipment(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "version");
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    HashMap<Object, Object> hashMap2 = hashMap1;
    BleDevice bleDevice2 = BleTool.INSTANCE.getMBleDevice();
    Intrinsics.checkNotNull(bleDevice2);
    hashMap2.put("snNumber", bleDevice2.getName());
    hashMap2.put("name", "ES-E6002");
    hashMap2.put("version", paramString);
    hashMap2.put("deviceId", InstructChar.INSTANCE.getCHAR_DEVICE_ID());
    hashMap2.put("dmId", this.dmId);
    BleDevice bleDevice1 = BleTool.INSTANCE.getMBleDevice();
    Intrinsics.checkNotNull(bleDevice1);
    hashMap2.put("mac", bleDevice1.getMac());
    RetrofitManager.INSTANCE.getService().addEquipment(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new RearDerailleur2606Fragment$addEquipment$1(requireContext()));
  }
  
  public final float getAllFineTuningMaxValue() {
    return this.allFineTuningMaxValue;
  }
  
  public final float getAllFineTuningMinValue() {
    return this.allFineTuningMinValue;
  }
  
  public final void getDeviceGearNum() {
    ThreadUtils.runOnUiThreadDelayed(new RearDerailleur2606Fragment$$ExternalSyntheticLambda3(), 100L);
  }
  
  public final ArrayList<String> getOriginalWireItems() {
    return this.originalWireItems;
  }
  
  public final ArrayList<String> getWireItems() {
    return this.wireItems;
  }
  
  public void initListener() {
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((Frag2601RearBinding)viewBinding).ivCalibration, 300L, new RearDerailleur2606Fragment$$ExternalSyntheticLambda0(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((Frag2601RearBinding)viewBinding).gearUp, 300L, new RearDerailleur2606Fragment$$ExternalSyntheticLambda4(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ClickUtils.applySingleDebouncing((View)((Frag2601RearBinding)viewBinding).gearDown, 300L, new RearDerailleur2606Fragment$$ExternalSyntheticLambda5(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601RearBinding)viewBinding).ivReduce.setLongClickRepeatListener(new RearDerailleur2606Fragment$$ExternalSyntheticLambda6(this), 200L);
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601RearBinding)viewBinding).ivReduce.setOnClickListener(new RearDerailleur2606Fragment$$ExternalSyntheticLambda7(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601RearBinding)viewBinding).ivAdd.setLongClickRepeatListener(new RearDerailleur2606Fragment$$ExternalSyntheticLambda8(this), 200L);
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601RearBinding)viewBinding).ivAdd.setOnClickListener(new RearDerailleur2606Fragment$$ExternalSyntheticLambda9(this));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    DslTabLayout.observeIndexChange$default(((Frag2601RearBinding)viewBinding).dslFineTuning, null, new RearDerailleur2606Fragment$$ExternalSyntheticLambda10(this), 1, null);
  }
  
  public void initView() {
    EventBus.getDefault().register(this);
    ViewBinding viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    TextView textView = ((Frag2601RearBinding)viewBinding).tvBackFineTuningValue;
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    textView.setText(String.valueOf(((Frag2601RearBinding)viewBinding).sbFineTuning.getProgress()));
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601RearBinding)viewBinding).sbFineTuning.setEnabled(false);
    viewBinding = getBinding();
    Intrinsics.checkNotNull(viewBinding);
    ((Frag2601RearBinding)viewBinding).ivCalibration.setVisibility(0);
    this.bikeGear = requireArguments().getInt("bikeGear", 0);
    this.dbcId = requireArguments().getString("dbcId", "0");
    this.dmId = requireArguments().getString("dmId", "0");
    this.needBinding = requireArguments().getBoolean("needBinding", false);
    if (!Intrinsics.areEqual(requireArguments().getString("defaultGear"), "")) {
      String str = requireArguments().getString("defaultGear");
      Intrinsics.checkNotNull(str);
      this.defaultGearList = ExtensionsKt.stringToList(str);
    } 
    if (AppConfig.getEnvironment() == AppConfig.EnvironmentEnum.DEBUG) {
      viewBinding = getBinding();
      Intrinsics.checkNotNull(viewBinding);
      ((Frag2601RearBinding)viewBinding).tvWireDistance.setVisibility(0);
    } 
  }
  
  public void lazyLoad() {}
  
  protected Frag2601RearBinding onCreateViewBinding(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup) {
    Intrinsics.checkNotNullParameter(paramLayoutInflater, "inflater");
    Frag2601RearBinding frag2601RearBinding = Frag2601RearBinding.inflate(paramLayoutInflater, paramViewGroup, false);
    Intrinsics.checkNotNullExpressionValue(frag2601RearBinding, "inflate(...)");
    return frag2601RearBinding;
  }
  
  public void onDestroy() {
    EventBus.getDefault().unregister(this);
    super.onDestroy();
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onGetMessage(BleAnswerEvent paramBleAnswerEvent) {
    Intrinsics.checkNotNullParameter(paramBleAnswerEvent, "event");
    if (Intrinsics.areEqual(paramBleAnswerEvent.title, "notify")) {
      Log.e(getClass().getName(), paramBleAnswerEvent.content);
      String str2 = paramBleAnswerEvent.content;
      Intrinsics.checkNotNull(str2);
      String str1 = InstructChar.getANSWER_HEAD();
      str1 = str1 + "475406";
      int i = 0;
      boolean bool = false;
      boolean bool1 = StringsKt.startsWith$default(str2, str1, false, 2, null);
      str1 = "01";
      if (bool1) {
        String str4 = str2.substring(str2.length() - 16, str2.length() - 14);
        Intrinsics.checkNotNullExpressionValue(str4, "substring(...)");
        i = Integer.parseInt(str4, 16);
        this.GEAR_NUM = i;
        if (this.bikeGear == 0) {
          this.bikeGear = i;
          EventBus.getDefault().post(new SetGearEvent(this.bikeGear));
        } 
        ViewBinding viewBinding = getBinding();
        Intrinsics.checkNotNull(viewBinding);
        ((Frag2601RearBinding)viewBinding).gvBack.setMaxNum(this.bikeGear);
        str2 = str2.substring(str2.length() - 14, str2.length() - 12);
        Intrinsics.checkNotNullExpressionValue(str2, "substring(...)");
        String str3 = this.dbcId;
        if (Intrinsics.areEqual(str3, "1") || !Intrinsics.areEqual(str3, "2"))
          str1 = "02"; 
        if (this.bikeGear != this.GEAR_NUM)
          bool = true; 
        this.isNewSpeed = bool;
        this.isNewBikeType = Intrinsics.areEqual(str2, str1) ^ true;
        LogUtils.eTag("isNewSpeed", new Object[] { String.valueOf(this.isNewSpeed) });
        LogUtils.eTag("isNewBikeType", new Object[] { String.valueOf(this.isNewBikeType) });
        LogUtils.eTag("bikeGear", new Object[] { String.valueOf(this.bikeGear) });
        if ((this.needBinding || this.isNewSpeed) && !this.defaultGearList.isEmpty()) {
          if (this.needBinding) {
            setWireDistanceAndGetGear();
          } else if (this.isNewSpeed || this.isNewBikeType) {
            CustomDialog.build().setMaskColor(requireContext().getColor(R.color.dialogMaskColor)).setCustomView(new RearDerailleur2606Fragment$onGetMessage$1(R.layout.dialog_new_speed)).show();
          } 
        } else {
          i = this.bikeGear;
          if (i % 3 != 0) {
            i = i / 3 + 1;
          } else {
            i /= 3;
          } 
          LogUtils.eTag("result", new Object[] { String.valueOf(i) });
          if (this.isNewBikeType) {
            setDeviceBikeType(i);
          } else {
            getWireDistance(i);
          } 
        } 
      } else {
        BleTool bleTool;
        str1 = InstructChar.getANSWER_HEAD();
        if (StringsKt.startsWith$default(str2, str1 + "4B4507", false, 2, null)) {
          str1 = str2.substring(str2.length() - 16, str2.length() - 14);
          Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
          this.currentGear = this.bikeGear - Integer.parseInt(str1, 16);
          ViewBinding viewBinding = getBinding();
          Intrinsics.checkNotNull(viewBinding);
          ((Frag2601RearBinding)viewBinding).gvBack.setSelectGear(this.currentGear);
          viewBinding = getBinding();
          Intrinsics.checkNotNull(viewBinding);
          ((Frag2601RearBinding)viewBinding).tvBackGear.setText(String.valueOf(this.currentGear));
          changeUIToSeekBar(str2);
          bleTool = BleTool.INSTANCE;
          String str3 = InstructChar.getSEND_HEAD();
          String str4 = Command_2601.INSTANCE.getC_47420040BF();
          BleTool.sendInstruct$default(bleTool, str3 + str4, null, null, 6, null);
          WaitDialog.dismiss();
        } else {
          str1 = InstructChar.getANSWER_HEAD();
          str1 = InstructChar.getANSWER_HEAD();
          if (StringsKt.startsWith$default((String)bleTool, str1 + "4B5507", false, 2, null) || StringsKt.startsWith$default((String)bleTool, str1 + "4B4407", false, 2, null)) {
            str1 = bleTool.substring(bleTool.length() - 18, bleTool.length() - 16);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            if (Intrinsics.areEqual(str1, "00")) {
              BleTool bleTool1 = BleTool.INSTANCE;
              i = this.bikeGear;
              String str3 = bleTool.substring(bleTool.length() - 16, bleTool.length() - 14);
              Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
              this.currentGear = bleTool1.changeHardwareGear2ShowGear(i, Integer.parseInt(str3, 16));
              ViewBinding viewBinding = getBinding();
              Intrinsics.checkNotNull(viewBinding);
              ((Frag2601RearBinding)viewBinding).gvBack.setSelectGear(this.currentGear);
              viewBinding = getBinding();
              Intrinsics.checkNotNull(viewBinding);
              ((Frag2601RearBinding)viewBinding).tvBackGear.setText(String.valueOf(this.currentGear));
              changeUIToSeekBar((String)bleTool);
            } 
            return;
          } 
          str1 = InstructChar.getANSWER_HEAD();
          str1 = InstructChar.getANSWER_HEAD();
          if (StringsKt.startsWith$default((String)bleTool, str1 + "434607", false, 2, null) || StringsKt.startsWith$default((String)bleTool, str1 + "434207", false, 2, null)) {
            str1 = bleTool.substring(bleTool.length() - 18, bleTool.length() - 16);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            if (Intrinsics.areEqual(str1, "00")) {
              str1 = bleTool.substring(bleTool.length() - 8, bleTool.length() - 4);
              Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
              str1 = ExtensionsKt.getNoMoreThanTwoDigits$default(Integer.parseInt(str1, 16) / 100, false, 2, null);
              this.wireItems.set(this.currentGear - 1, str1);
              changeUIToSeekBar((String)bleTool);
            } 
            return;
          } 
          str1 = InstructChar.getANSWER_HEAD();
          if (StringsKt.startsWith$default((String)bleTool, str1 + "474C07", false, 2, null)) {
            str1 = bleTool.substring(bleTool.length() - 16, bleTool.length() - 12);
            Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
            String str3 = bleTool.substring(bleTool.length() - 12, bleTool.length() - 8);
            Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
            str = bleTool.substring(bleTool.length() - 8, bleTool.length() - 4);
            Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
            float f2 = Integer.parseInt(str1, 16);
            float f1 = 100;
            str1 = ExtensionsKt.getNoMoreThanTwoDigits$default(f2 / f1, false, 2, null);
            str3 = ExtensionsKt.getNoMoreThanTwoDigits$default(Integer.parseInt(str3, 16) / f1, false, 2, null);
            str = ExtensionsKt.getNoMoreThanTwoDigits$default(Integer.parseInt(str, 16) / f1, false, 2, null);
            if (this.wireItems.size() < this.bikeGear)
              this.wireItems.add(this.wireItemNum * 3, str1); 
            if (this.wireItems.size() < this.bikeGear)
              this.wireItems.add(this.wireItemNum * 3 + 1, str3); 
            if (this.wireItems.size() < this.bikeGear)
              this.wireItems.add(this.wireItemNum * 3 + 2, str); 
            this.wireItemNum++;
            if (this.wireItems.size() == this.bikeGear) {
              CollectionsKt.reverse(this.wireItems);
              for (String str : this.wireItems) {
                if (i < 0)
                  CollectionsKt.throwIndexOverflow(); 
                str = str;
                Log.e("wireItems：", i + "  " + str);
                i++;
              } 
              BleTool bleTool1 = BleTool.INSTANCE;
              str1 = InstructChar.getSEND_HEAD();
              str = Command_2601.INSTANCE.getC_4B450040BF();
              BleTool.sendInstruct$default(bleTool1, str1 + str, null, null, 6, null);
            } 
          } else {
            str1 = InstructChar.getANSWER_HEAD();
            if (StringsKt.startsWith$default(str, str1 + "475606", false, 2, null)) {
              if (this.needBinding) {
                str1 = str.substring(str.length() - 12, str.length() - 10);
                Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
                String str3 = str.substring(str.length() - 14, str.length() - 12);
                Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
                str = str.substring(str.length() - 16, str.length() - 14);
                Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
                i = Integer.parseInt(str);
                int k = Integer.parseInt(str3);
                int j = Integer.parseInt(str1);
                addEquipment("v" + i + "." + k + "." + j);
              } else {
                getDeviceGearNum();
              } 
            } else {
              str1 = InstructChar.getANSWER_HEAD();
              if (StringsKt.startsWith$default(str, str1 + "474F", false, 2, null)) {
                str1 = str.substring(str.length() - 12, str.length() - 4);
                Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
                if (AppConfig.getAppState() == AppConfig.AppStateEnum.ONLINE_LOGIN)
                  saveShiftNum(String.valueOf(Integer.parseInt(str1, 16))); 
              } else {
                str1 = InstructChar.getANSWER_HEAD();
                if (StringsKt.startsWith$default(str, str1 + "4751", false, 2, null)) {
                  str1 = str.substring(str.length() - 12, str.length() - 10);
                  Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
                  if (Intrinsics.areEqual(str1, "00")) {
                    float f2;
                    ArrayList<String> arrayList = this.originalWireItems;
                    arrayList = (ArrayList<String>)arrayList.get(arrayList.size() - 1);
                    Intrinsics.checkNotNullExpressionValue(arrayList, "get(...)");
                    float f1 = Float.parseFloat((String)arrayList);
                    arrayList = (ArrayList<String>)this.wireItems.get(0);
                    Intrinsics.checkNotNullExpressionValue(arrayList, "get(...)");
                    if (f1 == Float.parseFloat((String)arrayList)) {
                      bool = true;
                    } else {
                      bool = false;
                    } 
                    this.useOriginal = bool;
                    if (bool) {
                      arrayList = this.originalWireItems;
                      arrayList = (ArrayList<String>)arrayList.get(arrayList.size() - 1);
                      Intrinsics.checkNotNullExpressionValue(arrayList, "get(...)");
                      f2 = Float.parseFloat((String)arrayList);
                      arrayList = this.originalWireItems;
                      arrayList = (ArrayList<String>)arrayList.get(arrayList.size() - 2);
                      Intrinsics.checkNotNullExpressionValue(arrayList, "get(...)");
                      f1 = Float.parseFloat((String)arrayList);
                    } else {
                      arrayList = (ArrayList<String>)this.wireItems.get(0);
                      Intrinsics.checkNotNullExpressionValue(arrayList, "get(...)");
                      f2 = Float.parseFloat((String)arrayList);
                      arrayList = this.originalWireItems;
                      arrayList = (ArrayList<String>)arrayList.get(arrayList.size() - 2);
                      Intrinsics.checkNotNullExpressionValue(arrayList, "get(...)");
                      f1 = Float.parseFloat((String)arrayList);
                    } 
                    this.allFineTuningMaxValue = f2 - f1;
                    arrayList = (ArrayList<String>)this.originalWireItems.get(1);
                    Intrinsics.checkNotNullExpressionValue(arrayList, "get(...)");
                    f1 = Float.parseFloat((String)arrayList);
                    this.allFineTuningMinValue = f1;
                    if (this.allFineTuningMaxValue > 5.1D)
                      this.allFineTuningMaxValue = 5.1F; 
                    if (f1 > 5.1D)
                      this.allFineTuningMinValue = 5.1F; 
                    ViewBinding viewBinding2 = getBinding();
                    Intrinsics.checkNotNull(viewBinding2);
                    AppCompatSeekBar appCompatSeekBar = ((Frag2601RearBinding)viewBinding2).sbFineTuning;
                    double d2 = this.allFineTuningMinValue;
                    double d1 = 100;
                    appCompatSeekBar.setMin(-((int)((d2 - 0.1D) * d1)));
                    ViewBinding viewBinding1 = getBinding();
                    Intrinsics.checkNotNull(viewBinding1);
                    ((Frag2601RearBinding)viewBinding1).sbFineTuning.setMax((int)((this.allFineTuningMaxValue - 0.1D) * d1));
                    setAllFineTuningDeviationValue(str);
                  } 
                } else {
                  str1 = InstructChar.getANSWER_HEAD();
                  if (StringsKt.startsWith$default(str, str1 + "474707", false, 2, null)) {
                    str1 = str.substring(str.length() - 18, str.length() - 16);
                    Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
                    if (Intrinsics.areEqual(str1, "00")) {
                      float f;
                      str1 = str.substring(str.length() - 8, str.length() - 4);
                      Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
                      String str3 = str.substring(str.length() - 12, str.length() - 8);
                      Intrinsics.checkNotNullExpressionValue(str3, "substring(...)");
                      str = str.substring(str.length() - 14, str.length() - 12);
                      Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
                      if (Intrinsics.areEqual(str, "01")) {
                        f = Integer.parseInt(str1, 16) - Integer.parseInt(str3, 16);
                      } else {
                        f = Integer.parseInt(str1, 16) + Integer.parseInt(str3, 16);
                      } 
                      f /= 100;
                      this.originalWireItems.add(String.valueOf(f));
                    } 
                  } else {
                    str1 = InstructChar.getANSWER_HEAD();
                    if (StringsKt.startsWith$default(str, str1 + "4354", false, 2, null)) {
                      str1 = str.substring(str.length() - 12, str.length() - 10);
                      Intrinsics.checkNotNullExpressionValue(str1, "substring(...)");
                      if (Intrinsics.areEqual(str1, "00"))
                        setAllFineTuningDeviationValue(str); 
                    } else {
                      str1 = InstructChar.getANSWER_HEAD();
                      if (StringsKt.startsWith$default(str, str1 + "524404", false, 2, null)) {
                        Fragment fragment = (Fragment)this;
                        str = getString(R.string.success);
                        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
                        ExtensionsKt.showToast(fragment, str);
                        requireActivity().finish();
                      } 
                    } 
                  } 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
  }
  
  @Subscribe(threadMode = ThreadMode.MAIN)
  public final void onGetMessage(DefaultGearDistanceEvent paramDefaultGearDistanceEvent) {
    Intrinsics.checkNotNullParameter(paramDefaultGearDistanceEvent, "event");
    BleTool bleTool = BleTool.INSTANCE;
    String str2 = InstructChar.getSEND_HEAD();
    String str1 = Command_2601.INSTANCE.getC_4B510040BF();
    BleTool.sendInstruct$default(bleTool, str2 + str1, null, null, 6, null);
    setNetDataToDevice(true);
  }
  
  public final void saveShiftNum(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "shiftNum");
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    HashMap<Object, Object> hashMap2 = hashMap1;
    BleDevice bleDevice = BleTool.INSTANCE.getMBleDevice();
    Intrinsics.checkNotNull(bleDevice);
    hashMap2.put("snNumber", bleDevice.getName());
    hashMap2.put("forwardDialNum", paramString);
    RetrofitManager.INSTANCE.getService().saveEquipmentData(hashMap1).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe((Observer)new RearDerailleur2606Fragment$saveShiftNum$1(requireContext()));
  }
  
  public final void setAllFineTuningMaxValue(float paramFloat) {
    this.allFineTuningMaxValue = paramFloat;
  }
  
  public final void setAllFineTuningMinValue(float paramFloat) {
    this.allFineTuningMinValue = paramFloat;
  }
  
  public final void setOriginalWireItems(ArrayList<String> paramArrayList) {
    Intrinsics.checkNotNullParameter(paramArrayList, "<set-?>");
    this.originalWireItems = paramArrayList;
  }
  
  public final void setWireItems(ArrayList<String> paramArrayList) {
    Intrinsics.checkNotNullParameter(paramArrayList, "<set-?>");
    this.wireItems = paramArrayList;
  }
  
  @Metadata(d1 = {"\000@\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\002\b\002\n\002\020\b\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\002\b\003\b\004\030\0002\026\022\004\022\0020\002\022\f\022\n0\003R\0060\000R\0020\0040\001:\001\026B\037\022\026\020\005\032\022\022\004\022\0020\0020\006j\b\022\004\022\0020\002`\007¢\006\004\b\b\020\tJ*\020\n\032\0020\0132\016\020\f\032\n0\003R\0060\000R\0020\0042\006\020\r\032\0020\0162\b\020\017\032\004\030\0010\002H\024J(\020\020\032\n0\003R\0060\000R\0020\0042\006\020\021\032\0020\0222\006\020\023\032\0020\0242\006\020\025\032\0020\016H\024¨\006\027"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$SetWireDistanceAdapter;", "Lcom/chad/library/adapter4/BaseQuickAdapter;", "Lcom/ltwoo/estep/module/device/detail_2601/CusWireDistanceBean;", "Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$SetWireDistanceAdapter$VH;", "Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;", "data", "Ljava/util/ArrayList;", "Lkotlin/collections/ArrayList;", "<init>", "(Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;Ljava/util/ArrayList;)V", "onBindViewHolder", "", "holder", "position", "", "item", "onCreateViewHolder", "context", "Landroid/content/Context;", "parent", "Landroid/view/ViewGroup;", "viewType", "VH", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class SetWireDistanceAdapter extends BaseQuickAdapter<CusWireDistanceBean, SetWireDistanceAdapter.VH> {
    final RearDerailleur2606Fragment this$0;
    
    public SetWireDistanceAdapter(ArrayList<CusWireDistanceBean> param1ArrayList) {
      super(param1ArrayList);
    }
    
    protected void onBindViewHolder(VH param1VH, int param1Int, CusWireDistanceBean param1CusWireDistanceBean) {
      Intrinsics.checkNotNullParameter(param1VH, "holder");
      ItemSetWireDistanceBinding itemSetWireDistanceBinding = param1VH.getBinding();
      TextView textView = itemSetWireDistanceBinding.tvGear;
      Intrinsics.checkNotNull(param1CusWireDistanceBean);
      textView.setText(param1CusWireDistanceBean.title);
      if (itemSetWireDistanceBinding.etDistance.getTag() instanceof TextWatcher) {
        EditText editText1 = itemSetWireDistanceBinding.etDistance;
        Object object = itemSetWireDistanceBinding.etDistance.getTag();
        Intrinsics.checkNotNull(object, "null cannot be cast to non-null type android.text.TextWatcher");
        editText1.removeTextChangedListener((TextWatcher)object);
      } 
      itemSetWireDistanceBinding.etDistance.setText(param1CusWireDistanceBean.distance);
      EditText editText = itemSetWireDistanceBinding.etDistance;
      int i = param1VH.getAdapterPosition();
      param1Int = getItems().size();
      boolean bool = true;
      if (i == param1Int - 1)
        bool = false; 
      editText.setEnabled(bool);
      RearDerailleur2606Fragment$SetWireDistanceAdapter$onBindViewHolder$textWatcher$1 rearDerailleur2606Fragment$SetWireDistanceAdapter$onBindViewHolder$textWatcher$1 = new RearDerailleur2606Fragment$SetWireDistanceAdapter$onBindViewHolder$textWatcher$1(param1CusWireDistanceBean, 50, RearDerailleur2606Fragment.this, 0, param1VH, this);
      itemSetWireDistanceBinding.etDistance.addTextChangedListener(rearDerailleur2606Fragment$SetWireDistanceAdapter$onBindViewHolder$textWatcher$1);
      itemSetWireDistanceBinding.etDistance.setTag(rearDerailleur2606Fragment$SetWireDistanceAdapter$onBindViewHolder$textWatcher$1);
    }
    
    protected VH onCreateViewHolder(Context param1Context, ViewGroup param1ViewGroup, int param1Int) {
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1ViewGroup, "parent");
      return new VH(param1ViewGroup, null, 2, null);
    }
    
    @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$SetWireDistanceAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;", "<init>", "(Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$SetWireDistanceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public final class VH extends RecyclerView.ViewHolder {
      private final ItemSetWireDistanceBinding binding;
      
      final RearDerailleur2606Fragment.SetWireDistanceAdapter this$0;
      
      public VH(ViewGroup param2ViewGroup, ItemSetWireDistanceBinding param2ItemSetWireDistanceBinding) {
        super((View)param2ItemSetWireDistanceBinding.getRoot());
        this.binding = param2ItemSetWireDistanceBinding;
      }
      
      public final ItemSetWireDistanceBinding getBinding() {
        return this.binding;
      }
    }
    
    @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\r\n\000\n\002\020\b\n\002\b\005\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J(\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0072\006\020\b\032\0020\0072\006\020\t\032\0020\007H\026J(\020\n\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0072\006\020\013\032\0020\0072\006\020\b\032\0020\007H\026J\020\020\f\032\0020\0032\006\020\004\032\0020\rH\026¨\006\016"}, d2 = {"com/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$SetWireDistanceAdapter$onBindViewHolder$textWatcher$1", "Landroid/text/TextWatcher;", "beforeTextChanged", "", "s", "", "start", "", "count", "after", "onTextChanged", "before", "afterTextChanged", "Landroid/text/Editable;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class RearDerailleur2606Fragment$SetWireDistanceAdapter$onBindViewHolder$textWatcher$1 implements TextWatcher {
      final RearDerailleur2606Fragment.SetWireDistanceAdapter.VH $holder;
      
      final CusWireDistanceBean $item;
      
      final ItemSetWireDistanceBinding $itemView;
      
      final int $max;
      
      final int $min;
      
      final RearDerailleur2606Fragment this$0;
      
      final RearDerailleur2606Fragment.SetWireDistanceAdapter this$1;
      
      RearDerailleur2606Fragment$SetWireDistanceAdapter$onBindViewHolder$textWatcher$1(CusWireDistanceBean param2CusWireDistanceBean, int param2Int1, RearDerailleur2606Fragment param2RearDerailleur2606Fragment, int param2Int2, RearDerailleur2606Fragment.SetWireDistanceAdapter.VH param2VH, RearDerailleur2606Fragment.SetWireDistanceAdapter param2SetWireDistanceAdapter) {}
      
      private static final void afterTextChanged$lambda$0(Editable param2Editable, int param2Int1, ItemSetWireDistanceBinding param2ItemSetWireDistanceBinding, CusWireDistanceBean param2CusWireDistanceBean, RearDerailleur2606Fragment param2RearDerailleur2606Fragment, int param2Int2, RearDerailleur2606Fragment.SetWireDistanceAdapter.VH param2VH, RearDerailleur2606Fragment.SetWireDistanceAdapter param2SetWireDistanceAdapter) {
        Fragment fragment;
        if (!Intrinsics.areEqual(param2Editable.toString(), "")) {
          String str;
          if (Float.parseFloat(param2Editable.toString()) > param2Int1) {
            param2ItemSetWireDistanceBinding.etDistance.setText(String.valueOf(param2Int1));
            param2ItemSetWireDistanceBinding.etDistance.setSelection(String.valueOf(param2Int1).length());
            param2CusWireDistanceBean.distance = "50";
            fragment = (Fragment)param2RearDerailleur2606Fragment;
            str = param2RearDerailleur2606Fragment.getString(R.string.max_value_hint);
            ExtensionsKt.showToast(fragment, str + param2Int1);
          } else if (Float.parseFloat(fragment.toString()) < param2Int2) {
            ((ItemSetWireDistanceBinding)str).etDistance.setText("");
            param2CusWireDistanceBean.distance = "";
            fragment = (Fragment)param2RearDerailleur2606Fragment;
            str = param2RearDerailleur2606Fragment.getString(R.string.min_value_hint);
            Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
            ExtensionsKt.showToast(fragment, str);
          } else if (param2VH.getAdapterPosition() == 0) {
            param2CusWireDistanceBean.distance = fragment.toString();
          } else {
            float f = Float.parseFloat(fragment.toString());
            String str1 = ((CusWireDistanceBean)param2SetWireDistanceAdapter.getItems().get(param2VH.getAdapterPosition() - 1)).distance;
            Intrinsics.checkNotNullExpressionValue(str1, "distance");
            if (f >= Float.parseFloat(str1)) {
              fragment = (Fragment)param2RearDerailleur2606Fragment;
              String str2 = param2RearDerailleur2606Fragment.getString(R.string.set_wire_distance_error_tips);
              Intrinsics.checkNotNullExpressionValue(str2, "getString(...)");
              ExtensionsKt.showToast(fragment, str2);
              ((ItemSetWireDistanceBinding)str).etDistance.setText("");
              param2CusWireDistanceBean.distance = "";
            } else {
              param2CusWireDistanceBean.distance = fragment.toString();
            } 
          } 
        } else {
          param2CusWireDistanceBean.distance = fragment.toString();
        } 
      }
      
      public void afterTextChanged(Editable param2Editable) {
        Intrinsics.checkNotNullParameter(param2Editable, "s");
        this.$item.distance = param2Editable.toString();
        if (!Intrinsics.areEqual(param2Editable.toString(), ""))
          ThreadUtils.runOnUiThreadDelayed(new RearDerailleur2606Fragment$SetWireDistanceAdapter$onBindViewHolder$textWatcher$1$$ExternalSyntheticLambda0(param2Editable, this.$max, this.$itemView, this.$item, this.this$0, this.$min, this.$holder, RearDerailleur2606Fragment.SetWireDistanceAdapter.this), 1000L); 
      }
      
      public void beforeTextChanged(CharSequence param2CharSequence, int param2Int1, int param2Int2, int param2Int3) {
        Intrinsics.checkNotNullParameter(param2CharSequence, "s");
      }
      
      public void onTextChanged(CharSequence param2CharSequence, int param2Int1, int param2Int2, int param2Int3) {
        Intrinsics.checkNotNullParameter(param2CharSequence, "s");
        EditTextUtil.keepTwoDecimals(this.$itemView.etDistance, 5);
      }
    }
  }
  
  @Metadata(d1 = {"\000\030\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\005\b\004\030\0002\0020\001B\031\022\006\020\002\032\0020\003\022\b\b\002\020\004\032\0020\005¢\006\004\b\006\020\007R\021\020\004\032\0020\005¢\006\b\n\000\032\004\b\b\020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$SetWireDistanceAdapter$VH;", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "parent", "Landroid/view/ViewGroup;", "binding", "Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;", "<init>", "(Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$SetWireDistanceAdapter;Landroid/view/ViewGroup;Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;)V", "getBinding", "()Lcom/ltwoo/estep/databinding/ItemSetWireDistanceBinding;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public final class VH extends RecyclerView.ViewHolder {
    private final ItemSetWireDistanceBinding binding;
    
    final RearDerailleur2606Fragment.SetWireDistanceAdapter this$0;
    
    public VH(ViewGroup param1ViewGroup, ItemSetWireDistanceBinding param1ItemSetWireDistanceBinding) {
      super((View)param1ItemSetWireDistanceBinding.getRoot());
      this.binding = param1ItemSetWireDistanceBinding;
    }
    
    public final ItemSetWireDistanceBinding getBinding() {
      return this.binding;
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\r\n\000\n\002\020\b\n\002\b\005\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J(\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0072\006\020\b\032\0020\0072\006\020\t\032\0020\007H\026J(\020\n\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0072\006\020\013\032\0020\0072\006\020\b\032\0020\007H\026J\020\020\f\032\0020\0032\006\020\004\032\0020\rH\026¨\006\016"}, d2 = {"com/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$SetWireDistanceAdapter$onBindViewHolder$textWatcher$1", "Landroid/text/TextWatcher;", "beforeTextChanged", "", "s", "", "start", "", "count", "after", "onTextChanged", "before", "afterTextChanged", "Landroid/text/Editable;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class RearDerailleur2606Fragment$SetWireDistanceAdapter$onBindViewHolder$textWatcher$1 implements TextWatcher {
    final RearDerailleur2606Fragment.SetWireDistanceAdapter.VH $holder;
    
    final CusWireDistanceBean $item;
    
    final ItemSetWireDistanceBinding $itemView;
    
    final int $max;
    
    final int $min;
    
    final RearDerailleur2606Fragment this$0;
    
    final RearDerailleur2606Fragment.SetWireDistanceAdapter this$1;
    
    RearDerailleur2606Fragment$SetWireDistanceAdapter$onBindViewHolder$textWatcher$1(CusWireDistanceBean param1CusWireDistanceBean, int param1Int1, RearDerailleur2606Fragment param1RearDerailleur2606Fragment, int param1Int2, RearDerailleur2606Fragment.SetWireDistanceAdapter.VH param1VH, RearDerailleur2606Fragment.SetWireDistanceAdapter param1SetWireDistanceAdapter) {}
    
    private static final void afterTextChanged$lambda$0(Editable param1Editable, int param1Int1, ItemSetWireDistanceBinding param1ItemSetWireDistanceBinding, CusWireDistanceBean param1CusWireDistanceBean, RearDerailleur2606Fragment param1RearDerailleur2606Fragment, int param1Int2, RearDerailleur2606Fragment.SetWireDistanceAdapter.VH param1VH, RearDerailleur2606Fragment.SetWireDistanceAdapter param1SetWireDistanceAdapter) {
      Fragment fragment;
      if (!Intrinsics.areEqual(param1Editable.toString(), "")) {
        String str;
        if (Float.parseFloat(param1Editable.toString()) > param1Int1) {
          param1ItemSetWireDistanceBinding.etDistance.setText(String.valueOf(param1Int1));
          param1ItemSetWireDistanceBinding.etDistance.setSelection(String.valueOf(param1Int1).length());
          param1CusWireDistanceBean.distance = "50";
          fragment = (Fragment)param1RearDerailleur2606Fragment;
          str = param1RearDerailleur2606Fragment.getString(R.string.max_value_hint);
          ExtensionsKt.showToast(fragment, str + param1Int1);
        } else if (Float.parseFloat(fragment.toString()) < param1Int2) {
          ((ItemSetWireDistanceBinding)str).etDistance.setText("");
          param1CusWireDistanceBean.distance = "";
          fragment = (Fragment)param1RearDerailleur2606Fragment;
          str = param1RearDerailleur2606Fragment.getString(R.string.min_value_hint);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(fragment, str);
        } else if (param1VH.getAdapterPosition() == 0) {
          param1CusWireDistanceBean.distance = fragment.toString();
        } else {
          float f = Float.parseFloat(fragment.toString());
          String str1 = ((CusWireDistanceBean)param1SetWireDistanceAdapter.getItems().get(param1VH.getAdapterPosition() - 1)).distance;
          Intrinsics.checkNotNullExpressionValue(str1, "distance");
          if (f >= Float.parseFloat(str1)) {
            fragment = (Fragment)param1RearDerailleur2606Fragment;
            String str2 = param1RearDerailleur2606Fragment.getString(R.string.set_wire_distance_error_tips);
            Intrinsics.checkNotNullExpressionValue(str2, "getString(...)");
            ExtensionsKt.showToast(fragment, str2);
            ((ItemSetWireDistanceBinding)str).etDistance.setText("");
            param1CusWireDistanceBean.distance = "";
          } else {
            param1CusWireDistanceBean.distance = fragment.toString();
          } 
        } 
      } else {
        param1CusWireDistanceBean.distance = fragment.toString();
      } 
    }
    
    public void afterTextChanged(Editable param1Editable) {
      Intrinsics.checkNotNullParameter(param1Editable, "s");
      this.$item.distance = param1Editable.toString();
      if (!Intrinsics.areEqual(param1Editable.toString(), ""))
        ThreadUtils.runOnUiThreadDelayed(new RearDerailleur2606Fragment$SetWireDistanceAdapter$onBindViewHolder$textWatcher$1$$ExternalSyntheticLambda0(param1Editable, this.$max, this.$itemView, this.$item, RearDerailleur2606Fragment.this, this.$min, this.$holder, RearDerailleur2606Fragment.SetWireDistanceAdapter.this), 1000L); 
    }
    
    public void beforeTextChanged(CharSequence param1CharSequence, int param1Int1, int param1Int2, int param1Int3) {
      Intrinsics.checkNotNullParameter(param1CharSequence, "s");
    }
    
    public void onTextChanged(CharSequence param1CharSequence, int param1Int1, int param1Int2, int param1Int3) {
      Intrinsics.checkNotNullParameter(param1CharSequence, "s");
      EditTextUtil.keepTwoDecimals(this.$itemView.etDistance, 5);
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$addEquipment$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class RearDerailleur2606Fragment$addEquipment$1 extends RxSubscriber<BaseBean> {
    final RearDerailleur2606Fragment this$0;
    
    RearDerailleur2606Fragment$addEquipment$1(Context param1Context) {
      super(param1Context, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {
      if (param1BaseBean != null) {
        RearDerailleur2606Fragment rearDerailleur2606Fragment = RearDerailleur2606Fragment.this;
        int i = param1BaseBean.code;
        if (i != 200) {
          Fragment fragment;
          if (i != 202) {
            fragment = (Fragment)rearDerailleur2606Fragment;
            String str = rearDerailleur2606Fragment.getString(R.string.binding_device_failed_hint);
            Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
            ExtensionsKt.showToast(fragment, str);
            rearDerailleur2606Fragment.requireActivity().finish();
          } else {
            Fragment fragment1 = (Fragment)rearDerailleur2606Fragment;
            String str = ((BaseBean)fragment).msg;
            Intrinsics.checkNotNullExpressionValue(str, "msg");
            ExtensionsKt.showToast(fragment1, str);
            rearDerailleur2606Fragment.requireActivity().finish();
          } 
        } else {
          Fragment fragment = (Fragment)rearDerailleur2606Fragment;
          String str = rearDerailleur2606Fragment.getString(R.string.binding_device_succeeded);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(fragment, str);
          BleTool.INSTANCE.setBind(true);
          rearDerailleur2606Fragment.getDeviceGearNum();
        } 
      } 
    }
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$initListener$1$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class RearDerailleur2606Fragment$initListener$1$1 extends OnBindView<CustomDialog> {
    final RearDerailleur2606Fragment this$0;
    
    RearDerailleur2606Fragment$initListener$1$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      BleTool bleTool = BleTool.INSTANCE;
      String str1 = InstructChar.getSEND_HEAD();
      String str2 = Command_2601.INSTANCE.getC_52540040BF();
      BleTool.sendInstruct$default(bleTool, str1 + str2, null, null, 6, null);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      RearDerailleur2606Fragment rearDerailleur2606Fragment = RearDerailleur2606Fragment.this;
      ((TextView)param1View.findViewById(R.id.dialog_tip)).setText(rearDerailleur2606Fragment.getString(R.string.please_make_sure_the_chain_on_the_smallest_rear_cog));
      ((ImageView)param1View.findViewById(R.id.iv_confirm)).setOnClickListener(new RearDerailleur2606Fragment$initListener$1$1$$ExternalSyntheticLambda0(param1CustomDialog));
      ((ImageView)param1View.findViewById(R.id.iv_cancel)).setOnClickListener(new RearDerailleur2606Fragment$initListener$1$1$$ExternalSyntheticLambda1(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$initListener$8$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class RearDerailleur2606Fragment$initListener$8$1 extends OnBindView<CustomDialog> {
    RearDerailleur2606Fragment$initListener$8$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new RearDerailleur2606Fragment$initListener$8$1$$ExternalSyntheticLambda0(param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000\027\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\002H\026¨\006\006"}, d2 = {"com/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$initListener$8$2", "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onDismiss", "", "dialog", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class RearDerailleur2606Fragment$initListener$8$2 extends DialogLifecycleCallback<CustomDialog> {
    final RearDerailleur2606Fragment this$0;
    
    public void onDismiss(CustomDialog param1CustomDialog) {
      super.onDismiss((BaseDialog)param1CustomDialog);
      RearDerailleur2606Fragment.this.isFirstAllFineTuning = false;
      RearDerailleur2606Fragment.this.getAllFineTuningData();
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$onGetMessage$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class RearDerailleur2606Fragment$onGetMessage$1 extends OnBindView<CustomDialog> {
    final RearDerailleur2606Fragment this$0;
    
    RearDerailleur2606Fragment$onGetMessage$1(int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$2$lambda$0(RearDerailleur2606Fragment param1RearDerailleur2606Fragment, CustomDialog param1CustomDialog, View param1View) {
      param1RearDerailleur2606Fragment.setWireDistanceAndGetGear();
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(RearDerailleur2606Fragment param1RearDerailleur2606Fragment, CustomDialog param1CustomDialog, View param1View) {
      int i;
      param1RearDerailleur2606Fragment.bikeGear = param1RearDerailleur2606Fragment.GEAR_NUM;
      EventBus.getDefault().post(new SetGearEvent(param1RearDerailleur2606Fragment.bikeGear));
      ViewBinding viewBinding = param1RearDerailleur2606Fragment.getBinding();
      Intrinsics.checkNotNull(viewBinding);
      ((Frag2601RearBinding)viewBinding).gvBack.setMaxNum(param1RearDerailleur2606Fragment.bikeGear);
      if (param1RearDerailleur2606Fragment.bikeGear % 3 != 0) {
        i = param1RearDerailleur2606Fragment.bikeGear / 3 + 1;
      } else {
        i = param1RearDerailleur2606Fragment.bikeGear / 3;
      } 
      LogUtils.eTag("result", new Object[] { String.valueOf(i) });
      param1RearDerailleur2606Fragment.getWireDistance(i);
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      RearDerailleur2606Fragment rearDerailleur2606Fragment = RearDerailleur2606Fragment.this;
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new RearDerailleur2606Fragment$onGetMessage$1$$ExternalSyntheticLambda0(rearDerailleur2606Fragment, param1CustomDialog));
      ((TextView)param1View.findViewById(R.id.tv_cancel)).setOnClickListener(new RearDerailleur2606Fragment$onGetMessage$1$$ExternalSyntheticLambda1(rearDerailleur2606Fragment, param1CustomDialog));
    }
  }
  
  @Metadata(d1 = {"\000%\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\016\n\002\b\002\n\002\030\002\n\002\b\003*\001\000\b\n\030\0002\n\022\006\022\004\030\0010\0020\001J\022\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\024J\020\020\007\032\0020\0042\006\020\b\032\0020\tH\026J\022\020\n\032\0020\0042\b\020\013\032\004\030\0010\002H\025¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$saveShiftNum$1", "Lcom/ltwoo/estep/base/RxSubscriber;", "Lcom/ltwoo/estep/base/BaseBean;", "_onError", "", "message", "", "onSubscribe", "d", "Lio/reactivex/rxjava3/disposables/Disposable;", "_onNext", "t", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class RearDerailleur2606Fragment$saveShiftNum$1 extends RxSubscriber<BaseBean> {
    RearDerailleur2606Fragment$saveShiftNum$1(Context param1Context) {
      super(param1Context, false);
    }
    
    protected void _onError(String param1String) {}
    
    protected void _onNext(BaseBean param1BaseBean) {}
    
    public void onSubscribe(Disposable param1Disposable) {
      Intrinsics.checkNotNullParameter(param1Disposable, "d");
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\027J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$setDeviceBikeType$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class RearDerailleur2606Fragment$setDeviceBikeType$1 extends BleWriteCallback {
    final int $result;
    
    final RearDerailleur2606Fragment this$0;
    
    RearDerailleur2606Fragment$setDeviceBikeType$1(int param1Int) {}
    
    private static final void onWriteSuccess$lambda$0(RearDerailleur2606Fragment param1RearDerailleur2606Fragment, int param1Int) {
      param1RearDerailleur2606Fragment.getWireDistance(param1Int);
    }
    
    public void onWriteFailure(BleException param1BleException) {}
    
    public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
      LogUtils.eTag("onSuccessWhite", new Object[] { HexUtil.formatHexString(param1ArrayOfbyte, true) });
      ThreadUtils.runOnUiThreadDelayed(new RearDerailleur2606Fragment$setDeviceBikeType$1$$ExternalSyntheticLambda0(RearDerailleur2606Fragment.this, this.$result), 100L);
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\027J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$setWireDistanceAndGetGear$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class RearDerailleur2606Fragment$setWireDistanceAndGetGear$1 extends BleWriteCallback {
    final RearDerailleur2606Fragment this$0;
    
    public void onWriteFailure(BleException param1BleException) {}
    
    public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
      LogUtils.eTag("onSuccessWhite", new Object[] { HexUtil.formatHexString(param1ArrayOfbyte, true) });
      RearDerailleur2606Fragment rearDerailleur2606Fragment = RearDerailleur2606Fragment.this;
      rearDerailleur2606Fragment.GEAR_NUM = rearDerailleur2606Fragment.bikeGear;
      RearDerailleur2606Fragment.setNetDataToDevice$default(RearDerailleur2606Fragment.this, false, 1, (Object)null);
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\020\b\n\002\b\002\n\002\020\022\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\"\020\002\032\0020\0032\006\020\004\032\0020\0052\006\020\006\032\0020\0052\b\020\007\032\004\030\0010\bH\026J\022\020\t\032\0020\0032\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$setWireDistanceToDevice$1$1", "Lcom/clj/fastble/callback/BleWriteCallback;", "onWriteSuccess", "", "current", "", "total", "justWrite", "", "onWriteFailure", "exception", "Lcom/clj/fastble/exception/BleException;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class RearDerailleur2606Fragment$setWireDistanceToDevice$1$1 extends BleWriteCallback {
    final Ref.IntRef $i;
    
    final boolean $needFinishActivity;
    
    final int $result;
    
    final RearDerailleur2606Fragment this$0;
    
    RearDerailleur2606Fragment$setWireDistanceToDevice$1$1(int param1Int, boolean param1Boolean, RearDerailleur2606Fragment param1RearDerailleur2606Fragment) {}
    
    public void onWriteFailure(BleException param1BleException) {
      WaitDialog.dismiss();
    }
    
    public void onWriteSuccess(int param1Int1, int param1Int2, byte[] param1ArrayOfbyte) {
      LogUtils.eTag("onSuccessWhite", new Object[] { HexUtil.formatHexString(param1ArrayOfbyte, true) });
      if (this.$i.element == this.$result - 1) {
        RxTimerUtil.cancel("setWireDistanceToDevice");
        WaitDialog.dismiss();
        if (this.$needFinishActivity) {
          EventBus.getDefault().post(new DisConnectBleTimeEvent(AppConfig.INSTANCE.getSysTime()));
          if (BleManager.getInstance().isConnected(BleTool.INSTANCE.getMBleDevice()))
            BleManager.getInstance().disconnect(BleTool.INSTANCE.getMBleDevice()); 
          RearDerailleur2606Fragment rearDerailleur2606Fragment = RearDerailleur2606Fragment.this;
          Fragment fragment = (Fragment)rearDerailleur2606Fragment;
          String str = rearDerailleur2606Fragment.getString(R.string.success);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToast(fragment, str);
          RearDerailleur2606Fragment.this.requireActivity().finish();
        } 
      } 
      Ref.IntRef intRef = this.$i;
      intRef.element++;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2606\RearDerailleur2606Fragment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */