package com.bumptech.glide.load.engine.executor;

import java.io.File;
import java.io.FilenameFilter;
import java.util.regex.Pattern;

final class RuntimeCompat {
  private static final String CPU_LOCATION = "/sys/devices/system/cpu/";
  
  private static final String CPU_NAME_REGEX = "cpu[0-9]+";
  
  private static final String TAG = "GlideRuntimeCompat";
  
  static int availableProcessors() {
    return Runtime.getRuntime().availableProcessors();
  }
  
  private static int getCoreCountPre17() {
    // Byte code:
    //   0: invokestatic allowThreadDiskReads : ()Landroid/os/StrictMode$ThreadPolicy;
    //   3: astore_2
    //   4: new java/io/File
    //   7: astore_1
    //   8: aload_1
    //   9: ldc '/sys/devices/system/cpu/'
    //   11: invokespecial <init> : (Ljava/lang/String;)V
    //   14: ldc 'cpu[0-9]+'
    //   16: invokestatic compile : (Ljava/lang/String;)Ljava/util/regex/Pattern;
    //   19: astore #4
    //   21: new com/bumptech/glide/load/engine/executor/RuntimeCompat$1
    //   24: astore_3
    //   25: aload_3
    //   26: aload #4
    //   28: invokespecial <init> : (Ljava/util/regex/Pattern;)V
    //   31: aload_1
    //   32: aload_3
    //   33: invokevirtual listFiles : (Ljava/io/FilenameFilter;)[Ljava/io/File;
    //   36: astore_1
    //   37: aload_2
    //   38: invokestatic setThreadPolicy : (Landroid/os/StrictMode$ThreadPolicy;)V
    //   41: goto -> 70
    //   44: astore_1
    //   45: ldc 'GlideRuntimeCompat'
    //   47: bipush #6
    //   49: invokestatic isLoggable : (Ljava/lang/String;I)Z
    //   52: ifeq -> 64
    //   55: ldc 'GlideRuntimeCompat'
    //   57: ldc 'Failed to calculate accurate cpu count'
    //   59: aload_1
    //   60: invokestatic e : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   63: pop
    //   64: aload_2
    //   65: invokestatic setThreadPolicy : (Landroid/os/StrictMode$ThreadPolicy;)V
    //   68: aconst_null
    //   69: astore_1
    //   70: aload_1
    //   71: ifnull -> 80
    //   74: aload_1
    //   75: arraylength
    //   76: istore_0
    //   77: goto -> 82
    //   80: iconst_0
    //   81: istore_0
    //   82: iconst_1
    //   83: iload_0
    //   84: invokestatic max : (II)I
    //   87: ireturn
    //   88: astore_1
    //   89: aload_2
    //   90: invokestatic setThreadPolicy : (Landroid/os/StrictMode$ThreadPolicy;)V
    //   93: aload_1
    //   94: athrow
    // Exception table:
    //   from	to	target	type
    //   4	37	44	finally
    //   45	64	88	finally
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\engine\executor\RuntimeCompat.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */