package com.ltwoo.estep.utils;

import GlideImageEngine;
import android.app.Activity;
import android.app.ActivityManager;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Build;
import android.util.Base64;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.fragment.app.Fragment;
import com.blankj.utilcode.util.ActivityUtils;
import com.blankj.utilcode.util.AppUtils;
import com.blankj.utilcode.util.NumberUtils;
import com.bumptech.glide.Glide;
import com.hjq.language.MultiLanguages;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.app.MyApplication;
import com.luck.picture.lib.basic.PictureSelector;
import com.luck.picture.lib.config.SelectMimeType;
import com.luck.picture.lib.engine.ImageEngine;
import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.interfaces.OnKeyValueResultCallbackListener;
import com.luck.picture.lib.interfaces.OnResultCallbackListener;
import com.tencent.mmkv.MMKV;
import com.yalantis.ucrop.UCrop;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONObject;
import pub.devrel.easypermissions.EasyPermissions;
import top.zibin.luban.Luban;
import top.zibin.luban.OnNewCompressListener;

@Metadata(d1 = {"\000\001\n\000\n\002\020\002\n\002\030\002\n\000\n\002\020\016\n\002\b\002\n\002\020\022\n\000\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\020\b\n\002\030\002\n\000\n\002\020\007\n\002\b\004\n\002\020\t\n\002\b\005\n\002\030\002\n\002\b\007\n\002\030\002\n\002\b\005\n\002\030\002\n\002\b\002\n\002\030\002\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\003\n\002\b\006\n\002\020\013\n\002\b\b\n\002\020 \n\002\b\013\n\002\030\002\n\002\b\023\032\022\020\000\032\0020\001*\0020\0022\006\020\003\032\0020\004\032\020\020\005\032\0020\0042\b\020\006\032\004\030\0010\007\032\022\020\000\032\0020\001*\0020\n2\006\020\003\032\0020\004\032\022\020\013\032\0020\001*\0020\n2\006\020\003\032\0020\004\032\024\020\f\032\0020\001*\0020\n2\b\b\002\020\r\032\0020\016\032\026\020\017\032\0020\001*\0020\n2\n\020\020\032\006\022\002\b\0030\021\032\022\020\022\032\0020\023*\0020\0242\006\020\025\032\0020\026\032\022\020\027\032\0020\023*\0020\0242\006\020\030\032\0020\026\032\025\020\031\032\0020\0042\b\020\032\032\004\030\0010\033¢\006\002\020\034\032\022\020\035\032\0020\004*\0020\n2\006\020\036\032\0020\033\032\n\020\037\032\0020\004*\0020\n\032\022\020 \032\0020!*\0020\n2\006\020\"\032\0020\004\032\022\020#\032\0020\004*\0020\n2\006\020$\032\0020!\032\022\020%\032\0020\033*\0020\n2\006\020&\032\0020\004\032\032\020'\032\004\030\0010\0042\006\020(\032\0020)2\b\020*\032\004\030\0010\004\032\025\020+\032\0020\0232\b\020&\032\004\030\0010\033¢\006\002\020,\032$\020-\032\0020\0012\006\020.\032\0020/2\006\0200\032\0020\0232\f\0201\032\b\022\004\022\0020302\0328\0204\032\0020\0012\b\0205\032\004\030\001062\022\0207\032\016\022\004\022\00206\022\004\022\0020\001082\022\0209\032\016\022\004\022\0020:\022\004\022\0020\00108\032\016\020;\032\0020\0042\006\020<\032\0020\004\032 \020=\032\0020\0042\006\020>\032\0020\0262\006\020?\032\0020\0232\b\b\002\020@\032\0020A\032\030\020=\032\0020\0042\006\020>\032\0020\0262\b\b\002\020@\032\0020A\032\016\020B\032\0020\0042\006\020C\032\0020\004\032\026\020D\032\0020\0042\006\020E\032\0020\0042\006\020F\032\0020\023\032\016\020G\032\0020A2\006\020H\032\0020\n\032\024\020I\032\b\022\004\022\0020\0040J2\006\020K\032\0020\004\032\"\020L\032\0020\0012\020\020M\032\f\022\b\b\001\022\004\030\0010/0\0212\b\b\002\020N\032\0020A\032\006\020O\032\0020A\032\006\020P\032\0020A\032\006\020Q\032\0020A\032\026\020R\032\0020A2\006\020H\032\0020\n2\006\020S\032\0020\004\032\006\020T\032\0020A\032\032\020U\032\0020\001*\0020V2\006\020H\032\0020\n2\006\020W\032\0020\023\032\032\020U\032\0020\001*\0020V2\006\020H\032\0020\n2\006\020X\032\0020\004\032\016\020Y\032\0020\0042\006\020K\032\0020\004\032\036\020Z\032\0020\0012\006\020H\032\0020\n2\006\020[\032\0020\0042\006\020\\\032\0020\004\032\016\020]\032\0020A2\006\020.\032\0020/\032\020\020^\032\0020A2\b\020_\032\004\030\0010\004\032\016\020`\032\0020A2\006\020a\032\0020\004\032\016\020b\032\0020A2\006\020c\032\0020\033\032\016\020d\032\0020\0042\006\020e\032\0020\004\032\016\020f\032\0020\0042\006\020g\032\0020\004\032\b\020h\032\004\030\0010\004\"\020\020\b\032\004\030\0010\tX\016¢\006\002\n\000¨\006i"}, d2 = {"showToast", "", "Landroidx/fragment/app/Fragment;", "content", "", "byteToString", "bytes", "", "toast", "Landroid/widget/Toast;", "Landroid/content/Context;", "showToastLong", "showMenuTipDialog", "type", "Lcom/ltwoo/estep/utils/TipEnum;", "startActivity", "className", "Ljava/lang/Class;", "dip2px", "", "Landroid/view/View;", "dipValue", "", "px2dip", "pxValue", "durationFormat", "duration", "", "(Ljava/lang/Long;)Ljava/lang/String;", "dataFormat", "total", "getToken", "base64ToBitmap", "Landroid/graphics/Bitmap;", "code", "bitmapToBase64", "bitmap", "dateStringToMill", "date", "dateToString", "data", "Ljava/util/Date;", "formatType", "getSecondTimestamp", "(Ljava/lang/Long;)I", "openAlbumCallback", "activity", "Landroid/app/Activity;", "sum", "callback", "Lcom/luck/picture/lib/interfaces/OnResultCallbackListener;", "Lcom/luck/picture/lib/entity/LocalMedia;", "compressImage", "file", "Ljava/io/File;", "onSuccess", "Lkotlin/Function1;", "onError", "", "getNetImg", "imgUrl", "getNoMoreThanTwoDigits", "number", "digits", "isHalfUp", "", "replaceComma", "num", "addZeroForNum", "string", "strLength", "isLocServiceEnable", "context", "stringToList", "", "str", "finishSpeciallyActivity", "clz", "isLoadAnim", "isAndroid12", "isAndroid13", "isAndroid11", "hasPermission", "permission", "isLogin", "setGlideResource", "Landroid/widget/ImageView;", "resource", "url", "replaceBr", "changeLanguage", "language", "area", "isTopActivity", "isEmail", "email", "checkPassword", "password", "isTimeDifferenceGreaterThanFiveMinutes", "lastTime", "hexToUtf8", "hexString", "toBigEndian", "hex", "getExternalIP", "app_ltwooGoogleRelease"}, k = 2, mv = {2, 1, 0}, xi = 48)
public final class ExtensionsKt {
  private static Toast toast;
  
  public static final String addZeroForNum(String paramString, int paramInt) {
    StringBuffer stringBuffer;
    Intrinsics.checkNotNullParameter(paramString, "string");
    int i = paramString.length();
    String str = paramString;
    if (i < paramInt)
      while (true) {
        str = paramString;
        if (i < paramInt) {
          stringBuffer = new StringBuffer("0");
          stringBuffer.append(paramString);
          paramString = stringBuffer.toString();
          i = paramString.length();
          continue;
        } 
        break;
      }  
    return (String)stringBuffer;
  }
  
  public static final Bitmap base64ToBitmap(Context paramContext, String paramString) {
    Intrinsics.checkNotNullParameter(paramContext, "<this>");
    Intrinsics.checkNotNullParameter(paramString, "code");
    byte[] arrayOfByte = paramString.getBytes(Charsets.UTF_8);
    Intrinsics.checkNotNullExpressionValue(arrayOfByte, "getBytes(...)");
    arrayOfByte = Base64.decode(arrayOfByte, 0);
    Bitmap bitmap = BitmapFactory.decodeByteArray(arrayOfByte, 0, arrayOfByte.length);
    Intrinsics.checkNotNullExpressionValue(bitmap, "decodeByteArray(...)");
    return bitmap;
  }
  
  public static final String bitmapToBase64(Context paramContext, Bitmap paramBitmap) {
    Intrinsics.checkNotNullParameter(paramContext, "<this>");
    Intrinsics.checkNotNullParameter(paramBitmap, "bitmap");
    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
    try {
      paramBitmap.compress(Bitmap.CompressFormat.JPEG, 100, byteArrayOutputStream);
      byteArrayOutputStream.flush();
      byteArrayOutputStream.close();
      byte[] arrayOfByte = byteArrayOutputStream.toByteArray();
      Intrinsics.checkNotNullExpressionValue(arrayOfByte, "toByteArray(...)");
      String str = Base64.encodeToString(arrayOfByte, 0);
      try {
        byteArrayOutputStream.flush();
        byteArrayOutputStream.close();
      } catch (IOException iOException) {
        iOException.printStackTrace();
      } 
    } catch (IOException iOException) {
      iOException.printStackTrace();
      try {
        byteArrayOutputStream.flush();
        byteArrayOutputStream.close();
      } catch (IOException iOException1) {
        iOException1.printStackTrace();
      } 
      String str = "";
    } finally {}
    return (String)paramContext;
  }
  
  public static final String byteToString(byte[] paramArrayOfbyte) {
    String str2 = "";
    String str1 = str2;
    if (paramArrayOfbyte != null)
      if (paramArrayOfbyte.length == 0) {
        str1 = str2;
      } else {
        try {
          str1 = new String();
          this(paramArrayOfbyte, Charsets.UTF_8);
        } catch (UnsupportedEncodingException unsupportedEncodingException) {
          unsupportedEncodingException.printStackTrace();
          str1 = str2;
        } 
      }  
    return str1;
  }
  
  public static final void changeLanguage(Context paramContext, String paramString1, String paramString2) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Intrinsics.checkNotNullParameter(paramString1, "language");
    Intrinsics.checkNotNullParameter(paramString2, "area");
    Locale locale = new Locale(paramString1, paramString2);
    MMKV.mmkvWithID("language").putString("SP_LANGUAGE", locale.getLanguage());
    MMKV.mmkvWithID("language").putString("SP_COUNTRY", locale.getCountry());
    int i = paramString1.hashCode();
    if (i != 3246) {
      if (i != 3428) {
        if (i != 3886 || !paramString1.equals("zh")) {
          MultiLanguages.setAppLanguage(paramContext, Locale.ENGLISH);
          AppUtils.relaunchApp(false);
          return;
        } 
        MultiLanguages.setAppLanguage(paramContext, Locale.SIMPLIFIED_CHINESE);
        AppUtils.relaunchApp(false);
      } else {
        if (!paramString1.equals("ko")) {
          MultiLanguages.setAppLanguage(paramContext, Locale.ENGLISH);
          AppUtils.relaunchApp(false);
          return;
        } 
        MultiLanguages.setAppLanguage(paramContext, locale);
        AppUtils.relaunchApp(false);
      } 
    } else {
      if (!paramString1.equals("es")) {
        MultiLanguages.setAppLanguage(paramContext, Locale.ENGLISH);
        AppUtils.relaunchApp(false);
        return;
      } 
      MultiLanguages.setAppLanguage(paramContext, locale);
      AppUtils.relaunchApp(false);
    } 
  }
  
  public static final boolean checkPassword(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "password");
    Iterator<Regex> iterator = CollectionsKt.listOf((Object[])new Regex[] { new Regex("^(?=.*[A-Z])(?=.*\\d)(?=.*[@$!%*?&])[A-Za-z\\d@$!%*?&]{8,15}$"), new Regex("^(?=.*[A-Z])(?=.*[a-z])(?=.*\\d)[A-Za-z\\d]{8,15}$"), new Regex("^(?=.*\\d)(?=.*[@$!%*?&])(?=.*[a-z])[A-Za-z\\d@$!%*?&]{8,15}$"), new Regex("^(?=.*[A-Z])(?=.*[a-z])(?=.*[@$!%*?&])[A-Za-z@$!%*?&]{8,15}$") }).iterator();
    while (iterator.hasNext()) {
      if (((Regex)iterator.next()).matches(paramString))
        return true; 
    } 
    return false;
  }
  
  public static final void compressImage(File paramFile, Function1<? super File, Unit> paramFunction1, Function1<? super Throwable, Unit> paramFunction11) {
    Intrinsics.checkNotNullParameter(paramFunction1, "onSuccess");
    Intrinsics.checkNotNullParameter(paramFunction11, "onError");
    Luban.with(MyApplication.Companion.getContext()).load(paramFile).ignoreBy(100).setCompressListener(new ExtensionsKt$compressImage$1(paramFunction1, paramFunction11)).launch();
  }
  
  public static final String dataFormat(Context paramContext, long paramLong) {
    String str;
    Intrinsics.checkNotNullParameter(paramContext, "<this>");
    int i = (int)(paramLong / 1024L);
    if (i < 512) {
      str = i + " KB";
    } else {
      double d = MathKt.roundToInt(i / 1024.0D * 100) / 100.0D;
      str = d + " MB";
    } 
    return str;
  }
  
  public static final long dateStringToMill(Context paramContext, String paramString) {
    Intrinsics.checkNotNullParameter(paramContext, "<this>");
    Intrinsics.checkNotNullParameter(paramString, "date");
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy/MM/dd", Locale.getDefault());
    long l2 = 0L;
    long l1 = l2;
    try {
      Date date = simpleDateFormat.parse(paramString);
      l1 = l2;
      Intrinsics.checkNotNullExpressionValue(date, "parse(...)");
      l1 = l2;
      l2 = date.getTime();
      l1 = l2;
      StringBuilder stringBuilder = new StringBuilder();
      l1 = l2;
      this("Date in milli :: ");
      l1 = l2;
      String str = stringBuilder.append(l2).toString();
      l1 = l2;
      System.out.println(str);
      return l2;
    } catch (ParseException parseException) {
      parseException.printStackTrace();
      return l1;
    } 
  }
  
  public static final String dateToString(Date paramDate, String paramString) {
    Intrinsics.checkNotNullParameter(paramDate, "data");
    return (new SimpleDateFormat(paramString, Locale.getDefault())).format(paramDate);
  }
  
  public static final int dip2px(View paramView, float paramFloat) {
    Intrinsics.checkNotNullParameter(paramView, "<this>");
    return (int)(paramFloat * (paramView.getResources().getDisplayMetrics()).density + 0.5F);
  }
  
  public static final String durationFormat(Long paramLong) {
    String str;
    Intrinsics.checkNotNull(paramLong);
    long l2 = paramLong.longValue();
    long l1 = 60L;
    l2 /= l1;
    l1 = paramLong.longValue() % l1;
    if (l2 <= 9L) {
      if (l1 <= 9L) {
        str = "0" + l2 + "' 0" + l1 + "''";
      } else {
        str = "0" + l2 + "' " + l1 + "''";
      } 
    } else if (l1 <= 9L) {
      str = l2 + "' 0" + l1 + "''";
    } else {
      str = l2 + "' " + l1 + "''";
    } 
    return str;
  }
  
  public static final void finishSpeciallyActivity(Class<? extends Activity> paramClass, boolean paramBoolean) {
    Intrinsics.checkNotNullParameter(paramClass, "clz");
    if (ActivityUtils.isActivityExistsInStack(paramClass))
      ActivityUtils.finishActivity(paramClass, paramBoolean); 
  }
  
  public static final String getExternalIP() {
    OkHttpClient okHttpClient = new OkHttpClient();
    Request request = (new Request.Builder()).url("https://openapi.lddgo.net/base/gtool/api/v1/GetIp").build();
    try {
      Closeable closeable = (Closeable)okHttpClient.newCall(request).execute();
      try {
        Response response = (Response)closeable;
        if (response.isSuccessful()) {
          ResponseBody responseBody = response.body();
          Intrinsics.checkNotNull(responseBody);
          String str = responseBody.string();
          JSONObject jSONObject = new JSONObject();
          this(str);
          str = jSONObject.getJSONObject("data").getString("ip");
          return str;
        } 
        return "";
      } finally {
        okHttpClient = null;
      } 
    } catch (IOException iOException) {
      iOException.printStackTrace();
      return "";
    } 
  }
  
  public static final String getNetImg(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "imgUrl");
    String str = "";
    if (Intrinsics.areEqual(paramString, "")) {
      paramString = str;
    } else {
      str = AppConfig.getBASE_FILE_URL();
      paramString = str + paramString;
    } 
    return paramString;
  }
  
  public static final String getNoMoreThanTwoDigits(float paramFloat, int paramInt, boolean paramBoolean) {
    String str = NumberUtils.format(paramFloat, paramInt, paramBoolean);
    Intrinsics.checkNotNullExpressionValue(str, "format(...)");
    return replaceComma(str);
  }
  
  public static final String getNoMoreThanTwoDigits(float paramFloat, boolean paramBoolean) {
    String str = NumberUtils.format(paramFloat, 2, paramBoolean);
    Intrinsics.checkNotNullExpressionValue(str, "format(...)");
    return replaceComma(str);
  }
  
  public static final int getSecondTimestamp(Long paramLong) {
    if (paramLong == null)
      return 0; 
    Integer integer = Integer.valueOf(String.valueOf(paramLong.longValue() / 1000L));
    Intrinsics.checkNotNullExpressionValue(integer, "valueOf(...)");
    return integer.intValue();
  }
  
  public static final String getToken(Context paramContext) {
    Intrinsics.checkNotNullParameter(paramContext, "<this>");
    String str = MMKV.defaultMMKV().decodeString("token", "");
    Intrinsics.checkNotNull(str);
    return str;
  }
  
  public static final boolean hasPermission(Context paramContext, String paramString) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Intrinsics.checkNotNullParameter(paramString, "permission");
    return EasyPermissions.hasPermissions(paramContext, new String[] { paramString });
  }
  
  public static final String hexToUtf8(String paramString) {
    // Byte code:
    //   0: aload_0
    //   1: ldc_w 'hexString'
    //   4: invokestatic checkNotNullParameter : (Ljava/lang/Object;Ljava/lang/String;)V
    //   7: aload_0
    //   8: invokevirtual length : ()I
    //   11: iconst_2
    //   12: idiv
    //   13: newarray byte
    //   15: astore #5
    //   17: iconst_0
    //   18: aload_0
    //   19: invokevirtual length : ()I
    //   22: invokestatic until : (II)Lkotlin/ranges/IntRange;
    //   25: checkcast kotlin/ranges/IntProgression
    //   28: iconst_2
    //   29: invokestatic step : (Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;
    //   32: astore #6
    //   34: aload #6
    //   36: invokevirtual getFirst : ()I
    //   39: istore_2
    //   40: aload #6
    //   42: invokevirtual getLast : ()I
    //   45: istore_3
    //   46: aload #6
    //   48: invokevirtual getStep : ()I
    //   51: istore #4
    //   53: iload #4
    //   55: ifle -> 65
    //   58: iload_2
    //   59: istore_1
    //   60: iload_2
    //   61: iload_3
    //   62: if_icmple -> 77
    //   65: iload #4
    //   67: ifge -> 127
    //   70: iload_3
    //   71: iload_2
    //   72: if_icmpgt -> 127
    //   75: iload_2
    //   76: istore_1
    //   77: iload_1
    //   78: iconst_2
    //   79: idiv
    //   80: istore_2
    //   81: aload_0
    //   82: iload_1
    //   83: iload_1
    //   84: iconst_2
    //   85: iadd
    //   86: invokevirtual substring : (II)Ljava/lang/String;
    //   89: astore #6
    //   91: aload #6
    //   93: ldc_w 'substring(...)'
    //   96: invokestatic checkNotNullExpressionValue : (Ljava/lang/Object;Ljava/lang/String;)V
    //   99: aload #5
    //   101: iload_2
    //   102: aload #6
    //   104: bipush #16
    //   106: invokestatic checkRadix : (I)I
    //   109: invokestatic parseInt : (Ljava/lang/String;I)I
    //   112: i2b
    //   113: bastore
    //   114: iload_1
    //   115: iload_3
    //   116: if_icmpeq -> 127
    //   119: iload_1
    //   120: iload #4
    //   122: iadd
    //   123: istore_1
    //   124: goto -> 77
    //   127: new java/lang/String
    //   130: dup
    //   131: aload #5
    //   133: getstatic kotlin/text/Charsets.UTF_8 : Ljava/nio/charset/Charset;
    //   136: invokespecial <init> : ([BLjava/nio/charset/Charset;)V
    //   139: areturn
  }
  
  public static final boolean isAndroid11() {
    boolean bool;
    if (Build.VERSION.SDK_INT >= 30) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static final boolean isAndroid12() {
    boolean bool;
    if (Build.VERSION.SDK_INT >= 31) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static final boolean isAndroid13() {
    boolean bool;
    if (Build.VERSION.SDK_INT >= 33) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static final boolean isEmail(String paramString) {
    // Byte code:
    //   0: iconst_0
    //   1: istore_3
    //   2: aload_0
    //   3: ifnonnull -> 8
    //   6: iconst_0
    //   7: ireturn
    //   8: aload_0
    //   9: checkcast java/lang/CharSequence
    //   12: astore #4
    //   14: aload #4
    //   16: ldc_w '@'
    //   19: iconst_0
    //   20: iconst_0
    //   21: bipush #6
    //   23: aconst_null
    //   24: invokestatic indexOf$default : (Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I
    //   27: ifle -> 83
    //   30: aload #4
    //   32: bipush #64
    //   34: iconst_0
    //   35: iconst_0
    //   36: bipush #6
    //   38: aconst_null
    //   39: invokestatic indexOf$default : (Ljava/lang/CharSequence;CIZILjava/lang/Object;)I
    //   42: aload #4
    //   44: bipush #64
    //   46: iconst_0
    //   47: iconst_0
    //   48: bipush #6
    //   50: aconst_null
    //   51: invokestatic lastIndexOf$default : (Ljava/lang/CharSequence;CIZILjava/lang/Object;)I
    //   54: if_icmpne -> 83
    //   57: aload #4
    //   59: bipush #64
    //   61: iconst_0
    //   62: iconst_0
    //   63: bipush #6
    //   65: aconst_null
    //   66: invokestatic indexOf$default : (Ljava/lang/CharSequence;CIZILjava/lang/Object;)I
    //   69: aload_0
    //   70: invokevirtual length : ()I
    //   73: iconst_1
    //   74: isub
    //   75: if_icmpge -> 83
    //   78: iconst_1
    //   79: istore_2
    //   80: goto -> 85
    //   83: iconst_0
    //   84: istore_2
    //   85: iload_2
    //   86: istore_1
    //   87: aload #4
    //   89: bipush #46
    //   91: aload #4
    //   93: bipush #64
    //   95: iconst_0
    //   96: iconst_0
    //   97: bipush #6
    //   99: aconst_null
    //   100: invokestatic indexOf$default : (Ljava/lang/CharSequence;CIZILjava/lang/Object;)I
    //   103: iconst_0
    //   104: iconst_4
    //   105: aconst_null
    //   106: invokestatic indexOf$default : (Ljava/lang/CharSequence;CIZILjava/lang/Object;)I
    //   109: aload #4
    //   111: bipush #64
    //   113: iconst_0
    //   114: iconst_0
    //   115: bipush #6
    //   117: aconst_null
    //   118: invokestatic indexOf$default : (Ljava/lang/CharSequence;CIZILjava/lang/Object;)I
    //   121: iconst_1
    //   122: iadd
    //   123: if_icmple -> 130
    //   126: iload_2
    //   127: iconst_1
    //   128: iadd
    //   129: istore_1
    //   130: aload #4
    //   132: bipush #46
    //   134: iconst_0
    //   135: iconst_0
    //   136: bipush #6
    //   138: aconst_null
    //   139: invokestatic indexOf$default : (Ljava/lang/CharSequence;CIZILjava/lang/Object;)I
    //   142: aload #4
    //   144: bipush #64
    //   146: iconst_0
    //   147: iconst_0
    //   148: bipush #6
    //   150: aconst_null
    //   151: invokestatic indexOf$default : (Ljava/lang/CharSequence;CIZILjava/lang/Object;)I
    //   154: iconst_1
    //   155: isub
    //   156: if_icmplt -> 190
    //   159: iload_1
    //   160: istore_2
    //   161: aload #4
    //   163: bipush #46
    //   165: iconst_0
    //   166: iconst_0
    //   167: bipush #6
    //   169: aconst_null
    //   170: invokestatic indexOf$default : (Ljava/lang/CharSequence;CIZILjava/lang/Object;)I
    //   173: aload #4
    //   175: bipush #64
    //   177: iconst_0
    //   178: iconst_0
    //   179: bipush #6
    //   181: aconst_null
    //   182: invokestatic indexOf$default : (Ljava/lang/CharSequence;CIZILjava/lang/Object;)I
    //   185: iconst_1
    //   186: iadd
    //   187: if_icmple -> 194
    //   190: iload_1
    //   191: iconst_1
    //   192: iadd
    //   193: istore_2
    //   194: iload_2
    //   195: istore_1
    //   196: aload #4
    //   198: bipush #64
    //   200: iconst_0
    //   201: iconst_0
    //   202: bipush #6
    //   204: aconst_null
    //   205: invokestatic indexOf$default : (Ljava/lang/CharSequence;CIZILjava/lang/Object;)I
    //   208: iconst_5
    //   209: if_icmple -> 216
    //   212: iload_2
    //   213: iconst_1
    //   214: iadd
    //   215: istore_1
    //   216: aload_0
    //   217: ldc_w 'com'
    //   220: iconst_0
    //   221: iconst_2
    //   222: aconst_null
    //   223: invokestatic endsWith$default : (Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    //   226: ifne -> 270
    //   229: aload_0
    //   230: ldc_w 'org'
    //   233: iconst_0
    //   234: iconst_2
    //   235: aconst_null
    //   236: invokestatic endsWith$default : (Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    //   239: ifne -> 270
    //   242: aload_0
    //   243: ldc_w 'cn'
    //   246: iconst_0
    //   247: iconst_2
    //   248: aconst_null
    //   249: invokestatic endsWith$default : (Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    //   252: ifne -> 270
    //   255: iload_1
    //   256: istore_2
    //   257: aload_0
    //   258: ldc_w 'net'
    //   261: iconst_0
    //   262: iconst_2
    //   263: aconst_null
    //   264: invokestatic endsWith$default : (Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    //   267: ifeq -> 274
    //   270: iload_1
    //   271: iconst_1
    //   272: iadd
    //   273: istore_2
    //   274: iload_2
    //   275: iconst_5
    //   276: if_icmpne -> 281
    //   279: iconst_1
    //   280: istore_3
    //   281: iload_3
    //   282: ireturn
  }
  
  public static final boolean isLocServiceEnable(Context paramContext) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Object object = paramContext.getSystemService("location");
    Intrinsics.checkNotNull(object, "null cannot be cast to non-null type android.location.LocationManager");
    object = object;
    null = object.isProviderEnabled("gps");
    boolean bool = object.isProviderEnabled("network");
    return (null || bool);
  }
  
  public static final boolean isLogin() {
    return Intrinsics.areEqual(MMKV.defaultMMKV().getString("token", ""), "") ^ true;
  }
  
  public static final boolean isTimeDifferenceGreaterThanFiveMinutes(long paramLong) {
    boolean bool;
    if (System.currentTimeMillis() - paramLong > 300000L) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static final boolean isTopActivity(Activity paramActivity) {
    Intrinsics.checkNotNullParameter(paramActivity, "activity");
    Object object = paramActivity.getSystemService("activity");
    Intrinsics.checkNotNull(object, "null cannot be cast to non-null type android.app.ActivityManager");
    object = ((ActivityManager.RunningTaskInfo)((ActivityManager)object).getRunningTasks(1).get(0)).topActivity;
    Intrinsics.checkNotNull(object);
    object = object.getClassName();
    Intrinsics.checkNotNullExpressionValue(object, "getClassName(...)");
    return Intrinsics.areEqual(object, paramActivity.getClass().getName());
  }
  
  public static final void openAlbumCallback(Activity paramActivity, int paramInt, OnResultCallbackListener<LocalMedia> paramOnResultCallbackListener) {
    Intrinsics.checkNotNullParameter(paramActivity, "activity");
    Intrinsics.checkNotNullParameter(paramOnResultCallbackListener, "callback");
    PictureSelector.create((Context)paramActivity).openGallery(SelectMimeType.ofImage()).setMaxSelectNum(paramInt).setCropEngine(new ExtensionsKt$$ExternalSyntheticLambda0()).setCompressEngine(new ExtensionsKt$$ExternalSyntheticLambda1()).setImageEngine((ImageEngine)GlideImageEngine.Companion.createGlideEngine()).forResult(paramOnResultCallbackListener);
  }
  
  private static final void openAlbumCallback$lambda$0(Fragment paramFragment, Uri paramUri1, Uri paramUri2, ArrayList paramArrayList, int paramInt) {
    Intrinsics.checkNotNull(paramUri1);
    Intrinsics.checkNotNull(paramUri2);
    UCrop uCrop = UCrop.of(paramUri1, paramUri2, paramArrayList).withAspectRatio(1.0F, 1.0F);
    Intrinsics.checkNotNull(paramFragment);
    uCrop.start(paramFragment.requireContext(), paramFragment, paramInt);
  }
  
  private static final void openAlbumCallback$lambda$1(Context paramContext, ArrayList paramArrayList, OnKeyValueResultCallbackListener paramOnKeyValueResultCallbackListener) {
    Luban.with(MyApplication.Companion.getContext()).load(paramArrayList).ignoreBy(100).setCompressListener(new ExtensionsKt$openAlbumCallback$2$1(paramOnKeyValueResultCallbackListener)).launch();
  }
  
  public static final int px2dip(View paramView, float paramFloat) {
    Intrinsics.checkNotNullParameter(paramView, "<this>");
    return (int)(paramFloat / (paramView.getResources().getDisplayMetrics()).density + 0.5F);
  }
  
  public static final String replaceBr(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "str");
    return StringsKt.replace$default(StringsKt.replace$default(paramString, "</br>", "\n", false, 4, null), "<br>", "\n", false, 4, null);
  }
  
  public static final String replaceComma(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "num");
    return StringsKt.replace$default(paramString, ",", ".", false, 4, null);
  }
  
  public static final void setGlideResource(ImageView paramImageView, Context paramContext, int paramInt) {
    Intrinsics.checkNotNullParameter(paramImageView, "<this>");
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Glide.with(paramContext).load(Integer.valueOf(paramInt)).into(paramImageView);
  }
  
  public static final void setGlideResource(ImageView paramImageView, Context paramContext, String paramString) {
    Intrinsics.checkNotNullParameter(paramImageView, "<this>");
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Intrinsics.checkNotNullParameter(paramString, "url");
    Glide.with(paramContext).load(paramString).into(paramImageView);
  }
  
  public static final void showMenuTipDialog(Context paramContext, TipEnum paramTipEnum) {
    String str;
    Intrinsics.checkNotNullParameter(paramContext, "<this>");
    Intrinsics.checkNotNullParameter(paramTipEnum, "type");
    if (TipEnum.OFFLINE == paramTipEnum) {
      str = paramContext.getString(R.string.menu_offline_hint);
    } else {
      str = paramContext.getString(R.string.pls_sign_in_firstly);
    } 
    Intrinsics.checkNotNull(str);
    CustomDialog.build().setMaskColor(paramContext.getColor(R.color.dialogMaskColor)).setCustomView(new ExtensionsKt$showMenuTipDialog$1(str, R.layout.dialog_tip_2)).show();
  }
  
  public static final void showToast(Context paramContext, String paramString) {
    Intrinsics.checkNotNullParameter(paramContext, "<this>");
    Intrinsics.checkNotNullParameter(paramString, "content");
    Toast.makeText(MyApplication.Companion.getContext(), paramString, 0).show();
  }
  
  public static final void showToast(Fragment paramFragment, String paramString) {
    Intrinsics.checkNotNullParameter(paramFragment, "<this>");
    Intrinsics.checkNotNullParameter(paramString, "content");
    Toast.makeText(MyApplication.Companion.getContext(), paramString, 0).show();
  }
  
  public static final void showToastLong(Context paramContext, String paramString) {
    Intrinsics.checkNotNullParameter(paramContext, "<this>");
    Intrinsics.checkNotNullParameter(paramString, "content");
    Toast.makeText(MyApplication.Companion.getContext(), paramString, 1).show();
  }
  
  public static final void startActivity(Context paramContext, Class<?> paramClass) {
    Intrinsics.checkNotNullParameter(paramContext, "<this>");
    Intrinsics.checkNotNullParameter(paramClass, "className");
    paramContext.startActivity(new Intent(paramContext, paramClass));
  }
  
  public static final List<String> stringToList(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "str");
    return StringsKt.split$default(StringsKt.replace$default(paramString, " ", "", false, 4, null), new String[] { "," }, false, 0, 6, null);
  }
  
  public static final String toBigEndian(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "hex");
    return CollectionsKt.joinToString$default(CollectionsKt.reversed(StringsKt.chunked(paramString, 2)), "", null, null, 0, null, null, 62, null);
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\020\016\n\000\n\002\030\002\n\002\b\002\n\002\020\003\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\034\020\004\032\0020\0032\b\020\005\032\004\030\0010\0062\b\020\007\032\004\030\0010\bH\026J\034\020\t\032\0020\0032\b\020\005\032\004\030\0010\0062\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/utils/ExtensionsKt$compressImage$1", "Ltop/zibin/luban/OnNewCompressListener;", "onStart", "", "onSuccess", "source", "", "compressFile", "Ljava/io/File;", "onError", "e", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ExtensionsKt$compressImage$1 implements OnNewCompressListener {
    final Function1<Throwable, Unit> $onError;
    
    final Function1<File, Unit> $onSuccess;
    
    ExtensionsKt$compressImage$1(Function1<? super File, Unit> param1Function1, Function1<? super Throwable, Unit> param1Function11) {}
    
    public void onError(String param1String, Throwable param1Throwable) {
      Function1<Throwable, Unit> function1 = this.$onError;
      Intrinsics.checkNotNull(param1Throwable);
      function1.invoke(param1Throwable);
    }
    
    public void onStart() {}
    
    public void onSuccess(String param1String, File param1File) {
      Function1<File, Unit> function1 = this.$onSuccess;
      Intrinsics.checkNotNull(param1File);
      function1.invoke(param1File);
    }
  }
  
  @Metadata(d1 = {"\000'\n\000\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\020\016\n\000\n\002\030\002\n\002\b\002\n\002\020\003\n\000*\001\000\b\n\030\0002\0020\001J\b\020\002\032\0020\003H\026J\034\020\004\032\0020\0032\b\020\005\032\004\030\0010\0062\b\020\007\032\004\030\0010\bH\026J\034\020\t\032\0020\0032\b\020\005\032\004\030\0010\0062\b\020\n\032\004\030\0010\013H\026¨\006\f"}, d2 = {"com/ltwoo/estep/utils/ExtensionsKt$openAlbumCallback$2$1", "Ltop/zibin/luban/OnNewCompressListener;", "onStart", "", "onSuccess", "source", "", "compressFile", "Ljava/io/File;", "onError", "e", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ExtensionsKt$openAlbumCallback$2$1 implements OnNewCompressListener {
    final OnKeyValueResultCallbackListener $call;
    
    ExtensionsKt$openAlbumCallback$2$1(OnKeyValueResultCallbackListener param1OnKeyValueResultCallbackListener) {}
    
    public void onError(String param1String, Throwable param1Throwable) {
      OnKeyValueResultCallbackListener onKeyValueResultCallbackListener = this.$call;
      if (onKeyValueResultCallbackListener != null)
        onKeyValueResultCallbackListener.onCallback(param1String, ""); 
    }
    
    public void onStart() {}
    
    public void onSuccess(String param1String, File param1File) {
      OnKeyValueResultCallbackListener onKeyValueResultCallbackListener = this.$call;
      if (onKeyValueResultCallbackListener != null) {
        Intrinsics.checkNotNull(param1File);
        onKeyValueResultCallbackListener.onCallback(param1String, param1File.getAbsolutePath());
      } 
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/utils/ExtensionsKt$showMenuTipDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class ExtensionsKt$showMenuTipDialog$1 extends OnBindView<CustomDialog> {
    final String $content;
    
    ExtensionsKt$showMenuTipDialog$1(String param1String, int param1Int) {
      super(param1Int);
    }
    
    private static final void onBind$lambda$1$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      String str = this.$content;
      TextView textView = (TextView)param1View.findViewById(R.id.dialog_tip);
      textView.setText(str);
      textView.setGravity(17);
      ((TextView)param1View.findViewById(R.id.tv_ok)).setOnClickListener(new ExtensionsKt$showMenuTipDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\este\\utils\ExtensionsKt.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */