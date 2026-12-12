package com.king.logx.initialize;

import android.content.Context;
import androidx.startup.Initializer;
import com.king.logx.LogX;
import com.king.logx.logger.ILogger;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000&\n\002\030\002\n\002\030\002\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\020 \n\002\030\002\n\000\n\002\020\013\n\000\030\0002\b\022\004\022\0020\0020\001B\005¢\006\002\020\003J\020\020\004\032\0020\0022\006\020\005\032\0020\006H\026J\032\020\007\032\024\022\020\022\016\022\n\b\001\022\006\022\002\b\0030\0010\t0\bH\026J\020\020\n\032\0020\0132\006\020\005\032\0020\006H\002¨\006\f"}, d2 = {"Lcom/king/logx/initialize/LogXInitializer;", "Landroidx/startup/Initializer;", "Lcom/king/logx/logger/ILogger;", "()V", "create", "context", "Landroid/content/Context;", "dependencies", "", "Ljava/lang/Class;", "isDebuggable", "", "logx_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class LogXInitializer implements Initializer<ILogger> {
  private final boolean isDebuggable(Context paramContext) {
    boolean bool;
    if (((paramContext.getApplicationInfo()).flags & 0x2) != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public ILogger create(Context paramContext) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    LogX.Companion.setDebug$logx_release(isDebuggable(paramContext));
    return (ILogger)LogX.Companion;
  }
  
  public List<Class<? extends Initializer<?>>> dependencies() {
    return CollectionsKt.emptyList();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\logx\initialize\LogXInitializer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */