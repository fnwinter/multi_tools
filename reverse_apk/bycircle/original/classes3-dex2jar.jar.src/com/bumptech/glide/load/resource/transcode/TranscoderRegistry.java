package com.bumptech.glide.load.resource.transcode;

import java.util.ArrayList;
import java.util.List;

public class TranscoderRegistry {
  private final List<Entry<?, ?>> transcoders = new ArrayList<>();
  
  public <Z, R> ResourceTranscoder<Z, R> get(Class<Z> paramClass, Class<R> paramClass1) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_2
    //   3: aload_1
    //   4: invokevirtual isAssignableFrom : (Ljava/lang/Class;)Z
    //   7: ifeq -> 18
    //   10: invokestatic get : ()Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder;
    //   13: astore_1
    //   14: aload_0
    //   15: monitorexit
    //   16: aload_1
    //   17: areturn
    //   18: aload_0
    //   19: getfield transcoders : Ljava/util/List;
    //   22: invokeinterface iterator : ()Ljava/util/Iterator;
    //   27: astore_3
    //   28: aload_3
    //   29: invokeinterface hasNext : ()Z
    //   34: ifeq -> 68
    //   37: aload_3
    //   38: invokeinterface next : ()Ljava/lang/Object;
    //   43: checkcast com/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry
    //   46: astore #4
    //   48: aload #4
    //   50: aload_1
    //   51: aload_2
    //   52: invokevirtual handles : (Ljava/lang/Class;Ljava/lang/Class;)Z
    //   55: ifeq -> 28
    //   58: aload #4
    //   60: getfield transcoder : Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder;
    //   63: astore_1
    //   64: aload_0
    //   65: monitorexit
    //   66: aload_1
    //   67: areturn
    //   68: new java/lang/IllegalArgumentException
    //   71: astore_3
    //   72: new java/lang/StringBuilder
    //   75: astore #4
    //   77: aload #4
    //   79: invokespecial <init> : ()V
    //   82: aload_3
    //   83: aload #4
    //   85: ldc 'No transcoder registered to transcode from '
    //   87: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   90: aload_1
    //   91: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   94: ldc ' to '
    //   96: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   99: aload_2
    //   100: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   103: invokevirtual toString : ()Ljava/lang/String;
    //   106: invokespecial <init> : (Ljava/lang/String;)V
    //   109: aload_3
    //   110: athrow
    //   111: astore_1
    //   112: aload_0
    //   113: monitorexit
    //   114: aload_1
    //   115: athrow
    // Exception table:
    //   from	to	target	type
    //   2	14	111	finally
    //   18	28	111	finally
    //   28	64	111	finally
    //   68	111	111	finally
    //   112	114	111	finally
  }
  
  public <Z, R> List<Class<R>> getTranscodeClasses(Class<Z> paramClass, Class<R> paramClass1) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/util/ArrayList
    //   5: astore #4
    //   7: aload #4
    //   9: invokespecial <init> : ()V
    //   12: aload_2
    //   13: aload_1
    //   14: invokevirtual isAssignableFrom : (Ljava/lang/Class;)Z
    //   17: ifeq -> 34
    //   20: aload #4
    //   22: aload_2
    //   23: invokeinterface add : (Ljava/lang/Object;)Z
    //   28: pop
    //   29: aload_0
    //   30: monitorexit
    //   31: aload #4
    //   33: areturn
    //   34: aload_0
    //   35: getfield transcoders : Ljava/util/List;
    //   38: invokeinterface iterator : ()Ljava/util/Iterator;
    //   43: astore_3
    //   44: aload_3
    //   45: invokeinterface hasNext : ()Z
    //   50: ifeq -> 82
    //   53: aload_3
    //   54: invokeinterface next : ()Ljava/lang/Object;
    //   59: checkcast com/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry
    //   62: aload_1
    //   63: aload_2
    //   64: invokevirtual handles : (Ljava/lang/Class;Ljava/lang/Class;)Z
    //   67: ifeq -> 44
    //   70: aload #4
    //   72: aload_2
    //   73: invokeinterface add : (Ljava/lang/Object;)Z
    //   78: pop
    //   79: goto -> 44
    //   82: aload_0
    //   83: monitorexit
    //   84: aload #4
    //   86: areturn
    //   87: astore_1
    //   88: aload_0
    //   89: monitorexit
    //   90: aload_1
    //   91: athrow
    // Exception table:
    //   from	to	target	type
    //   2	29	87	finally
    //   34	44	87	finally
    //   44	79	87	finally
    //   88	90	87	finally
  }
  
  public <Z, R> void register(Class<Z> paramClass, Class<R> paramClass1, ResourceTranscoder<Z, R> paramResourceTranscoder) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield transcoders : Ljava/util/List;
    //   6: astore #4
    //   8: new com/bumptech/glide/load/resource/transcode/TranscoderRegistry$Entry
    //   11: astore #5
    //   13: aload #5
    //   15: aload_1
    //   16: aload_2
    //   17: aload_3
    //   18: invokespecial <init> : (Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder;)V
    //   21: aload #4
    //   23: aload #5
    //   25: invokeinterface add : (Ljava/lang/Object;)Z
    //   30: pop
    //   31: aload_0
    //   32: monitorexit
    //   33: return
    //   34: astore_1
    //   35: aload_0
    //   36: monitorexit
    //   37: aload_1
    //   38: athrow
    // Exception table:
    //   from	to	target	type
    //   2	31	34	finally
    //   35	37	34	finally
  }
  
  private static final class Entry<Z, R> {
    private final Class<Z> fromClass;
    
    private final Class<R> toClass;
    
    final ResourceTranscoder<Z, R> transcoder;
    
    Entry(Class<Z> param1Class, Class<R> param1Class1, ResourceTranscoder<Z, R> param1ResourceTranscoder) {
      this.fromClass = param1Class;
      this.toClass = param1Class1;
      this.transcoder = param1ResourceTranscoder;
    }
    
    public boolean handles(Class<?> param1Class1, Class<?> param1Class2) {
      boolean bool;
      if (this.fromClass.isAssignableFrom(param1Class1) && param1Class2.isAssignableFrom(this.toClass)) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\resource\transcode\TranscoderRegistry.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */