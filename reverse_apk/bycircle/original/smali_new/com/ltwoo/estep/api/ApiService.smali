.class public interface abstract Lcom/ltwoo/estep/api/ApiService;
.super Ljava/lang/Object;
.source "ApiService.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u00a0\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\u0008f\u0018\u00002\u00020\u0001J4\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00140\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J\u001e\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u00032\u000e\u0008\u0001\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u001aH'J4\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00020\u001d0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010\u001f\u001a\u0008\u0012\u0004\u0012\u00020 0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010!\u001a\u0008\u0012\u0004\u0012\u00020\"0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010#\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010$\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010%\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010&\u001a\u0008\u0012\u0004\u0012\u00020'0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010(\u001a\u0008\u0012\u0004\u0012\u00020'0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010)\u001a\u0008\u0012\u0004\u0012\u00020*0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010+\u001a\u0008\u0012\u0004\u0012\u00020'0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010,\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010-\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010.\u001a\u0008\u0012\u0004\u0012\u00020/0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u00100\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u00101\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u00102\u001a\u0008\u0012\u0004\u0012\u0002030\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u00104\u001a\u0008\u0012\u0004\u0012\u0002050\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u00106\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J\u001e\u00107\u001a\u0008\u0012\u0004\u0012\u0002080\u00032\u000e\u0008\u0001\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u001aH'J4\u00109\u001a\u0008\u0012\u0004\u0012\u00020:0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010;\u001a\u0008\u0012\u0004\u0012\u00020<0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010=\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010>\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010?\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010@\u001a\u0008\u0012\u0004\u0012\u00020A0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010B\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010C\u001a\u0008\u0012\u0004\u0012\u00020D0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010E\u001a\u0008\u0012\u0004\u0012\u00020*0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010F\u001a\u0008\u0012\u0004\u0012\u00020G0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010H\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010I\u001a\u0008\u0012\u0004\u0012\u00020J0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010K\u001a\u0008\u0012\u0004\u0012\u00020L0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010M\u001a\u0008\u0012\u0004\u0012\u00020N0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010O\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010P\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010Q\u001a\u0008\u0012\u0004\u0012\u00020R0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010S\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010T\u001a\u0008\u0012\u0004\u0012\u00020U0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010V\u001a\u0008\u0012\u0004\u0012\u00020W0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010X\u001a\u0008\u0012\u0004\u0012\u00020Y0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010Z\u001a\u0008\u0012\u0004\u0012\u00020[0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010\\\u001a\u0008\u0012\u0004\u0012\u00020]0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010^\u001a\u0008\u0012\u0004\u0012\u00020_0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010`\u001a\u0008\u0012\u0004\u0012\u00020a0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010b\u001a\u0008\u0012\u0004\u0012\u00020c0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010d\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010e\u001a\u0008\u0012\u0004\u0012\u00020f0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010g\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010h\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010i\u001a\u0008\u0012\u0004\u0012\u00020j0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010k\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010l\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010m\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010n\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'J4\u0010o\u001a\u0008\u0012\u0004\u0012\u00020p0\u00032$\u0008\u0001\u0010\u0005\u001a\u001e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u0006j\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007`\u0008H'\u00a8\u0006q\u00c0\u0006\u0003"
  }
  d2 = {
    "Lcom/ltwoo/estep/api/ApiService;",
    "",
    "login",
    "Lio/reactivex/rxjava3/core/Observable;",
    "Lcom/ltwoo/estep/module/login/LoginBean;",
    "map",
    "Ljava/util/HashMap;",
    "",
    "Lkotlin/collections/HashMap;",
    "setPassword",
    "Lcom/ltwoo/estep/base/BaseBean;",
    "customEquipmentName",
    "resetPassword",
    "captcha",
    "sendSMS",
    "Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;",
    "smsCheck",
    "getDerailleurBrandList",
    "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandList;",
    "getDerailleurBrandCateList",
    "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean;",
    "getDerailleurModelList",
    "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurModelBean;",
    "upload",
    "Lcom/ltwoo/estep/base/UploadBean;",
    "list",
    "",
    "Lokhttp3/MultipartBody$Part;",
    "getUserInfo",
    "Lcom/ltwoo/estep/module/mine/info/MyInfoBean;",
    "updateUserInfo",
    "getEquipmentList",
    "Lcom/ltwoo/estep/module/device/DeviceListBean;",
    "getDeviceId",
    "Lcom/ltwoo/estep/module/device/find_device/DeviceIdBean;",
    "addEquipment",
    "relieveEquipment",
    "batchRelieveEquipment",
    "getSoftRollVersion",
    "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;",
    "getShifterVersion",
    "getSoftRollTwoVersion",
    "Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;",
    "getFrontDerailleurVersion",
    "updateEquipmentVersion",
    "isBindingEquipment",
    "getAppVersionInfo",
    "Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;",
    "userCancellation",
    "userLogout",
    "getGearDataList",
    "Lcom/ltwoo/estep/module/main/GearDataListBean;",
    "getSysTime",
    "Lcom/ltwoo/estep/module/main/SysTimeBean;",
    "feedback",
    "multipleUploads",
    "Lcom/ltwoo/estep/base/UploadMultipleFileBean;",
    "feedbackList",
    "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean;",
    "getMyEquipmentList",
    "Lcom/ltwoo/estep/module/mine/device/MyDeviceBean;",
    "updateEquipment",
    "saveEquipmentData",
    "updatePassword",
    "getEquipmentDetails",
    "Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;",
    "sendMail",
    "forceUpgradeDeviceTypes",
    "Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean;",
    "getForceUpgradeVersion",
    "getAntiCounterfeitInfo",
    "Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;",
    "activateEquipment",
    "listAllProductCategory",
    "Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean;",
    "listByCategory",
    "Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean;",
    "faqSearch",
    "Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean;",
    "manual",
    "releaseDynamic",
    "getDynamicDraft",
    "Lcom/ltwoo/estep/module/community/post_list/DynamicDraftBean;",
    "liked",
    "getDynamicDetails",
    "Lcom/ltwoo/estep/module/community/post_list/DynamicDetailBean;",
    "getMyEquipment",
    "Lcom/ltwoo/estep/module/community/MyEquipmentBean;",
    "postsListIndex",
    "Lcom/ltwoo/estep/module/community/post_list/PostsListIndexBean;",
    "getCommentList",
    "Lcom/ltwoo/estep/module/community/post_list/CommentListBean;",
    "productIndex",
    "Lcom/ltwoo/estep/module/product/ProductIndexBean;",
    "getProductDetail",
    "Lcom/ltwoo/estep/module/product/ProductDetailBean;",
    "getCategoriesByCondition",
    "Lcom/ltwoo/estep/module/product/CategoriesByConditionBean;",
    "getProductList",
    "Lcom/ltwoo/estep/module/product/ProductsListBean;",
    "addBicycleTag",
    "listBicycleTag",
    "Lcom/ltwoo/estep/module/bicycle/BicycleListBean;",
    "batchMoveEquipment",
    "deleteBicycleTag",
    "getBicycleTagById",
    "Lcom/ltwoo/estep/module/bicycle/BicycleDetailBean;",
    "updateBicycleTag",
    "removeEquipment",
    "saveOrUpdateEquipmentSetting",
    "deleteEquipmentSetting",
    "listEquipmentSetting",
    "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/DeviceConfigBean;",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.method public abstract activateEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/activateEquipment"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract addBicycleTag(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/tag/addBicycleTag"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract addEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v2/addEquipment"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract batchMoveEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/tag/batchMoveEquipment"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract batchRelieveEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/batchRelieveEquipment"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract captcha(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "loginregister/userlogin/v2/captcha"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract customEquipmentName(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/customEquipmentName"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract deleteBicycleTag(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/tag/deleteBicycleTag"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract deleteEquipmentSetting(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/deleteEquipmentSetting"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract faqSearch(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/mine/help/FaqSearchListBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "tutorial/faq/search"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract feedback(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "common/opinionfeedback/v1/submit"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract feedbackList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "common/opinionfeedback/v1/getList"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract forceUpgradeDeviceTypes(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "common/version/v2/forceUpgradeDeviceTypes"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getAntiCounterfeitInfo(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/getAntiCounterfeitInfo"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getAppVersionInfo(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "common/version/v1/getAppVersionInfo"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getBicycleTagById(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/bicycle/BicycleDetailBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/tag/getBicycleTagById"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getCategoriesByCondition(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/product/CategoriesByConditionBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "pr/product/category/v1/getCategoriesByCondition"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getCommentList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/community/post_list/CommentListBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "comment/operation/v1/getCommentList"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getDerailleurBrandCateList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "common/derailleur/v1/getDerailleurBrandCateList"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getDerailleurBrandList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandList;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "common/derailleur/v1/getDerailleurBrandList"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getDerailleurModelList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurModelBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "common/derailleur/v1/getDerailleurModelList"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getDeviceId(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/device/find_device/DeviceIdBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/getDeviceId"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getDynamicDetails(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/community/post_list/DynamicDetailBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "dynamic/operation/v1/getDynamicDetails"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getDynamicDraft(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/community/post_list/DynamicDraftBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "dynamic/operation/v1/getDynamicDraft"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getEquipmentDetails(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/getEquipmentDetails"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getEquipmentList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/device/DeviceListBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v2/getEquipmentList"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getForceUpgradeVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "common/version/v1/getForceUpgradeVersion"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getFrontDerailleurVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "common/version/v2/getFrontDerailleurVersion"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getGearDataList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/main/GearDataListBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/getGearDataList"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getMyEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/community/MyEquipmentBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/getMyEquipment"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getMyEquipmentList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/mine/device/MyDeviceBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v2/getMyEquipmentList"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getProductDetail(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/product/ProductDetailBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "pr/product/v2/getProductDetail"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getProductList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/product/ProductsListBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "pr/product/v1/getProductList"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getShifterVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "common/version/v1/getShifterVersion"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getSoftRollTwoVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "common/version/v1/getSoftRollTwoVersion"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getSoftRollVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "common/version/v1/getSoftRollVersion"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getSysTime(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/main/SysTimeBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "common/service/getSysTime"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract getUserInfo(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/mine/info/MyInfoBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "user/operation/v1/getUserInfo"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract isBindingEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/isBindingEquipment"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract liked(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "dynamic/operation/v1/liked"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract listAllProductCategory(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/mine/help/AllProductCateListBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "tutorial/listAllProductCategory"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract listBicycleTag(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/bicycle/BicycleListBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/tag/listBicycleTag"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract listByCategory(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/mine/help/ListByCategoryBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "tutorial/listByCategory"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract listEquipmentSetting(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/DeviceConfigBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/listEquipmentSetting"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract login(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/login/LoginBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "loginregister/userlogin/v2/login"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract manual(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "tutorial/manual"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract multipleUploads(Ljava/util/List;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lokhttp3/MultipartBody$Part;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/UploadMultipleFileBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/Multipart;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "oss/service/v1/uploads"
  .end annotation
  .parameter # Ljava/util/List;
    .annotation runtime Lretrofit2/http/Part;
    .end annotation
  .end parameter
.end method

.method public abstract postsListIndex(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/community/post_list/PostsListIndexBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "dynamic/operation/v1/index"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract productIndex(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/product/ProductIndexBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "pr/product/category/v1/index"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract releaseDynamic(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "dynamic/operation/v1/releaseDynamic"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract relieveEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/relieveEquipment"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract removeEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/tag/removeEquipment"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract resetPassword(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "loginregister/userlogin/v1/resetPassword"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract saveEquipmentData(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/saveEquipmentData"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract saveOrUpdateEquipmentSetting(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/saveOrUpdateEquipmentSetting"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract sendMail(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "email/service/v1/sendMail"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract sendSMS(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "sms/service/v1/sentObtainSmsNew"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract setPassword(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "user/operation/v1/setPassword"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract smsCheck(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "sms/service/v1/smsCheck"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract updateBicycleTag(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/tag/updateBicycleTag"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract updateEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/updateEquipment"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract updateEquipmentVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/updateEquipmentVersion"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract updatePassword(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "bicycle/equipment/v1/updatePassword"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract updateUserInfo(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "user/operation/v1/updateUserInfo"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract upload(Ljava/util/List;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lokhttp3/MultipartBody$Part;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/UploadBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/Multipart;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "oss/service/v1/upload"
  .end annotation
  .parameter # Ljava/util/List;
    .annotation runtime Lretrofit2/http/Part;
    .end annotation
  .end parameter
.end method

.method public abstract userCancellation(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "user/operation/v1/userCancellation"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method

.method public abstract userLogout(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lcom/ltwoo/estep/base/BaseBean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lretrofit2/http/FormUrlEncoded;
  .end annotation
  .annotation runtime Lretrofit2/http/POST;
    value = "user/operation/v1/outLogin"
  .end annotation
  .parameter # Ljava/util/HashMap;
    .annotation runtime Lretrofit2/http/FieldMap;
    .end annotation
  .end parameter
.end method
