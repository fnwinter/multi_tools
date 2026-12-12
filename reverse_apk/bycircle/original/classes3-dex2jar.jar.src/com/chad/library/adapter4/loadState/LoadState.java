package com.chad.library.adapter4.loadState;

import kotlin.Metadata;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000$\n\002\030\002\n\002\020\000\n\000\n\002\020\013\n\002\b\007\n\002\030\002\n\002\030\002\n\002\030\002\n\002\030\002\n\000\b6\030\0002\0020\001:\004\007\b\t\nB\017\b\004\022\006\020\002\032\0020\003¢\006\002\020\004R\021\020\002\032\0020\003¢\006\b\n\000\032\004\b\005\020\006\001\004\013\f\r\016¨\006\017"}, d2 = {"Lcom/chad/library/adapter4/loadState/LoadState;", "", "endOfPaginationReached", "", "(Z)V", "getEndOfPaginationReached", "()Z", "Error", "Loading", "None", "NotLoading", "Lcom/chad/library/adapter4/loadState/LoadState$Error;", "Lcom/chad/library/adapter4/loadState/LoadState$Loading;", "Lcom/chad/library/adapter4/loadState/LoadState$None;", "Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
public abstract class LoadState {
  private final boolean endOfPaginationReached;
  
  private LoadState(boolean paramBoolean) {
    this.endOfPaginationReached = paramBoolean;
  }
  
  public final boolean getEndOfPaginationReached() {
    return this.endOfPaginationReached;
  }
  
  @Metadata(d1 = {"\000*\n\002\030\002\n\002\030\002\n\000\n\002\020\003\n\002\b\004\n\002\020\013\n\000\n\002\020\000\n\000\n\002\020\b\n\000\n\002\020\016\n\000\030\0002\0020\001B\r\022\006\020\002\032\0020\003¢\006\002\020\004J\023\020\007\032\0020\b2\b\020\t\032\004\030\0010\nH\002J\b\020\013\032\0020\fH\026J\b\020\r\032\0020\016H\026R\021\020\002\032\0020\003¢\006\b\n\000\032\004\b\005\020\006¨\006\017"}, d2 = {"Lcom/chad/library/adapter4/loadState/LoadState$Error;", "Lcom/chad/library/adapter4/loadState/LoadState;", "error", "", "(Ljava/lang/Throwable;)V", "getError", "()Ljava/lang/Throwable;", "equals", "", "other", "", "hashCode", "", "toString", "", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class Error extends LoadState {
    private final Throwable error;
    
    public Error(Throwable param1Throwable) {
      super(false, null);
      this.error = param1Throwable;
    }
    
    public boolean equals(Object param1Object) {
      if (param1Object instanceof Error) {
        boolean bool = getEndOfPaginationReached();
        param1Object = param1Object;
        if (bool == param1Object.getEndOfPaginationReached() && Intrinsics.areEqual(this.error, ((Error)param1Object).error))
          return true; 
      } 
      return false;
    }
    
    public final Throwable getError() {
      return this.error;
    }
    
    public int hashCode() {
      return Boolean.hashCode(getEndOfPaginationReached()) + this.error.hashCode();
    }
    
    public String toString() {
      return "Error(endOfPaginationReached=" + getEndOfPaginationReached() + ", error=" + this.error + ')';
    }
  }
  
  @Metadata(d1 = {"\000$\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\013\n\000\n\002\020\000\n\000\n\002\020\b\n\000\n\002\020\016\n\000\bÆ\002\030\0002\0020\001B\007\b\002¢\006\002\020\002J\023\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\002J\b\020\007\032\0020\bH\026J\b\020\t\032\0020\nH\026¨\006\013"}, d2 = {"Lcom/chad/library/adapter4/loadState/LoadState$Loading;", "Lcom/chad/library/adapter4/loadState/LoadState;", "()V", "equals", "", "other", "", "hashCode", "", "toString", "", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class Loading extends LoadState {
    public static final Loading INSTANCE = new Loading();
    
    private Loading() {
      super(false, null);
    }
    
    public boolean equals(Object param1Object) {
      boolean bool;
      if (param1Object instanceof Loading && getEndOfPaginationReached() == ((Loading)param1Object).getEndOfPaginationReached()) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public int hashCode() {
      return Boolean.hashCode(getEndOfPaginationReached());
    }
    
    public String toString() {
      return "Loading(endOfPaginationReached=" + getEndOfPaginationReached() + ')';
    }
  }
  
  @Metadata(d1 = {"\000$\n\002\030\002\n\002\030\002\n\002\b\002\n\002\020\013\n\000\n\002\020\000\n\000\n\002\020\b\n\000\n\002\020\016\n\000\bÆ\002\030\0002\0020\001B\007\b\002¢\006\002\020\002J\023\020\003\032\0020\0042\b\020\005\032\004\030\0010\006H\002J\b\020\007\032\0020\bH\026J\b\020\t\032\0020\nH\026¨\006\013"}, d2 = {"Lcom/chad/library/adapter4/loadState/LoadState$None;", "Lcom/chad/library/adapter4/loadState/LoadState;", "()V", "equals", "", "other", "", "hashCode", "", "toString", "", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class None extends LoadState {
    public static final None INSTANCE = new None();
    
    private None() {
      super(false, null);
    }
    
    public boolean equals(Object param1Object) {
      boolean bool;
      if (param1Object instanceof None && getEndOfPaginationReached() == ((None)param1Object).getEndOfPaginationReached()) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public int hashCode() {
      return Boolean.hashCode(getEndOfPaginationReached());
    }
    
    public String toString() {
      return "None(endOfPaginationReached=" + getEndOfPaginationReached() + ')';
    }
  }
  
  @Metadata(d1 = {"\000&\n\002\030\002\n\002\030\002\n\000\n\002\020\013\n\002\b\003\n\002\020\000\n\000\n\002\020\b\n\000\n\002\020\016\n\002\b\002\030\000 \f2\0020\001:\001\fB\r\022\006\020\002\032\0020\003¢\006\002\020\004J\023\020\005\032\0020\0032\b\020\006\032\004\030\0010\007H\002J\b\020\b\032\0020\tH\026J\b\020\n\032\0020\013H\026¨\006\r"}, d2 = {"Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;", "Lcom/chad/library/adapter4/loadState/LoadState;", "endOfPaginationReached", "", "(Z)V", "equals", "other", "", "hashCode", "", "toString", "", "Companion", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class NotLoading extends LoadState {
    public static final Companion Companion = new Companion(null);
    
    private static final NotLoading Complete = new NotLoading(true);
    
    private static final NotLoading Incomplete = new NotLoading(false);
    
    public NotLoading(boolean param1Boolean) {
      super(param1Boolean, null);
    }
    
    public static final NotLoading getComplete() {
      return Companion.getComplete();
    }
    
    public static final NotLoading getIncomplete() {
      return Companion.getIncomplete();
    }
    
    public boolean equals(Object param1Object) {
      boolean bool;
      if (param1Object instanceof NotLoading && getEndOfPaginationReached() == ((NotLoading)param1Object).getEndOfPaginationReached()) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public int hashCode() {
      return Boolean.hashCode(getEndOfPaginationReached());
    }
    
    public String toString() {
      return "NotLoading(endOfPaginationReached=" + getEndOfPaginationReached() + ')';
    }
    
    @Metadata(d1 = {"\000\024\n\002\030\002\n\002\020\000\n\002\b\002\n\002\030\002\n\002\b\007\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002R\034\020\003\032\0020\0048\006X\004¢\006\016\n\000\022\004\b\005\020\002\032\004\b\006\020\007R\034\020\b\032\0020\0048\006X\004¢\006\016\n\000\022\004\b\t\020\002\032\004\b\n\020\007¨\006\013"}, d2 = {"Lcom/chad/library/adapter4/loadState/LoadState$NotLoading$Companion;", "", "()V", "Complete", "Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;", "getComplete$annotations", "getComplete", "()Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;", "Incomplete", "getIncomplete$annotations", "getIncomplete", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
    public static final class Companion {
      private Companion() {}
      
      public final LoadState.NotLoading getComplete() {
        return LoadState.NotLoading.Complete;
      }
      
      public final LoadState.NotLoading getIncomplete() {
        return LoadState.NotLoading.Incomplete;
      }
    }
  }
  
  @Metadata(d1 = {"\000\024\n\002\030\002\n\002\020\000\n\002\b\002\n\002\030\002\n\002\b\007\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002R\034\020\003\032\0020\0048\006X\004¢\006\016\n\000\022\004\b\005\020\002\032\004\b\006\020\007R\034\020\b\032\0020\0048\006X\004¢\006\016\n\000\022\004\b\t\020\002\032\004\b\n\020\007¨\006\013"}, d2 = {"Lcom/chad/library/adapter4/loadState/LoadState$NotLoading$Companion;", "", "()V", "Complete", "Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;", "getComplete$annotations", "getComplete", "()Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;", "Incomplete", "getIncomplete$annotations", "getIncomplete", "com.github.CymChad.brvah"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
    
    public final LoadState.NotLoading getComplete() {
      return LoadState.NotLoading.Complete;
    }
    
    public final LoadState.NotLoading getIncomplete() {
      return LoadState.NotLoading.Incomplete;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\loadState\LoadState.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */