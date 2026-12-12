package com.bumptech.glide.provider;

import com.bumptech.glide.load.Encoder;
import java.util.ArrayList;
import java.util.List;

public class EncoderRegistry {
  private final List<Entry<?>> encoders = new ArrayList<>();
  
  public <T> void append(Class<T> paramClass, Encoder<T> paramEncoder) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield encoders : Ljava/util/List;
    //   6: astore #4
    //   8: new com/bumptech/glide/provider/EncoderRegistry$Entry
    //   11: astore_3
    //   12: aload_3
    //   13: aload_1
    //   14: aload_2
    //   15: invokespecial <init> : (Ljava/lang/Class;Lcom/bumptech/glide/load/Encoder;)V
    //   18: aload #4
    //   20: aload_3
    //   21: invokeinterface add : (Ljava/lang/Object;)Z
    //   26: pop
    //   27: aload_0
    //   28: monitorexit
    //   29: return
    //   30: astore_1
    //   31: aload_0
    //   32: monitorexit
    //   33: aload_1
    //   34: athrow
    // Exception table:
    //   from	to	target	type
    //   2	27	30	finally
    //   31	33	30	finally
  }
  
  public <T> Encoder<T> getEncoder(Class<T> paramClass) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield encoders : Ljava/util/List;
    //   6: invokeinterface iterator : ()Ljava/util/Iterator;
    //   11: astore_3
    //   12: aload_3
    //   13: invokeinterface hasNext : ()Z
    //   18: ifeq -> 48
    //   21: aload_3
    //   22: invokeinterface next : ()Ljava/lang/Object;
    //   27: checkcast com/bumptech/glide/provider/EncoderRegistry$Entry
    //   30: astore_2
    //   31: aload_2
    //   32: aload_1
    //   33: invokevirtual handles : (Ljava/lang/Class;)Z
    //   36: ifeq -> 12
    //   39: aload_2
    //   40: getfield encoder : Lcom/bumptech/glide/load/Encoder;
    //   43: astore_1
    //   44: aload_0
    //   45: monitorexit
    //   46: aload_1
    //   47: areturn
    //   48: aload_0
    //   49: monitorexit
    //   50: aconst_null
    //   51: areturn
    //   52: astore_1
    //   53: aload_0
    //   54: monitorexit
    //   55: aload_1
    //   56: athrow
    // Exception table:
    //   from	to	target	type
    //   2	12	52	finally
    //   12	44	52	finally
    //   53	55	52	finally
  }
  
  public <T> void prepend(Class<T> paramClass, Encoder<T> paramEncoder) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield encoders : Ljava/util/List;
    //   6: astore #4
    //   8: new com/bumptech/glide/provider/EncoderRegistry$Entry
    //   11: astore_3
    //   12: aload_3
    //   13: aload_1
    //   14: aload_2
    //   15: invokespecial <init> : (Ljava/lang/Class;Lcom/bumptech/glide/load/Encoder;)V
    //   18: aload #4
    //   20: iconst_0
    //   21: aload_3
    //   22: invokeinterface add : (ILjava/lang/Object;)V
    //   27: aload_0
    //   28: monitorexit
    //   29: return
    //   30: astore_1
    //   31: aload_0
    //   32: monitorexit
    //   33: aload_1
    //   34: athrow
    // Exception table:
    //   from	to	target	type
    //   2	27	30	finally
    //   31	33	30	finally
  }
  
  private static final class Entry<T> {
    private final Class<T> dataClass;
    
    final Encoder<T> encoder;
    
    Entry(Class<T> param1Class, Encoder<T> param1Encoder) {
      this.dataClass = param1Class;
      this.encoder = param1Encoder;
    }
    
    boolean handles(Class<?> param1Class) {
      return this.dataClass.isAssignableFrom(param1Class);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\provider\EncoderRegistry.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */