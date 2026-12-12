package com.bumptech.glide.provider;

import com.bumptech.glide.load.ResourceDecoder;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ResourceDecoderRegistry {
  private final List<String> bucketPriorityList = new ArrayList<>();
  
  private final Map<String, List<Entry<?, ?>>> decoders = new HashMap<>();
  
  private List<Entry<?, ?>> getOrAddEntryList(String paramString) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield bucketPriorityList : Ljava/util/List;
    //   6: aload_1
    //   7: invokeinterface contains : (Ljava/lang/Object;)Z
    //   12: ifne -> 26
    //   15: aload_0
    //   16: getfield bucketPriorityList : Ljava/util/List;
    //   19: aload_1
    //   20: invokeinterface add : (Ljava/lang/Object;)Z
    //   25: pop
    //   26: aload_0
    //   27: getfield decoders : Ljava/util/Map;
    //   30: aload_1
    //   31: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   36: checkcast java/util/List
    //   39: astore_3
    //   40: aload_3
    //   41: astore_2
    //   42: aload_3
    //   43: ifnonnull -> 66
    //   46: new java/util/ArrayList
    //   49: astore_2
    //   50: aload_2
    //   51: invokespecial <init> : ()V
    //   54: aload_0
    //   55: getfield decoders : Ljava/util/Map;
    //   58: aload_1
    //   59: aload_2
    //   60: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   65: pop
    //   66: aload_0
    //   67: monitorexit
    //   68: aload_2
    //   69: areturn
    //   70: astore_1
    //   71: aload_0
    //   72: monitorexit
    //   73: aload_1
    //   74: athrow
    // Exception table:
    //   from	to	target	type
    //   2	26	70	finally
    //   26	40	70	finally
    //   46	66	70	finally
    //   71	73	70	finally
  }
  
  public <T, R> void append(String paramString, ResourceDecoder<T, R> paramResourceDecoder, Class<T> paramClass, Class<R> paramClass1) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: invokespecial getOrAddEntryList : (Ljava/lang/String;)Ljava/util/List;
    //   7: astore_1
    //   8: new com/bumptech/glide/provider/ResourceDecoderRegistry$Entry
    //   11: astore #5
    //   13: aload #5
    //   15: aload_3
    //   16: aload #4
    //   18: aload_2
    //   19: invokespecial <init> : (Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/ResourceDecoder;)V
    //   22: aload_1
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
  
  public <T, R> List<ResourceDecoder<T, R>> getDecoders(Class<T> paramClass, Class<R> paramClass1) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/util/ArrayList
    //   5: astore #4
    //   7: aload #4
    //   9: invokespecial <init> : ()V
    //   12: aload_0
    //   13: getfield bucketPriorityList : Ljava/util/List;
    //   16: invokeinterface iterator : ()Ljava/util/Iterator;
    //   21: astore_3
    //   22: aload_3
    //   23: invokeinterface hasNext : ()Z
    //   28: ifeq -> 123
    //   31: aload_3
    //   32: invokeinterface next : ()Ljava/lang/Object;
    //   37: checkcast java/lang/String
    //   40: astore #5
    //   42: aload_0
    //   43: getfield decoders : Ljava/util/Map;
    //   46: aload #5
    //   48: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   53: checkcast java/util/List
    //   56: astore #5
    //   58: aload #5
    //   60: ifnonnull -> 66
    //   63: goto -> 22
    //   66: aload #5
    //   68: invokeinterface iterator : ()Ljava/util/Iterator;
    //   73: astore #5
    //   75: aload #5
    //   77: invokeinterface hasNext : ()Z
    //   82: ifeq -> 22
    //   85: aload #5
    //   87: invokeinterface next : ()Ljava/lang/Object;
    //   92: checkcast com/bumptech/glide/provider/ResourceDecoderRegistry$Entry
    //   95: astore #6
    //   97: aload #6
    //   99: aload_1
    //   100: aload_2
    //   101: invokevirtual handles : (Ljava/lang/Class;Ljava/lang/Class;)Z
    //   104: ifeq -> 75
    //   107: aload #4
    //   109: aload #6
    //   111: getfield decoder : Lcom/bumptech/glide/load/ResourceDecoder;
    //   114: invokeinterface add : (Ljava/lang/Object;)Z
    //   119: pop
    //   120: goto -> 75
    //   123: aload_0
    //   124: monitorexit
    //   125: aload #4
    //   127: areturn
    //   128: astore_1
    //   129: aload_0
    //   130: monitorexit
    //   131: aload_1
    //   132: athrow
    // Exception table:
    //   from	to	target	type
    //   2	22	128	finally
    //   22	58	128	finally
    //   66	75	128	finally
    //   75	120	128	finally
    //   129	131	128	finally
  }
  
  public <T, R> List<Class<R>> getResourceClasses(Class<T> paramClass, Class<R> paramClass1) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/util/ArrayList
    //   5: astore #4
    //   7: aload #4
    //   9: invokespecial <init> : ()V
    //   12: aload_0
    //   13: getfield bucketPriorityList : Ljava/util/List;
    //   16: invokeinterface iterator : ()Ljava/util/Iterator;
    //   21: astore_3
    //   22: aload_3
    //   23: invokeinterface hasNext : ()Z
    //   28: ifeq -> 138
    //   31: aload_3
    //   32: invokeinterface next : ()Ljava/lang/Object;
    //   37: checkcast java/lang/String
    //   40: astore #5
    //   42: aload_0
    //   43: getfield decoders : Ljava/util/Map;
    //   46: aload #5
    //   48: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   53: checkcast java/util/List
    //   56: astore #5
    //   58: aload #5
    //   60: ifnonnull -> 66
    //   63: goto -> 22
    //   66: aload #5
    //   68: invokeinterface iterator : ()Ljava/util/Iterator;
    //   73: astore #6
    //   75: aload #6
    //   77: invokeinterface hasNext : ()Z
    //   82: ifeq -> 22
    //   85: aload #6
    //   87: invokeinterface next : ()Ljava/lang/Object;
    //   92: checkcast com/bumptech/glide/provider/ResourceDecoderRegistry$Entry
    //   95: astore #5
    //   97: aload #5
    //   99: aload_1
    //   100: aload_2
    //   101: invokevirtual handles : (Ljava/lang/Class;Ljava/lang/Class;)Z
    //   104: ifeq -> 75
    //   107: aload #4
    //   109: aload #5
    //   111: getfield resourceClass : Ljava/lang/Class;
    //   114: invokeinterface contains : (Ljava/lang/Object;)Z
    //   119: ifne -> 75
    //   122: aload #4
    //   124: aload #5
    //   126: getfield resourceClass : Ljava/lang/Class;
    //   129: invokeinterface add : (Ljava/lang/Object;)Z
    //   134: pop
    //   135: goto -> 75
    //   138: aload_0
    //   139: monitorexit
    //   140: aload #4
    //   142: areturn
    //   143: astore_1
    //   144: aload_0
    //   145: monitorexit
    //   146: aload_1
    //   147: athrow
    // Exception table:
    //   from	to	target	type
    //   2	22	143	finally
    //   22	58	143	finally
    //   66	75	143	finally
    //   75	135	143	finally
    //   144	146	143	finally
  }
  
  public <T, R> void prepend(String paramString, ResourceDecoder<T, R> paramResourceDecoder, Class<T> paramClass, Class<R> paramClass1) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: invokespecial getOrAddEntryList : (Ljava/lang/String;)Ljava/util/List;
    //   7: astore_1
    //   8: new com/bumptech/glide/provider/ResourceDecoderRegistry$Entry
    //   11: astore #5
    //   13: aload #5
    //   15: aload_3
    //   16: aload #4
    //   18: aload_2
    //   19: invokespecial <init> : (Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/ResourceDecoder;)V
    //   22: aload_1
    //   23: iconst_0
    //   24: aload #5
    //   26: invokeinterface add : (ILjava/lang/Object;)V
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
  
  public void setBucketPriorityList(List<String> paramList) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/util/ArrayList
    //   5: astore_2
    //   6: aload_2
    //   7: aload_0
    //   8: getfield bucketPriorityList : Ljava/util/List;
    //   11: invokespecial <init> : (Ljava/util/Collection;)V
    //   14: aload_0
    //   15: getfield bucketPriorityList : Ljava/util/List;
    //   18: invokeinterface clear : ()V
    //   23: aload_1
    //   24: invokeinterface iterator : ()Ljava/util/Iterator;
    //   29: astore_3
    //   30: aload_3
    //   31: invokeinterface hasNext : ()Z
    //   36: ifeq -> 65
    //   39: aload_3
    //   40: invokeinterface next : ()Ljava/lang/Object;
    //   45: checkcast java/lang/String
    //   48: astore #4
    //   50: aload_0
    //   51: getfield bucketPriorityList : Ljava/util/List;
    //   54: aload #4
    //   56: invokeinterface add : (Ljava/lang/Object;)Z
    //   61: pop
    //   62: goto -> 30
    //   65: aload_2
    //   66: invokeinterface iterator : ()Ljava/util/Iterator;
    //   71: astore_3
    //   72: aload_3
    //   73: invokeinterface hasNext : ()Z
    //   78: ifeq -> 115
    //   81: aload_3
    //   82: invokeinterface next : ()Ljava/lang/Object;
    //   87: checkcast java/lang/String
    //   90: astore_2
    //   91: aload_1
    //   92: aload_2
    //   93: invokeinterface contains : (Ljava/lang/Object;)Z
    //   98: ifne -> 72
    //   101: aload_0
    //   102: getfield bucketPriorityList : Ljava/util/List;
    //   105: aload_2
    //   106: invokeinterface add : (Ljava/lang/Object;)Z
    //   111: pop
    //   112: goto -> 72
    //   115: aload_0
    //   116: monitorexit
    //   117: return
    //   118: astore_1
    //   119: aload_0
    //   120: monitorexit
    //   121: aload_1
    //   122: athrow
    // Exception table:
    //   from	to	target	type
    //   2	30	118	finally
    //   30	62	118	finally
    //   65	72	118	finally
    //   72	112	118	finally
    //   119	121	118	finally
  }
  
  private static class Entry<T, R> {
    private final Class<T> dataClass;
    
    final ResourceDecoder<T, R> decoder;
    
    final Class<R> resourceClass;
    
    public Entry(Class<T> param1Class, Class<R> param1Class1, ResourceDecoder<T, R> param1ResourceDecoder) {
      this.dataClass = param1Class;
      this.resourceClass = param1Class1;
      this.decoder = param1ResourceDecoder;
    }
    
    public boolean handles(Class<?> param1Class1, Class<?> param1Class2) {
      boolean bool;
      if (this.dataClass.isAssignableFrom(param1Class1) && param1Class2.isAssignableFrom(this.resourceClass)) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\provider\ResourceDecoderRegistry.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */