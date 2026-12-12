import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;

@Metadata(d1 = {"\000\024\n\002\030\002\n\002\020\000\n\002\b\003\n\002\030\002\n\002\b\002\b\003\030\0002\0020\001B\t\b\002¢\006\004\b\002\020\003J\b\020\006\032\004\030\0010\005R\020\020\004\032\004\030\0010\005X\016¢\006\002\n\000¨\006\007"}, d2 = {"LGlideImageEngine$Companion;", "", "<init>", "()V", "instance", "LGlideImageEngine;", "createGlideEngine", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class Companion {
  private Companion() {}
  
  public final GlideImageEngine createGlideEngine() {
    // Byte code:
    //   0: invokestatic access$getInstance$cp : ()LGlideImageEngine;
    //   3: ifnonnull -> 47
    //   6: ldc GlideImageEngine
    //   8: monitorenter
    //   9: invokestatic access$getInstance$cp : ()LGlideImageEngine;
    //   12: ifnonnull -> 31
    //   15: getstatic GlideImageEngine.Companion : LGlideImageEngine$Companion;
    //   18: astore_1
    //   19: new GlideImageEngine
    //   22: astore_1
    //   23: aload_1
    //   24: invokespecial <init> : ()V
    //   27: aload_1
    //   28: invokestatic access$setInstance$cp : (LGlideImageEngine;)V
    //   31: getstatic kotlin/Unit.INSTANCE : Lkotlin/Unit;
    //   34: astore_1
    //   35: ldc GlideImageEngine
    //   37: monitorexit
    //   38: goto -> 47
    //   41: astore_1
    //   42: ldc GlideImageEngine
    //   44: monitorexit
    //   45: aload_1
    //   46: athrow
    //   47: invokestatic access$getInstance$cp : ()LGlideImageEngine;
    //   50: areturn
    // Exception table:
    //   from	to	target	type
    //   9	31	41	finally
    //   31	35	41	finally
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\GlideImageEngine$Companion.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */