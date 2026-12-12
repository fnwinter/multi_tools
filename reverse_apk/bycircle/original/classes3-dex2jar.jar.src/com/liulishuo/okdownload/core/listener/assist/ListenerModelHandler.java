package com.liulishuo.okdownload.core.listener.assist;

import android.util.SparseArray;
import com.liulishuo.okdownload.DownloadTask;
import com.liulishuo.okdownload.core.breakpoint.BreakpointInfo;

public class ListenerModelHandler<T extends ListenerModelHandler.ListenerModel> implements ListenerAssist {
  private Boolean alwaysRecoverModel;
  
  private final ModelCreator<T> creator;
  
  final SparseArray<T> modelList = new SparseArray();
  
  volatile T singleTaskModel;
  
  ListenerModelHandler(ModelCreator<T> paramModelCreator) {
    this.creator = paramModelCreator;
  }
  
  T addAndGetModel(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo) {
    // Byte code:
    //   0: aload_0
    //   1: getfield creator : Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ModelCreator;
    //   4: aload_1
    //   5: invokevirtual getId : ()I
    //   8: invokeinterface create : (I)Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    //   13: astore_3
    //   14: aload_0
    //   15: monitorenter
    //   16: aload_0
    //   17: getfield singleTaskModel : Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    //   20: ifnonnull -> 31
    //   23: aload_0
    //   24: aload_3
    //   25: putfield singleTaskModel : Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    //   28: goto -> 43
    //   31: aload_0
    //   32: getfield modelList : Landroid/util/SparseArray;
    //   35: aload_1
    //   36: invokevirtual getId : ()I
    //   39: aload_3
    //   40: invokevirtual put : (ILjava/lang/Object;)V
    //   43: aload_2
    //   44: ifnull -> 54
    //   47: aload_3
    //   48: aload_2
    //   49: invokeinterface onInfoValid : (Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
    //   54: aload_0
    //   55: monitorexit
    //   56: aload_3
    //   57: areturn
    //   58: astore_1
    //   59: aload_0
    //   60: monitorexit
    //   61: aload_1
    //   62: athrow
    // Exception table:
    //   from	to	target	type
    //   16	28	58	finally
    //   31	43	58	finally
    //   47	54	58	finally
    //   54	56	58	finally
    //   59	61	58	finally
  }
  
  T getOrRecoverModel(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo) {
    // Byte code:
    //   0: aload_1
    //   1: invokevirtual getId : ()I
    //   4: istore_3
    //   5: aload_0
    //   6: monitorenter
    //   7: aload_0
    //   8: getfield singleTaskModel : Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    //   11: ifnull -> 36
    //   14: aload_0
    //   15: getfield singleTaskModel : Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    //   18: invokeinterface getId : ()I
    //   23: iload_3
    //   24: if_icmpne -> 36
    //   27: aload_0
    //   28: getfield singleTaskModel : Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    //   31: astore #4
    //   33: goto -> 39
    //   36: aconst_null
    //   37: astore #4
    //   39: aload_0
    //   40: monitorexit
    //   41: aload #4
    //   43: astore #5
    //   45: aload #4
    //   47: ifnonnull -> 63
    //   50: aload_0
    //   51: getfield modelList : Landroid/util/SparseArray;
    //   54: iload_3
    //   55: invokevirtual get : (I)Ljava/lang/Object;
    //   58: checkcast com/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel
    //   61: astore #5
    //   63: aload #5
    //   65: ifnonnull -> 85
    //   68: aload_0
    //   69: invokevirtual isAlwaysRecoverAssistModel : ()Z
    //   72: ifne -> 78
    //   75: goto -> 85
    //   78: aload_0
    //   79: aload_1
    //   80: aload_2
    //   81: invokevirtual addAndGetModel : (Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    //   84: areturn
    //   85: aload #5
    //   87: areturn
    //   88: astore_1
    //   89: aload_0
    //   90: monitorexit
    //   91: aload_1
    //   92: athrow
    // Exception table:
    //   from	to	target	type
    //   7	33	88	finally
    //   39	41	88	finally
    //   89	91	88	finally
  }
  
  public boolean isAlwaysRecoverAssistModel() {
    boolean bool;
    Boolean bool1 = this.alwaysRecoverModel;
    if (bool1 != null && bool1.booleanValue()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  T removeOrCreate(DownloadTask paramDownloadTask, BreakpointInfo paramBreakpointInfo) {
    // Byte code:
    //   0: aload_1
    //   1: invokevirtual getId : ()I
    //   4: istore_3
    //   5: aload_0
    //   6: monitorenter
    //   7: aload_0
    //   8: getfield singleTaskModel : Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    //   11: ifnull -> 40
    //   14: aload_0
    //   15: getfield singleTaskModel : Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    //   18: invokeinterface getId : ()I
    //   23: iload_3
    //   24: if_icmpne -> 40
    //   27: aload_0
    //   28: getfield singleTaskModel : Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    //   31: astore_1
    //   32: aload_0
    //   33: aconst_null
    //   34: putfield singleTaskModel : Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    //   37: goto -> 60
    //   40: aload_0
    //   41: getfield modelList : Landroid/util/SparseArray;
    //   44: iload_3
    //   45: invokevirtual get : (I)Ljava/lang/Object;
    //   48: checkcast com/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel
    //   51: astore_1
    //   52: aload_0
    //   53: getfield modelList : Landroid/util/SparseArray;
    //   56: iload_3
    //   57: invokevirtual remove : (I)V
    //   60: aload_0
    //   61: monitorexit
    //   62: aload_1
    //   63: astore #4
    //   65: aload_1
    //   66: ifnonnull -> 97
    //   69: aload_0
    //   70: getfield creator : Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ModelCreator;
    //   73: iload_3
    //   74: invokeinterface create : (I)Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    //   79: astore_1
    //   80: aload_1
    //   81: astore #4
    //   83: aload_2
    //   84: ifnull -> 97
    //   87: aload_1
    //   88: aload_2
    //   89: invokeinterface onInfoValid : (Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
    //   94: aload_1
    //   95: astore #4
    //   97: aload #4
    //   99: areturn
    //   100: astore_1
    //   101: aload_0
    //   102: monitorexit
    //   103: aload_1
    //   104: athrow
    // Exception table:
    //   from	to	target	type
    //   7	37	100	finally
    //   40	60	100	finally
    //   60	62	100	finally
    //   101	103	100	finally
  }
  
  public void setAlwaysRecoverAssistModel(boolean paramBoolean) {
    this.alwaysRecoverModel = Boolean.valueOf(paramBoolean);
  }
  
  public void setAlwaysRecoverAssistModelIfNotSet(boolean paramBoolean) {
    if (this.alwaysRecoverModel == null)
      this.alwaysRecoverModel = Boolean.valueOf(paramBoolean); 
  }
  
  static interface ListenerModel {
    int getId();
    
    void onInfoValid(BreakpointInfo param1BreakpointInfo);
  }
  
  public static interface ModelCreator<T extends ListenerModel> {
    T create(int param1Int);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\listener\assist\ListenerModelHandler.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */