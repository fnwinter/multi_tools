package com.ltwoo.estep.utils;

import android.content.Context;
import android.view.View;
import android.widget.TextView;
import com.blankj.utilcode.util.AppUtils;
import com.blankj.utilcode.util.FileUtils;
import com.dinuscxj.progressbar.CircleProgressBar;
import com.kongzue.dialogx.dialogs.CustomDialog;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.liulishuo.okdownload.DownloadListener;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.SpeedCalculator;
import com.liulishuo.okdownload.core.breakpoint.BlockInfo;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;
import com.liulishuo.okdownload.core.cause.EndCause;
import com.liulishuo.okdownload.core.listener.DownloadListener4WithSpeed;
import com.liulishuo.okdownload.core.listener.assist.Listener4SpeedAssistExtend;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.R;
import com.ltwoo.estep.app.MyApplication;
import com.ltwoo.estep.module.app_update.AppVersionInfoBean;
import java.io.File;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\0004\n\002\030\002\n\002\020\000\n\002\b\003\n\002\020\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\020\016\n\000\n\002\020\b\n\000\n\002\030\002\n\002\b\004\bÆ\002\030\0002\0020\001B\t\b\002¢\006\004\b\002\020\003J\026\020\004\032\0020\0052\006\020\006\032\0020\0072\006\020\b\032\0020\tJ\030\020\n\032\0020\0052\006\020\013\032\0020\f2\006\020\r\032\0020\016H\002J\036\020\017\032\0020\0202\006\020\021\032\0020\f2\006\020\022\032\0020\f2\006\020\023\032\0020\f¨\006\024"}, d2 = {"Lcom/ltwoo/estep/utils/DownLoadUtil;", "", "<init>", "()V", "showUpdateDialog", "", "context", "Landroid/content/Context;", "info", "Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;", "showDownloadDialog", "downUrl", "", "type", "", "createDownloadTask", "Lcom/liulishuo/okdownload/DownloadTask;", "url", "filePath", "fileName", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class DownLoadUtil {
  public static final DownLoadUtil INSTANCE = new DownLoadUtil();
  
  private final void showDownloadDialog(String paramString, int paramInt) {
    CustomDialog.build().setCancelable(false).setMaskColor(MyApplication.Companion.getContext().getColor(R.color.dialogMaskColor)).setCustomView(new DownLoadUtil$showDownloadDialog$1(paramString, paramInt, R.layout.dialog_downloading)).show();
  }
  
  public final DownloadTask createDownloadTask(String paramString1, String paramString2, String paramString3) {
    Intrinsics.checkNotNullParameter(paramString1, "url");
    Intrinsics.checkNotNullParameter(paramString2, "filePath");
    Intrinsics.checkNotNullParameter(paramString3, "fileName");
    DownloadTask downloadTask = (new DownloadTask.Builder(paramString1, new File(paramString2))).setFilename(paramString3).setFilenameFromResponse(Boolean.valueOf(false)).setPassIfAlreadyCompleted(false).setConnectionCount(1).setPreAllocateLength(false).setMinIntervalMillisCallbackProcess(500).setWifiRequired(false).setAutoCallbackToUIThread(true).setPriority(0).setReadBufferSize(4096).setFlushBufferSize(16384).setSyncBufferSize(65536).setSyncBufferIntervalMillis(2000).build();
    Intrinsics.checkNotNullExpressionValue(downloadTask, "build(...)");
    return downloadTask;
  }
  
  public final void showUpdateDialog(Context paramContext, AppVersionInfoBean.DataBean paramDataBean) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Intrinsics.checkNotNullParameter(paramDataBean, "info");
    if (AppConfig.getEnvironment() == AppConfig.EnvironmentEnum.GOOGLE)
      return; 
    int i = paramDataBean.updateType;
    String str = paramDataBean.downUrl;
    CustomDialog.build().setCancelable(false).setMaskColor(paramContext.getColor(R.color.dialogMaskColor)).setCustomView(new DownLoadUtil$showUpdateDialog$1(i, paramContext, paramDataBean, str, R.layout.dialog_app_update)).show();
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "v", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DownLoadUtil$showDownloadDialog$1 extends OnBindView<CustomDialog> {
    final String $downUrl;
    
    final int $type;
    
    DownLoadUtil$showDownloadDialog$1(String param1String, int param1Int1, int param1Int2) {
      super(param1Int2);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      String str1 = this.$downUrl;
      int i = this.$type;
      CircleProgressBar circleProgressBar = (CircleProgressBar)param1View.findViewById(R.id.progressBar);
      String str2 = AppConfig.getUpdateFilePath();
      String str3 = AppConfig.getUpdateApkName();
      FileUtils.delete(str2 + "/" + str3);
      DownLoadUtil.INSTANCE.createDownloadTask(str1, AppConfig.getUpdateFilePath(), AppConfig.getUpdateApkName()).enqueue((DownloadListener)new DownLoadUtil$showDownloadDialog$1$onBind$1$1(param1CustomDialog, i, circleProgressBar));
    }
    
    @Metadata(d1 = {"\000e\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002\n\002\020\b\n\000\n\002\020%\n\002\020\016\n\002\020!\n\002\b\005\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\020\013\n\000\n\002\030\002\n\002\b\002\n\002\020\t\n\002\b\004\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J2\020\006\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\030\020\t\032\024\022\004\022\0020\013\022\n\022\b\022\004\022\0020\0130\f0\nH\026J:\020\r\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\006\020\016\032\0020\b2\030\020\017\032\024\022\004\022\0020\013\022\n\022\b\022\004\022\0020\0130\f0\nH\026J*\020\020\032\0020\0032\006\020\004\032\0020\0052\006\020\021\032\0020\0222\b\020\023\032\004\030\0010\0242\006\020\025\032\0020\026H\026J(\020\027\032\0020\0032\006\020\004\032\0020\0052\006\020\030\032\0020\0312\006\020\032\032\0020\0332\006\020\034\032\0020\035H\026J(\020\036\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\006\020\037\032\0020 2\006\020!\032\0020\026H\026J \020\"\032\0020\0032\006\020\004\032\0020\0052\006\020#\032\0020 2\006\020\025\032\0020\026H\026J*\020$\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\b\020\030\032\004\030\0010%2\006\020!\032\0020\026H\026¨\006&"}, d2 = {"com/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1$onBind$1$1", "Lcom/liulishuo/okdownload/core/listener/DownloadListener4WithSpeed;", "taskStart", "", "task", "Lcom/liulishuo/okdownload/DownloadTask;", "connectStart", "blockIndex", "", "requestHeaderFields", "", "", "", "connectEnd", "responseCode", "responseHeaderFields", "taskEnd", "cause", "Lcom/liulishuo/okdownload/core/cause/EndCause;", "realCause", "Ljava/lang/Exception;", "taskSpeed", "Lcom/liulishuo/okdownload/SpeedCalculator;", "infoReady", "info", "Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;", "fromBreakpoint", "", "model", "Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;", "progressBlock", "currentBlockOffset", "", "blockSpeed", "progress", "currentOffset", "blockEnd", "Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class DownLoadUtil$showDownloadDialog$1$onBind$1$1 extends DownloadListener4WithSpeed {
      final CustomDialog $dialog;
      
      final CircleProgressBar $progressBar;
      
      final int $type;
      
      DownLoadUtil$showDownloadDialog$1$onBind$1$1(CustomDialog param1CustomDialog, int param1Int, CircleProgressBar param1CircleProgressBar) {}
      
      public void blockEnd(DownloadTask param1DownloadTask, int param1Int, BlockInfo param1BlockInfo, SpeedCalculator param1SpeedCalculator) {
        Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
        Intrinsics.checkNotNullParameter(param1SpeedCalculator, "blockSpeed");
      }
      
      public void connectEnd(DownloadTask param1DownloadTask, int param1Int1, int param1Int2, Map<String, List<String>> param1Map) {
        Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
        Intrinsics.checkNotNullParameter(param1Map, "responseHeaderFields");
      }
      
      public void connectStart(DownloadTask param1DownloadTask, int param1Int, Map<String, List<String>> param1Map) {
        Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
        Intrinsics.checkNotNullParameter(param1Map, "requestHeaderFields");
      }
      
      public void infoReady(DownloadTask param1DownloadTask, BreakpointInfo param1BreakpointInfo, boolean param1Boolean, Listener4SpeedAssistExtend.Listener4SpeedModel param1Listener4SpeedModel) {
        Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
        Intrinsics.checkNotNullParameter(param1BreakpointInfo, "info");
        Intrinsics.checkNotNullParameter(param1Listener4SpeedModel, "model");
        this.$progressBar.setMax((int)param1BreakpointInfo.getTotalLength());
      }
      
      public void progress(DownloadTask param1DownloadTask, long param1Long, SpeedCalculator param1SpeedCalculator) {
        Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
        Intrinsics.checkNotNullParameter(param1SpeedCalculator, "taskSpeed");
        this.$progressBar.setProgress((int)param1Long);
      }
      
      public void progressBlock(DownloadTask param1DownloadTask, int param1Int, long param1Long, SpeedCalculator param1SpeedCalculator) {
        Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
        Intrinsics.checkNotNullParameter(param1SpeedCalculator, "blockSpeed");
      }
      
      public void taskEnd(DownloadTask param1DownloadTask, EndCause param1EndCause, Exception param1Exception, SpeedCalculator param1SpeedCalculator) {
        Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
        Intrinsics.checkNotNullParameter(param1EndCause, "cause");
        Intrinsics.checkNotNullParameter(param1SpeedCalculator, "taskSpeed");
        if (param1EndCause == EndCause.COMPLETED) {
          CustomDialog customDialog = this.$dialog;
          if (customDialog != null)
            customDialog.dismiss(); 
          File file = param1DownloadTask.getFile();
          if (file != null && file.exists())
            AppUtils.installApp(file); 
        } else {
          if (this.$type != 2) {
            CustomDialog customDialog = this.$dialog;
            if (customDialog != null)
              customDialog.dismiss(); 
          } 
          Context context = MyApplication.Companion.getContext();
          String str = MyApplication.Companion.getContext().getString(R.string.download_error);
          Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
          ExtensionsKt.showToastLong(context, str);
        } 
      }
      
      public void taskStart(DownloadTask param1DownloadTask) {
        Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      }
    }
  }
  
  @Metadata(d1 = {"\000e\n\000\n\002\030\002\n\000\n\002\020\002\n\000\n\002\030\002\n\002\b\002\n\002\020\b\n\000\n\002\020%\n\002\020\016\n\002\020!\n\002\b\005\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\002\b\002\n\002\030\002\n\000\n\002\020\013\n\000\n\002\030\002\n\002\b\002\n\002\020\t\n\002\b\004\n\002\030\002\n\000*\001\000\b\n\030\0002\0020\001J\020\020\002\032\0020\0032\006\020\004\032\0020\005H\026J2\020\006\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\030\020\t\032\024\022\004\022\0020\013\022\n\022\b\022\004\022\0020\0130\f0\nH\026J:\020\r\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\006\020\016\032\0020\b2\030\020\017\032\024\022\004\022\0020\013\022\n\022\b\022\004\022\0020\0130\f0\nH\026J*\020\020\032\0020\0032\006\020\004\032\0020\0052\006\020\021\032\0020\0222\b\020\023\032\004\030\0010\0242\006\020\025\032\0020\026H\026J(\020\027\032\0020\0032\006\020\004\032\0020\0052\006\020\030\032\0020\0312\006\020\032\032\0020\0332\006\020\034\032\0020\035H\026J(\020\036\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\006\020\037\032\0020 2\006\020!\032\0020\026H\026J \020\"\032\0020\0032\006\020\004\032\0020\0052\006\020#\032\0020 2\006\020\025\032\0020\026H\026J*\020$\032\0020\0032\006\020\004\032\0020\0052\006\020\007\032\0020\b2\b\020\030\032\004\030\0010%2\006\020!\032\0020\026H\026¨\006&"}, d2 = {"com/ltwoo/estep/utils/DownLoadUtil$showDownloadDialog$1$onBind$1$1", "Lcom/liulishuo/okdownload/core/listener/DownloadListener4WithSpeed;", "taskStart", "", "task", "Lcom/liulishuo/okdownload/DownloadTask;", "connectStart", "blockIndex", "", "requestHeaderFields", "", "", "", "connectEnd", "responseCode", "responseHeaderFields", "taskEnd", "cause", "Lcom/liulishuo/okdownload/core/cause/EndCause;", "realCause", "Ljava/lang/Exception;", "taskSpeed", "Lcom/liulishuo/okdownload/SpeedCalculator;", "infoReady", "info", "Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;", "fromBreakpoint", "", "model", "Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;", "progressBlock", "currentBlockOffset", "", "blockSpeed", "progress", "currentOffset", "blockEnd", "Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DownLoadUtil$showDownloadDialog$1$onBind$1$1 extends DownloadListener4WithSpeed {
    final CustomDialog $dialog;
    
    final CircleProgressBar $progressBar;
    
    final int $type;
    
    DownLoadUtil$showDownloadDialog$1$onBind$1$1(CustomDialog param1CustomDialog, int param1Int, CircleProgressBar param1CircleProgressBar) {}
    
    public void blockEnd(DownloadTask param1DownloadTask, int param1Int, BlockInfo param1BlockInfo, SpeedCalculator param1SpeedCalculator) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1SpeedCalculator, "blockSpeed");
    }
    
    public void connectEnd(DownloadTask param1DownloadTask, int param1Int1, int param1Int2, Map<String, List<String>> param1Map) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1Map, "responseHeaderFields");
    }
    
    public void connectStart(DownloadTask param1DownloadTask, int param1Int, Map<String, List<String>> param1Map) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1Map, "requestHeaderFields");
    }
    
    public void infoReady(DownloadTask param1DownloadTask, BreakpointInfo param1BreakpointInfo, boolean param1Boolean, Listener4SpeedAssistExtend.Listener4SpeedModel param1Listener4SpeedModel) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1BreakpointInfo, "info");
      Intrinsics.checkNotNullParameter(param1Listener4SpeedModel, "model");
      this.$progressBar.setMax((int)param1BreakpointInfo.getTotalLength());
    }
    
    public void progress(DownloadTask param1DownloadTask, long param1Long, SpeedCalculator param1SpeedCalculator) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1SpeedCalculator, "taskSpeed");
      this.$progressBar.setProgress((int)param1Long);
    }
    
    public void progressBlock(DownloadTask param1DownloadTask, int param1Int, long param1Long, SpeedCalculator param1SpeedCalculator) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1SpeedCalculator, "blockSpeed");
    }
    
    public void taskEnd(DownloadTask param1DownloadTask, EndCause param1EndCause, Exception param1Exception, SpeedCalculator param1SpeedCalculator) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
      Intrinsics.checkNotNullParameter(param1EndCause, "cause");
      Intrinsics.checkNotNullParameter(param1SpeedCalculator, "taskSpeed");
      if (param1EndCause == EndCause.COMPLETED) {
        CustomDialog customDialog = this.$dialog;
        if (customDialog != null)
          customDialog.dismiss(); 
        File file = param1DownloadTask.getFile();
        if (file != null && file.exists())
          AppUtils.installApp(file); 
      } else {
        if (this.$type != 2) {
          CustomDialog customDialog = this.$dialog;
          if (customDialog != null)
            customDialog.dismiss(); 
        } 
        Context context = MyApplication.Companion.getContext();
        String str = MyApplication.Companion.getContext().getString(R.string.download_error);
        Intrinsics.checkNotNullExpressionValue(str, "getString(...)");
        ExtensionsKt.showToastLong(context, str);
      } 
    }
    
    public void taskStart(DownloadTask param1DownloadTask) {
      Intrinsics.checkNotNullParameter(param1DownloadTask, "task");
    }
  }
  
  @Metadata(d1 = {"\000\035\n\000\n\002\030\002\n\002\030\002\n\000\n\002\020\002\n\002\b\002\n\002\030\002\n\000*\001\000\b\n\030\0002\b\022\004\022\0020\0020\001J\034\020\003\032\0020\0042\b\020\005\032\004\030\0010\0022\b\020\006\032\004\030\0010\007H\026¨\006\b"}, d2 = {"com/ltwoo/estep/utils/DownLoadUtil$showUpdateDialog$1", "Lcom/kongzue/dialogx/interfaces/OnBindView;", "Lcom/kongzue/dialogx/dialogs/CustomDialog;", "onBind", "", "dialog", "view", "Landroid/view/View;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class DownLoadUtil$showUpdateDialog$1 extends OnBindView<CustomDialog> {
    final Context $context;
    
    final String $downUrl;
    
    final AppVersionInfoBean.DataBean $info;
    
    final int $type;
    
    DownLoadUtil$showUpdateDialog$1(int param1Int1, Context param1Context, AppVersionInfoBean.DataBean param1DataBean, String param1String, int param1Int2) {
      super(param1Int2);
    }
    
    private static final void onBind$lambda$2$lambda$0(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1CustomDialog);
      param1CustomDialog.dismiss();
    }
    
    private static final void onBind$lambda$2$lambda$1(String param1String, int param1Int, View param1View) {
      DownLoadUtil downLoadUtil = DownLoadUtil.INSTANCE;
      Intrinsics.checkNotNull(param1String);
      downLoadUtil.showDownloadDialog(param1String, param1Int);
    }
    
    public void onBind(CustomDialog param1CustomDialog, View param1View) {
      Intrinsics.checkNotNull(param1View);
      int i = this.$type;
      Context context = this.$context;
      AppVersionInfoBean.DataBean dataBean = this.$info;
      String str1 = this.$downUrl;
      TextView textView4 = (TextView)param1View.findViewById(R.id.dialog_title);
      TextView textView3 = (TextView)param1View.findViewById(R.id.tv_update_txt);
      TextView textView2 = (TextView)param1View.findViewById(R.id.tv_update);
      TextView textView1 = (TextView)param1View.findViewById(R.id.tv_cancel);
      if (i != 1)
        textView1.setVisibility(8); 
      String str4 = context.getString(R.string.dialog_update_title);
      String str3 = dataBean.version;
      textView4.setText(str4 + " " + str3);
      String str2 = dataBean.content;
      Intrinsics.checkNotNullExpressionValue(str2, "content");
      textView3.setText(ExtensionsKt.replaceBr(str2));
      textView1.setOnClickListener(new DownLoadUtil$showUpdateDialog$1$$ExternalSyntheticLambda0(param1CustomDialog));
      textView2.setOnClickListener(new DownLoadUtil$showUpdateDialog$1$$ExternalSyntheticLambda1(str1, i));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\este\\utils\DownLoadUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */