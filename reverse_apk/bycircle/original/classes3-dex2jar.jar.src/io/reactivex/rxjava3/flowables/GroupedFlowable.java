package io.reactivex.rxjava3.flowables;

import io.reactivex.rxjava3.core.Flowable;

public abstract class GroupedFlowable<K, T> extends Flowable<T> {
  final K key;
  
  protected GroupedFlowable(K paramK) {
    this.key = paramK;
  }
  
  public K getKey() {
    return this.key;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\flowables\GroupedFlowable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */