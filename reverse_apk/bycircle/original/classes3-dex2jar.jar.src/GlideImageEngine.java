import android.content.Context;
import android.widget.ImageView;
import com.bumptech.glide.Glide;
import com.bumptech.glide.RequestBuilder;
import com.bumptech.glide.load.Transformation;
import com.bumptech.glide.load.resource.bitmap.CenterCrop;
import com.bumptech.glide.load.resource.bitmap.RoundedCorners;
import com.luck.picture.lib.engine.ImageEngine;
import com.luck.picture.lib.utils.ActivityCompatHelper;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000,\n\002\030\002\n\002\030\002\n\002\b\003\n\002\020\002\n\000\n\002\030\002\n\000\n\002\020\016\n\000\n\002\030\002\n\000\n\002\020\b\n\002\b\007\030\000 \0232\0020\001:\001\023B\007¢\006\004\b\002\020\003J \020\004\032\0020\0052\006\020\006\032\0020\0072\006\020\b\032\0020\t2\006\020\n\032\0020\013H\026J2\020\004\032\0020\0052\006\020\006\032\0020\0072\006\020\n\032\0020\0132\b\020\b\032\004\030\0010\t2\006\020\f\032\0020\r2\006\020\016\032\0020\rH\026J \020\017\032\0020\0052\006\020\006\032\0020\0072\006\020\b\032\0020\t2\006\020\n\032\0020\013H\026J \020\020\032\0020\0052\006\020\006\032\0020\0072\006\020\b\032\0020\t2\006\020\n\032\0020\013H\026J\020\020\021\032\0020\0052\006\020\006\032\0020\007H\026J\020\020\022\032\0020\0052\006\020\006\032\0020\007H\026¨\006\024"}, d2 = {"LGlideImageEngine;", "Lcom/luck/picture/lib/engine/ImageEngine;", "<init>", "()V", "loadImage", "", "context", "Landroid/content/Context;", "url", "", "imageView", "Landroid/widget/ImageView;", "maxWidth", "", "maxHeight", "loadAlbumCover", "loadGridImage", "pauseRequests", "resumeRequests", "Companion", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class GlideImageEngine implements ImageEngine {
  public static final Companion Companion = new Companion(null);
  
  private static GlideImageEngine instance;
  
  public void loadAlbumCover(Context paramContext, String paramString, ImageView paramImageView) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Intrinsics.checkNotNullParameter(paramString, "url");
    Intrinsics.checkNotNullParameter(paramImageView, "imageView");
    if (!ActivityCompatHelper.assertValidRequest(paramContext))
      return; 
    ((RequestBuilder)((RequestBuilder)((RequestBuilder)Glide.with(paramContext).asBitmap().load(paramString).override(180, 180)).sizeMultiplier(0.5F)).transform(new Transformation[] { (Transformation)new CenterCrop(), (Transformation)new RoundedCorners(8) })).into(paramImageView);
  }
  
  public void loadGridImage(Context paramContext, String paramString, ImageView paramImageView) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Intrinsics.checkNotNullParameter(paramString, "url");
    Intrinsics.checkNotNullParameter(paramImageView, "imageView");
    if (!ActivityCompatHelper.assertValidRequest(paramContext))
      return; 
    ((RequestBuilder)((RequestBuilder)Glide.with(paramContext).load(paramString).override(200, 200)).centerCrop()).into(paramImageView);
  }
  
  public void loadImage(Context paramContext, ImageView paramImageView, String paramString, int paramInt1, int paramInt2) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Intrinsics.checkNotNullParameter(paramImageView, "imageView");
    if (!ActivityCompatHelper.assertValidRequest(paramContext))
      return; 
    Glide.with(paramContext).load(paramString).into(paramImageView);
  }
  
  public void loadImage(Context paramContext, String paramString, ImageView paramImageView) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Intrinsics.checkNotNullParameter(paramString, "url");
    Intrinsics.checkNotNullParameter(paramImageView, "imageView");
    if (!ActivityCompatHelper.assertValidRequest(paramContext))
      return; 
    Glide.with(paramContext).load(paramString).into(paramImageView);
  }
  
  public void pauseRequests(Context paramContext) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Glide.with(paramContext).pauseRequests();
  }
  
  public void resumeRequests(Context paramContext) {
    Intrinsics.checkNotNullParameter(paramContext, "context");
    Glide.with(paramContext).resumeRequests();
  }
  
  @Metadata(d1 = {"\000\024\n\002\030\002\n\002\020\000\n\002\b\003\n\002\030\002\n\002\b\002\b\003\030\0002\0020\001B\t\b\002¢\006\004\b\002\020\003J\b\020\006\032\004\030\0010\005R\020\020\004\032\004\030\0010\005X\016¢\006\002\n\000¨\006\007"}, d2 = {"LGlideImageEngine$Companion;", "", "<init>", "()V", "instance", "LGlideImageEngine;", "createGlideEngine", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Companion {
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
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\GlideImageEngine.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */