package com.bumptech.glide.load.model;

import com.bumptech.glide.load.Encoder;
import com.bumptech.glide.load.Options;
import com.bumptech.glide.load.engine.bitmap_recycle.ArrayPool;
import java.io.File;
import java.io.InputStream;

public class StreamEncoder implements Encoder<InputStream> {
  private static final String TAG = "StreamEncoder";
  
  private final ArrayPool byteArrayPool;
  
  public StreamEncoder(ArrayPool paramArrayPool) {
    this.byteArrayPool = paramArrayPool;
  }
  
  public boolean encode(InputStream paramInputStream, File paramFile, Options paramOptions) {
    // Byte code:
    //   0: aload_0
    //   1: getfield byteArrayPool : Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    //   4: ldc 65536
    //   6: ldc [B
    //   8: invokeinterface get : (ILjava/lang/Class;)Ljava/lang/Object;
    //   13: checkcast [B
    //   16: astore #9
    //   18: iconst_0
    //   19: istore #5
    //   21: aconst_null
    //   22: astore #7
    //   24: aconst_null
    //   25: astore #8
    //   27: aload #8
    //   29: astore_3
    //   30: new java/io/FileOutputStream
    //   33: astore #6
    //   35: aload #8
    //   37: astore_3
    //   38: aload #6
    //   40: aload_2
    //   41: invokespecial <init> : (Ljava/io/File;)V
    //   44: aload_1
    //   45: aload #9
    //   47: invokevirtual read : ([B)I
    //   50: istore #4
    //   52: iload #4
    //   54: iconst_m1
    //   55: if_icmpeq -> 71
    //   58: aload #6
    //   60: aload #9
    //   62: iconst_0
    //   63: iload #4
    //   65: invokevirtual write : ([BII)V
    //   68: goto -> 44
    //   71: aload #6
    //   73: invokevirtual close : ()V
    //   76: aload #6
    //   78: invokevirtual close : ()V
    //   81: aload_0
    //   82: getfield byteArrayPool : Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    //   85: aload #9
    //   87: invokeinterface put : (Ljava/lang/Object;)V
    //   92: iconst_1
    //   93: istore #5
    //   95: goto -> 161
    //   98: astore_1
    //   99: aload #6
    //   101: astore_3
    //   102: goto -> 164
    //   105: astore_2
    //   106: aload #6
    //   108: astore_1
    //   109: goto -> 120
    //   112: astore_1
    //   113: goto -> 164
    //   116: astore_2
    //   117: aload #7
    //   119: astore_1
    //   120: aload_1
    //   121: astore_3
    //   122: ldc 'StreamEncoder'
    //   124: iconst_3
    //   125: invokestatic isLoggable : (Ljava/lang/String;I)Z
    //   128: ifeq -> 142
    //   131: aload_1
    //   132: astore_3
    //   133: ldc 'StreamEncoder'
    //   135: ldc 'Failed to encode data onto the OutputStream'
    //   137: aload_2
    //   138: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   141: pop
    //   142: aload_1
    //   143: ifnull -> 150
    //   146: aload_1
    //   147: invokevirtual close : ()V
    //   150: aload_0
    //   151: getfield byteArrayPool : Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    //   154: aload #9
    //   156: invokeinterface put : (Ljava/lang/Object;)V
    //   161: iload #5
    //   163: ireturn
    //   164: aload_3
    //   165: ifnull -> 172
    //   168: aload_3
    //   169: invokevirtual close : ()V
    //   172: aload_0
    //   173: getfield byteArrayPool : Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    //   176: aload #9
    //   178: invokeinterface put : (Ljava/lang/Object;)V
    //   183: aload_1
    //   184: athrow
    //   185: astore_1
    //   186: goto -> 81
    //   189: astore_1
    //   190: goto -> 150
    //   193: astore_2
    //   194: goto -> 172
    // Exception table:
    //   from	to	target	type
    //   30	35	116	java/io/IOException
    //   30	35	112	finally
    //   38	44	116	java/io/IOException
    //   38	44	112	finally
    //   44	52	105	java/io/IOException
    //   44	52	98	finally
    //   58	68	105	java/io/IOException
    //   58	68	98	finally
    //   71	76	105	java/io/IOException
    //   71	76	98	finally
    //   76	81	185	java/io/IOException
    //   122	131	112	finally
    //   133	142	112	finally
    //   146	150	189	java/io/IOException
    //   168	172	193	java/io/IOException
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\model\StreamEncoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */