package com.luck.picture.lib.config;

import java.util.LinkedList;

public class SelectorProviders {
  private static volatile SelectorProviders selectorProviders;
  
  private final LinkedList<SelectorConfig> selectionConfigsQueue = new LinkedList<>();
  
  public static SelectorProviders getInstance() {
    // Byte code:
    //   0: getstatic com/luck/picture/lib/config/SelectorProviders.selectorProviders : Lcom/luck/picture/lib/config/SelectorProviders;
    //   3: ifnonnull -> 39
    //   6: ldc com/luck/picture/lib/config/SelectorProviders
    //   8: monitorenter
    //   9: getstatic com/luck/picture/lib/config/SelectorProviders.selectorProviders : Lcom/luck/picture/lib/config/SelectorProviders;
    //   12: ifnonnull -> 27
    //   15: new com/luck/picture/lib/config/SelectorProviders
    //   18: astore_0
    //   19: aload_0
    //   20: invokespecial <init> : ()V
    //   23: aload_0
    //   24: putstatic com/luck/picture/lib/config/SelectorProviders.selectorProviders : Lcom/luck/picture/lib/config/SelectorProviders;
    //   27: ldc com/luck/picture/lib/config/SelectorProviders
    //   29: monitorexit
    //   30: goto -> 39
    //   33: astore_0
    //   34: ldc com/luck/picture/lib/config/SelectorProviders
    //   36: monitorexit
    //   37: aload_0
    //   38: athrow
    //   39: getstatic com/luck/picture/lib/config/SelectorProviders.selectorProviders : Lcom/luck/picture/lib/config/SelectorProviders;
    //   42: areturn
    // Exception table:
    //   from	to	target	type
    //   9	27	33	finally
    //   27	30	33	finally
    //   34	37	33	finally
  }
  
  public void addSelectorConfigQueue(SelectorConfig paramSelectorConfig) {
    this.selectionConfigsQueue.add(paramSelectorConfig);
  }
  
  public void destroy() {
    SelectorConfig selectorConfig = getSelectorConfig();
    if (selectorConfig != null) {
      selectorConfig.destroy();
      this.selectionConfigsQueue.remove(selectorConfig);
    } 
  }
  
  public SelectorConfig getSelectorConfig() {
    SelectorConfig selectorConfig;
    if (this.selectionConfigsQueue.size() > 0) {
      selectorConfig = this.selectionConfigsQueue.getLast();
    } else {
      selectorConfig = new SelectorConfig();
    } 
    return selectorConfig;
  }
  
  public void reset() {
    for (byte b = 0; b < this.selectionConfigsQueue.size(); b++) {
      SelectorConfig selectorConfig = this.selectionConfigsQueue.get(b);
      if (selectorConfig != null)
        selectorConfig.destroy(); 
    } 
    this.selectionConfigsQueue.clear();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\config\SelectorProviders.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */