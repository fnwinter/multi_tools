package com.bumptech.glide.load.engine;

import com.bumptech.glide.load.Key;
import com.bumptech.glide.util.Preconditions;

class EngineResource<Z> implements Resource<Z> {
  private int acquired;
  
  private final boolean isMemoryCacheable;
  
  private final boolean isRecyclable;
  
  private boolean isRecycled;
  
  private final Key key;
  
  private final ResourceListener listener;
  
  private final Resource<Z> resource;
  
  EngineResource(Resource<Z> paramResource, boolean paramBoolean1, boolean paramBoolean2, Key paramKey, ResourceListener paramResourceListener) {
    this.resource = (Resource<Z>)Preconditions.checkNotNull(paramResource);
    this.isMemoryCacheable = paramBoolean1;
    this.isRecyclable = paramBoolean2;
    this.key = paramKey;
    this.listener = (ResourceListener)Preconditions.checkNotNull(paramResourceListener);
  }
  
  void acquire() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield isRecycled : Z
    //   6: ifne -> 22
    //   9: aload_0
    //   10: aload_0
    //   11: getfield acquired : I
    //   14: iconst_1
    //   15: iadd
    //   16: putfield acquired : I
    //   19: aload_0
    //   20: monitorexit
    //   21: return
    //   22: new java/lang/IllegalStateException
    //   25: astore_1
    //   26: aload_1
    //   27: ldc 'Cannot acquire a recycled resource'
    //   29: invokespecial <init> : (Ljava/lang/String;)V
    //   32: aload_1
    //   33: athrow
    //   34: astore_1
    //   35: aload_0
    //   36: monitorexit
    //   37: aload_1
    //   38: athrow
    // Exception table:
    //   from	to	target	type
    //   2	19	34	finally
    //   22	34	34	finally
    //   35	37	34	finally
  }
  
  public Z get() {
    return this.resource.get();
  }
  
  Resource<Z> getResource() {
    return this.resource;
  }
  
  public Class<Z> getResourceClass() {
    return this.resource.getResourceClass();
  }
  
  public int getSize() {
    return this.resource.getSize();
  }
  
  boolean isMemoryCacheable() {
    return this.isMemoryCacheable;
  }
  
  public void recycle() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield acquired : I
    //   6: ifgt -> 52
    //   9: aload_0
    //   10: getfield isRecycled : Z
    //   13: ifne -> 40
    //   16: aload_0
    //   17: iconst_1
    //   18: putfield isRecycled : Z
    //   21: aload_0
    //   22: getfield isRecyclable : Z
    //   25: ifeq -> 37
    //   28: aload_0
    //   29: getfield resource : Lcom/bumptech/glide/load/engine/Resource;
    //   32: invokeinterface recycle : ()V
    //   37: aload_0
    //   38: monitorexit
    //   39: return
    //   40: new java/lang/IllegalStateException
    //   43: astore_1
    //   44: aload_1
    //   45: ldc 'Cannot recycle a resource that has already been recycled'
    //   47: invokespecial <init> : (Ljava/lang/String;)V
    //   50: aload_1
    //   51: athrow
    //   52: new java/lang/IllegalStateException
    //   55: astore_1
    //   56: aload_1
    //   57: ldc 'Cannot recycle a resource while it is still acquired'
    //   59: invokespecial <init> : (Ljava/lang/String;)V
    //   62: aload_1
    //   63: athrow
    //   64: astore_1
    //   65: aload_0
    //   66: monitorexit
    //   67: aload_1
    //   68: athrow
    // Exception table:
    //   from	to	target	type
    //   2	37	64	finally
    //   40	52	64	finally
    //   52	64	64	finally
    //   65	67	64	finally
  }
  
  void release() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield acquired : I
    //   6: istore_2
    //   7: iload_2
    //   8: ifle -> 51
    //   11: iconst_1
    //   12: istore_1
    //   13: iinc #2, -1
    //   16: aload_0
    //   17: iload_2
    //   18: putfield acquired : I
    //   21: iload_2
    //   22: ifne -> 28
    //   25: goto -> 30
    //   28: iconst_0
    //   29: istore_1
    //   30: aload_0
    //   31: monitorexit
    //   32: iload_1
    //   33: ifeq -> 50
    //   36: aload_0
    //   37: getfield listener : Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;
    //   40: aload_0
    //   41: getfield key : Lcom/bumptech/glide/load/Key;
    //   44: aload_0
    //   45: invokeinterface onResourceReleased : (Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineResource;)V
    //   50: return
    //   51: new java/lang/IllegalStateException
    //   54: astore_3
    //   55: aload_3
    //   56: ldc 'Cannot release a recycled or not yet acquired resource'
    //   58: invokespecial <init> : (Ljava/lang/String;)V
    //   61: aload_3
    //   62: athrow
    //   63: astore_3
    //   64: aload_0
    //   65: monitorexit
    //   66: aload_3
    //   67: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	63	finally
    //   16	21	63	finally
    //   30	32	63	finally
    //   51	63	63	finally
    //   64	66	63	finally
  }
  
  public String toString() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/lang/StringBuilder
    //   5: astore_1
    //   6: aload_1
    //   7: ldc 'EngineResource{isMemoryCacheable='
    //   9: invokespecial <init> : (Ljava/lang/String;)V
    //   12: aload_1
    //   13: aload_0
    //   14: getfield isMemoryCacheable : Z
    //   17: invokevirtual append : (Z)Ljava/lang/StringBuilder;
    //   20: ldc ', listener='
    //   22: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   25: aload_0
    //   26: getfield listener : Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;
    //   29: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   32: ldc ', key='
    //   34: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   37: aload_0
    //   38: getfield key : Lcom/bumptech/glide/load/Key;
    //   41: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   44: ldc ', acquired='
    //   46: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   49: aload_0
    //   50: getfield acquired : I
    //   53: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   56: ldc ', isRecycled='
    //   58: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   61: aload_0
    //   62: getfield isRecycled : Z
    //   65: invokevirtual append : (Z)Ljava/lang/StringBuilder;
    //   68: ldc ', resource='
    //   70: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   73: aload_0
    //   74: getfield resource : Lcom/bumptech/glide/load/engine/Resource;
    //   77: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   80: bipush #125
    //   82: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   85: invokevirtual toString : ()Ljava/lang/String;
    //   88: astore_1
    //   89: aload_0
    //   90: monitorexit
    //   91: aload_1
    //   92: areturn
    //   93: astore_1
    //   94: aload_0
    //   95: monitorexit
    //   96: aload_1
    //   97: athrow
    // Exception table:
    //   from	to	target	type
    //   2	89	93	finally
    //   94	96	93	finally
  }
  
  static interface ResourceListener {
    void onResourceReleased(Key param1Key, EngineResource<?> param1EngineResource);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\engine\EngineResource.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */