.class public abstract Lcom/chad/library/adapter4/BaseQuickAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "BaseQuickAdapter.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;,
    Lcom/chad/library/adapter4/BaseQuickAdapter$Companion;,
    Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;,
    Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildLongClickListener;,
    Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener;,
    Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemLongClickListener;,
    Lcom/chad/library/adapter4/BaseQuickAdapter$OnViewAttachStateChangeListener;,
    Lcom/chad/library/adapter4/BaseQuickAdapter$WhenMappings;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    "VH:",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    ">",
    "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nBaseQuickAdapter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BaseQuickAdapter.kt\ncom/chad/library/adapter4/BaseQuickAdapter\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,831:1\n1855#2,2:832\n1855#2,2:834\n350#2,7:836\n1#3:843\n*S KotlinDebug\n*F\n+ 1 BaseQuickAdapter.kt\ncom/chad/library/adapter4/BaseQuickAdapter\n*L\n290#1:832,2\n297#1:834,2\n431#1:836,7\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u00aa\u0001\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u001e\n\u0002\u0008\u0010\n\u0002\u0010\t\n\u0002\u0008\u0013\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\n\u0008&\u0018\u0000 \u0094\u0001*\u0008\u0008\u0000\u0010\u0001*\u00020\u0002*\u0008\u0008\u0001\u0010\u0003*\u00020\u00042\u0008\u0012\u0004\u0012\u00020\u00040\u0005:\u000e\u0093\u0001\u0094\u0001\u0095\u0001\u0096\u0001\u0097\u0001\u0098\u0001\u0099\u0001B\u0015\u0012\u000e\u0008\u0002\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0007\u00a2\u0006\u0002\u0010\u0008J\u0015\u0010F\u001a\u00020G2\u0006\u0010H\u001a\u00028\u0000H\u0016\u00a2\u0006\u0002\u0010IJ\u001f\u0010F\u001a\u00020G2\u0008\u0008\u0001\u0010J\u001a\u00020/2\u0006\u0010H\u001a\u00028\u0000H\u0016\u00a2\u0006\u0002\u0010KJ \u0010L\u001a\u00020G2\u0008\u0008\u0001\u0010J\u001a\u00020/2\u000c\u0010M\u001a\u0008\u0012\u0004\u0012\u00028\u00000NH\u0016J\u0016\u0010L\u001a\u00020G2\u000c\u0010M\u001a\u0008\u0012\u0004\u0012\u00028\u00000NH\u0016J*\u0010O\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u00002\u0008\u0008\u0001\u0010P\u001a\u00020/2\u000c\u0010Q\u001a\u0008\u0012\u0004\u0012\u00028\u000002J*\u0010R\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u00002\u0008\u0008\u0001\u0010P\u001a\u00020/2\u000c\u0010Q\u001a\u0008\u0012\u0004\u0012\u00028\u000004J\u001a\u0010S\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u00002\u0006\u0010Q\u001a\u00020;J\u001d\u0010T\u001a\u00020G2\u0006\u0010U\u001a\u00028\u00012\u0006\u0010V\u001a\u00020/H\u0014\u00a2\u0006\u0002\u0010WJ\u0006\u0010X\u001a\u00020GJ\u0016\u0010Y\u001a\u00020\u000c2\u000e\u0008\u0002\u0010Z\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0007J\u0017\u0010[\u001a\u0004\u0018\u00018\u00002\u0008\u0008\u0001\u0010J\u001a\u00020/\u00a2\u0006\u0002\u0010\\J\u0006\u0010]\u001a\u00020/J\u0016\u0010]\u001a\u00020/2\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0007H\u0014J\u0010\u0010^\u001a\u00020_2\u0006\u0010J\u001a\u00020/H\u0016J\u000e\u0010`\u001a\u00020/2\u0006\u0010J\u001a\u00020/J\u001e\u0010`\u001a\u00020/2\u0006\u0010J\u001a\u00020/2\u000c\u0010Z\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0007H\u0014J\u000e\u0010a\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u000106J\u000e\u0010b\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u000108J\u0010\u0010c\u001a\u00020\u000c2\u0006\u0010d\u001a\u00020/H\u0016J\u0013\u0010e\u001a\u00020/2\u0006\u0010f\u001a\u00028\u0000\u00a2\u0006\u0002\u0010gJ\u0018\u0010h\u001a\u00020G2\u0006\u0010i\u001a\u00020/2\u0006\u0010j\u001a\u00020/H\u0016J\u0010\u0010k\u001a\u00020G2\u0006\u0010>\u001a\u00020\nH\u0017J'\u0010l\u001a\u00020G2\u0006\u0010m\u001a\u00028\u00012\u0006\u0010J\u001a\u00020/2\u0008\u0010f\u001a\u0004\u0018\u00018\u0000H$\u00a2\u0006\u0002\u0010nJ5\u0010l\u001a\u00020G2\u0006\u0010m\u001a\u00028\u00012\u0006\u0010J\u001a\u00020/2\u0008\u0010f\u001a\u0004\u0018\u00018\u00002\u000c\u0010o\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0007H\u0014\u00a2\u0006\u0002\u0010pJ\u0016\u0010l\u001a\u00020G2\u0006\u0010m\u001a\u00020\u00042\u0006\u0010J\u001a\u00020/J$\u0010l\u001a\u00020G2\u0006\u0010m\u001a\u00020\u00042\u0006\u0010J\u001a\u00020/2\u000c\u0010o\u001a\u0008\u0012\u0004\u0012\u00020\u00020:J%\u0010q\u001a\u00028\u00012\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010r\u001a\u00020s2\u0006\u0010V\u001a\u00020/H$\u00a2\u0006\u0002\u0010tJ\u0016\u0010q\u001a\u00020\u00042\u0006\u0010r\u001a\u00020s2\u0006\u0010V\u001a\u00020/J\u0010\u0010u\u001a\u00020G2\u0006\u0010>\u001a\u00020\nH\u0017J\u0018\u0010v\u001a\u00020G2\u0006\u0010w\u001a\u00020\u00162\u0006\u0010J\u001a\u00020/H\u0014J\u0018\u0010x\u001a\u00020\u000c2\u0006\u0010w\u001a\u00020\u00162\u0006\u0010J\u001a\u00020/H\u0014J\u0018\u0010y\u001a\u00020G2\u0006\u0010w\u001a\u00020\u00162\u0006\u0010J\u001a\u00020/H\u0014J\u0018\u0010z\u001a\u00020\u000c2\u0006\u0010w\u001a\u00020\u00162\u0006\u0010J\u001a\u00020/H\u0014J\u0010\u0010{\u001a\u00020G2\u0006\u0010m\u001a\u00020\u0004H\u0017J\u0010\u0010|\u001a\u00020G2\u0006\u0010m\u001a\u00020\u0004H\u0017J\u0015\u0010}\u001a\u00020G2\u0006\u0010H\u001a\u00028\u0000H\u0016\u00a2\u0006\u0002\u0010IJ\u0012\u0010~\u001a\u00020G2\u0008\u0008\u0001\u0010J\u001a\u00020/H\u0016J\u0012\u0010\u001a\u00020G2\u0008\u0010\u0080\u0001\u001a\u00030\u0081\u0001H\u0016J\u001d\u0010\u0082\u0001\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u00002\u0008\u0008\u0001\u0010P\u001a\u00020/J\u001d\u0010\u0083\u0001\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u00002\u0008\u0008\u0001\u0010P\u001a\u00020/J\u000f\u0010\u0084\u0001\u001a\u00020G2\u0006\u0010Q\u001a\u00020;J\u0011\u0010\u0085\u0001\u001a\u00020G2\u0006\u0010m\u001a\u00020\u0004H\u0002J!\u0010\u0086\u0001\u001a\u00020G2\u0008\u0008\u0001\u0010J\u001a\u00020/2\u0006\u0010H\u001a\u00028\u0000H\u0096\u0002\u00a2\u0006\u0002\u0010KJ\u001c\u0010\u0087\u0001\u001a\u00020G2\u0006\u0010\u0011\u001a\u00020\u00122\t\u0008\u0001\u0010\u0088\u0001\u001a\u00020/H\u0007J\u0010\u0010)\u001a\u00020G2\u0008\u0010\u0089\u0001\u001a\u00030\u008a\u0001J#\u0010\u008b\u0001\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u00002\u000e\u0010Q\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u000106J#\u0010\u008c\u0001\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u00002\u000e\u0010Q\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u000108J\u001a\u0010\u008d\u0001\u001a\u00020G2\u0006\u0010\u0011\u001a\u00020\u00122\t\u0008\u0001\u0010\u0088\u0001\u001a\u00020/J\u001b\u0010\u008e\u0001\u001a\u00020G2\u0008\u0010\u008f\u0001\u001a\u00030\u0090\u00012\u0006\u0010m\u001a\u00020\u0004H\u0014J\u0019\u0010\u0091\u0001\u001a\u00020G2\u000e\u0010Z\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u00010\u0007H\u0016J\u0019\u0010\u0092\u0001\u001a\u00020G2\u0006\u0010i\u001a\u00020/2\u0006\u0010j\u001a\u00020/H\u0016R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000b\u001a\u00020\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0011\u001a\u00020\u00128F\u00a2\u0006\u0006\u001a\u0004\u0008\u0013\u0010\u0014R.\u0010\u0017\u001a\u0004\u0018\u00010\u00162\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u00168F@FX\u0087\u000e\u00a2\u0006\u0012\u0012\u0004\u0008\u0018\u0010\u0019\u001a\u0004\u0008\u001a\u0010\u001b\"\u0004\u0008\u001c\u0010\u001dR\u001a\u0010\u001e\u001a\u00020\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001e\u0010\u000e\"\u0004\u0008\u001f\u0010\u0010R*\u0010 \u001a\u00020\u000c2\u0006\u0010\u0015\u001a\u00020\u000c8F@FX\u0087\u000e\u00a2\u0006\u0012\u0012\u0004\u0008!\u0010\u0019\u001a\u0004\u0008 \u0010\u000e\"\u0004\u0008\"\u0010\u0010R$\u0010#\u001a\u00020\u000c2\u0006\u0010\u0015\u001a\u00020\u000c@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008#\u0010\u000e\"\u0004\u0008$\u0010\u0010R(\u0010&\u001a\u0004\u0018\u00010%2\u0008\u0010\u0015\u001a\u0004\u0018\u00010%@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008'\u0010(\"\u0004\u0008)\u0010*R \u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0007X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008+\u0010,\"\u0004\u0008-\u0010\u0008R\u000e\u0010.\u001a\u00020/X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u00100\u001a\u0010\u0012\n\u0012\u0008\u0012\u0004\u0012\u00028\u000002\u0018\u000101X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u00103\u001a\u0010\u0012\n\u0012\u0008\u0012\u0004\u0012\u00028\u000004\u0018\u000101X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u00105\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u000106X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u00107\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u000108X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u00109\u001a\n\u0012\u0004\u0012\u00020;\u0018\u00010:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010<\u001a\u0008\u0012\u0004\u0012\u00028\u00000:8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008=\u0010,R\u0011\u0010>\u001a\u00020\n8F\u00a2\u0006\u0006\u001a\u0004\u0008?\u0010@R(\u0010A\u001a\u0004\u0018\u00010\u00162\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0016@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008B\u0010\u001b\"\u0004\u0008C\u0010\u001dR\u0016\u0010D\u001a\u00020\u000c*\u00020\u00048\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008D\u0010E\u00a8\u0006\u009a\u0001"
  }
  d2 = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "T",
    "",
    "VH",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
    "items",
    "",
    "(Ljava/util/List;)V",
    "_recyclerView",
    "Landroidx/recyclerview/widget/RecyclerView;",
    "animationEnable",
    "",
    "getAnimationEnable",
    "()Z",
    "setAnimationEnable",
    "(Z)V",
    "context",
    "Landroid/content/Context;",
    "getContext",
    "()Landroid/content/Context;",
    "value",
    "Landroid/view/View;",
    "emptyView",
    "getEmptyView$annotations",
    "()V",
    "getEmptyView",
    "()Landroid/view/View;",
    "setEmptyView",
    "(Landroid/view/View;)V",
    "isAnimationFirstOnly",
    "setAnimationFirstOnly",
    "isEmptyViewEnable",
    "isEmptyViewEnable$annotations",
    "setEmptyViewEnable",
    "isStateViewEnable",
    "setStateViewEnable",
    "Lcom/chad/library/adapter4/animation/ItemAnimator;",
    "itemAnimation",
    "getItemAnimation",
    "()Lcom/chad/library/adapter4/animation/ItemAnimator;",
    "setItemAnimation",
    "(Lcom/chad/library/adapter4/animation/ItemAnimator;)V",
    "getItems",
    "()Ljava/util/List;",
    "setItems",
    "mLastPosition",
    "",
    "mOnItemChildClickArray",
    "Landroid/util/SparseArray;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;",
    "mOnItemChildLongClickArray",
    "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildLongClickListener;",
    "mOnItemClickListener",
    "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener;",
    "mOnItemLongClickListener",
    "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemLongClickListener;",
    "mOnViewAttachStateChangeListeners",
    "",
    "Lcom/chad/library/adapter4/BaseQuickAdapter$OnViewAttachStateChangeListener;",
    "mutableItems",
    "getMutableItems",
    "recyclerView",
    "getRecyclerView",
    "()Landroidx/recyclerview/widget/RecyclerView;",
    "stateView",
    "getStateView",
    "setStateView",
    "isEmptyViewHolder",
    "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z",
    "add",
    "",
    "data",
    "(Ljava/lang/Object;)V",
    "position",
    "(ILjava/lang/Object;)V",
    "addAll",
    "collection",
    "",
    "addOnItemChildClickListener",
    "id",
    "listener",
    "addOnItemChildLongClickListener",
    "addOnViewAttachStateChangeListener",
    "bindViewClickListener",
    "viewHolder",
    "viewType",
    "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V",
    "clearOnViewAttachStateChangeListener",
    "displayEmptyView",
    "list",
    "getItem",
    "(I)Ljava/lang/Object;",
    "getItemCount",
    "getItemId",
    "",
    "getItemViewType",
    "getOnItemClickListener",
    "getOnItemLongClickListener",
    "isFullSpanItem",
    "itemType",
    "itemIndexOfFirst",
    "item",
    "(Ljava/lang/Object;)I",
    "move",
    "fromPosition",
    "toPosition",
    "onAttachedToRecyclerView",
    "onBindViewHolder",
    "holder",
    "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V",
    "payloads",
    "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;Ljava/util/List;)V",
    "onCreateViewHolder",
    "parent",
    "Landroid/view/ViewGroup;",
    "(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "onDetachedFromRecyclerView",
    "onItemChildClick",
    "v",
    "onItemChildLongClick",
    "onItemClick",
    "onItemLongClick",
    "onViewAttachedToWindow",
    "onViewDetachedFromWindow",
    "remove",
    "removeAt",
    "removeAtRange",
    "range",
    "Lkotlin/ranges/IntRange;",
    "removeOnItemChildClickListener",
    "removeOnItemChildLongClickListener",
    "removeOnViewAttachStateChangeListener",
    "runAnimator",
    "set",
    "setEmptyViewLayout",
    "layoutResId",
    "animationType",
    "Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;",
    "setOnItemClickListener",
    "setOnItemLongClickListener",
    "setStateViewLayout",
    "startItemAnimator",
    "anim",
    "Landroid/animation/Animator;",
    "submitList",
    "swap",
    "AnimationType",
    "Companion",
    "OnItemChildClickListener",
    "OnItemChildLongClickListener",
    "OnItemClickListener",
    "OnItemLongClickListener",
    "OnViewAttachStateChangeListener",
    "com.github.CymChad.brvah"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field public final static Companion:Lcom/chad/library/adapter4/BaseQuickAdapter$Companion;

.field public final static EMPTY_PAYLOAD:I

.field private final static EMPTY_VIEW:I

.field private _recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private animationEnable:Z

.field private isAnimationFirstOnly:Z

.field private isStateViewEnable:Z

.field private itemAnimation:Lcom/chad/library/adapter4/animation/ItemAnimator;

.field private items:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "+TT;>;"
    }
  .end annotation
.end field

.field private mLastPosition:I

.field private mOnItemChildClickArray:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener<",
      "TT;>;>;"
    }
  .end annotation
.end field

.field private mOnItemChildLongClickArray:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildLongClickListener<",
      "TT;>;>;"
    }
  .end annotation
.end field

.field private mOnItemClickListener:Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener<",
      "TT;>;"
    }
  .end annotation
.end field

.field private mOnItemLongClickListener:Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemLongClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemLongClickListener<",
      "TT;>;"
    }
  .end annotation
.end field

.field private mOnViewAttachStateChangeListeners:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/chad/library/adapter4/BaseQuickAdapter$OnViewAttachStateChangeListener;",
      ">;"
    }
  .end annotation
.end field

.field private stateView:Landroid/view/View;

.method public static synthetic $r8$lambda$C4impI8gbtlDSCucfPBt5VzFX0w(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->bindViewClickListener$lambda$5$lambda$4(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$E_05PZiLpzayOuhinuBJxAu2Wmw(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;)Z
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->bindViewClickListener$lambda$7$lambda$6(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;)Z
    move-result p0
    return p0
.end method

.method public static synthetic $r8$lambda$R8jlG3N6MkbbvNR83aHTj4ddOMc(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;)Z
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->bindViewClickListener$lambda$13$lambda$12$lambda$11(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;)Z
    move-result p0
    return p0
.end method

.method public static synthetic $r8$lambda$b4vdHo\u002dXBxFvy8FcJkETsV8Qtjc(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->bindViewClickListener$lambda$10$lambda$9$lambda$8(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;)V
    return-void
.end method

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/chad/library/adapter4/BaseQuickAdapter$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/chad/library/adapter4/BaseQuickAdapter$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/chad/library/adapter4/BaseQuickAdapter;->Companion:Lcom/chad/library/adapter4/BaseQuickAdapter$Companion;
  .line 826
    sget v0, Lcom/chad/library/adapter4/R$id;->BaseQuickAdapter_empty_view:I
    sput v0, Lcom/chad/library/adapter4/BaseQuickAdapter;->EMPTY_VIEW:I
    return-void
.end method

.method public constructor <init>()V
  .registers 3
    const/4 v0, 0
    const/4 v1, 1
    invoke-direct { p0, v0, v1, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "+TT;>;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "items"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 33
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V
  .line 32
    iput-object p1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->items:Ljava/util/List;
    const/4 p1, -1
  .line 37
    iput p1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mLastPosition:I
    const/4 p1, 1
  .line 148
    iput-boolean p1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->isAnimationFirstOnly:Z
    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 4
    and-int/lit8 p2, p2, 1
    if-eqz p2, :L0
  .line 32
    invoke-static { }, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;
    move-result-object p1
  :L0
  .line 31
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method public final static synthetic access$getEMPTY_VIEW$cp()I
  .registers 1
  .line 31
    sget v0, Lcom/chad/library/adapter4/BaseQuickAdapter;->EMPTY_VIEW:I
    return v0
.end method

.method private final static bindViewClickListener$lambda$10$lambda$9$lambda$8(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;)V
  .registers 4
    const-string v0, "$viewHolder"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo v0, "this$0"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 343
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I
    move-result p0
    const/4 v0, -1
    if-ne p0, v0, :L0
    return-void
  :L0
  .line 347
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1, p2, p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->onItemChildClick(Landroid/view/View;I)V
    return-void
.end method

.method private final static bindViewClickListener$lambda$13$lambda$12$lambda$11(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;)Z
  .registers 4
    const-string v0, "$viewHolder"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo v0, "this$0"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 359
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I
    move-result p0
    const/4 v0, -1
    if-ne p0, v0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 363
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1, p2, p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->onItemChildLongClick(Landroid/view/View;I)Z
    move-result p0
    return p0
.end method

.method private final static bindViewClickListener$lambda$5$lambda$4(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;)V
  .registers 4
    const-string v0, "$viewHolder"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo v0, "this$0"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 320
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I
    move-result p0
    const/4 v0, -1
    if-ne p0, v0, :L0
    return-void
  :L0
  .line 324
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1, p2, p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->onItemClick(Landroid/view/View;I)V
    return-void
.end method

.method private final static bindViewClickListener$lambda$7$lambda$6(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;)Z
  .registers 4
    const-string v0, "$viewHolder"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo v0, "this$0"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 329
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I
    move-result p0
    const/4 v0, -1
    if-ne p0, v0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 333
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1, p2, p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->onItemLongClick(Landroid/view/View;I)Z
    move-result p0
    return p0
.end method

.method public static synthetic displayEmptyView$default(Lcom/chad/library/adapter4/BaseQuickAdapter;Ljava/util/List;ILjava/lang/Object;)Z
  .registers 4
    if-nez p3, :L1
    and-int/lit8 p2, p2, 1
    if-eqz p2, :L0
  .line 458
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object p1
  :L0
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->displayEmptyView(Ljava/util/List;)Z
    move-result p0
    return p0
  :L1
    new-instance p0, Ljava/lang/UnsupportedOperationException;
    const-string p1, "Super calls with default arguments not supported in this target, function: displayEmptyView"
    invoke-direct { p0, p1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static synthetic getEmptyView$annotations()V
  .annotation runtime Lkotlin/Deprecated;
    message = "\u4f7f\u7528 stateView"
    replaceWith = .subannotation Lkotlin/ReplaceWith;
      expression = "stateView"
      imports = {
      }
    .end subannotation
  .end annotation
  .registers 0
    return-void
.end method

.method private final getMutableItems()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 721
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
  .line 722
    instance-of v1, v0, Ljava/util/ArrayList;
    if-eqz v1, :L0
  .line 723
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    const-string v1, "null cannot be cast to non-null type java.util.ArrayList<T of com.chad.library.adapter4.BaseQuickAdapter>"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Ljava/util/ArrayList;
    check-cast v0, Ljava/util/List;
    return-object v0
  :L0
  .line 725
    invoke-static { v0 }, Lkotlin/jvm/internal/TypeIntrinsics;->isMutableList(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 726
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    const-string v1, "null cannot be cast to non-null type kotlin.collections.MutableList<T of com.chad.library.adapter4.BaseQuickAdapter>"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0 }, Lkotlin/jvm/internal/TypeIntrinsics;->asMutableList(Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    return-object v0
  :L1
  .line 729
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    check-cast v0, Ljava/util/Collection;
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->setItems(Ljava/util/List;)V
    return-object v0
.end method

.method public static synthetic isEmptyViewEnable$annotations()V
  .annotation runtime Lkotlin/Deprecated;
    message = "\u4f7f\u7528 isStateViewEnable"
    replaceWith = .subannotation Lkotlin/ReplaceWith;
      expression = "isStateViewEnable"
      imports = {
      }
    .end subannotation
  .end annotation
  .registers 0
    return-void
.end method

.method private final runAnimator(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 9
  .line 469
    iget-boolean v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->animationEnable:Z
    if-eqz v0, :L2
  .line 470
    iget-boolean v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->isAnimationFirstOnly:Z
    if-eqz v0, :L0
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getLayoutPosition()I
    move-result v0
    iget v1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mLastPosition:I
    if-le v0, v1, :L2
  :L0
  .line 471
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->itemAnimation:Lcom/chad/library/adapter4/animation/ItemAnimator;
    if-nez v0, :L1
    new-instance v1, Lcom/chad/library/adapter4/animation/AlphaInAnimation;
    const/4 v5, 3
    const/4 v6, 0
    const-wide/16 v2, 0
    const/4 v4, 0
    invoke-direct/range { v1 .. v6 }, Lcom/chad/library/adapter4/animation/AlphaInAnimation;-><init>(JFILkotlin/jvm/internal/DefaultConstructorMarker;)V
    move-object v0, v1
    check-cast v0, Lcom/chad/library/adapter4/animation/ItemAnimator;
  :L1
  .line 472
    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    const-string v2, "itemView"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-interface { v0, v1 }, Lcom/chad/library/adapter4/animation/ItemAnimator;->animator(Landroid/view/View;)Landroid/animation/Animator;
    move-result-object v0
  .line 473
    invoke-virtual { p0, v0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->startItemAnimator(Landroid/animation/Animator;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 475
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getLayoutPosition()I
    move-result p1
    iput p1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mLastPosition:I
  :L2
    return-void
.end method

.method public add(ILjava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(ITT;)V"
    }
  .end annotation
  .registers 5
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 559
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-gt p1, v0, :L1
    if-ltz p1, :L1
    const/4 v0, 1
    const/4 v1, 0
  .line 563
    invoke-static { p0, v1, v0, v1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->displayEmptyView$default(Lcom/chad/library/adapter4/BaseQuickAdapter;Ljava/util/List;ILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 0
  .line 565
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemRemoved(I)V
  :L0
  .line 567
    invoke-direct { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getMutableItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0, p1, p2 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  .line 568
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemInserted(I)V
    return-void
  :L1
  .line 560
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "position: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, ". size:"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method public add(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
    const/4 v1, 1
  .line 576
    invoke-static { p0, v0, v1, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->displayEmptyView$default(Lcom/chad/library/adapter4/BaseQuickAdapter;Ljava/util/List;ILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 0
  .line 578
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemRemoved(I)V
  :L0
  .line 580
    invoke-direct { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getMutableItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L1
  .line 581
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p1
    sub-int/2addr p1, v1
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemInserted(I)V
  :L1
    return-void
.end method

.method public addAll(ILjava/util/Collection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/Collection<",
      "+TT;>;)V"
    }
  .end annotation
  .registers 5
    const-string v0, "collection"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 593
    invoke-interface { p2 }, Ljava/util/Collection;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    goto :L2
  :L0
  .line 595
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-gt p1, v0, :L3
    if-ltz p1, :L3
    const/4 v0, 1
    const/4 v1, 0
  .line 599
    invoke-static { p0, v1, v0, v1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->displayEmptyView$default(Lcom/chad/library/adapter4/BaseQuickAdapter;Ljava/util/List;ILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 0
  .line 601
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemRemoved(I)V
  :L1
  .line 603
    invoke-direct { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getMutableItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0, p1, p2 }, Ljava/util/List;->addAll(ILjava/util/Collection;)Z
    move-result v0
    if-eqz v0, :L2
  .line 604
    invoke-interface { p2 }, Ljava/util/Collection;->size()I
    move-result p2
    invoke-virtual { p0, p1, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemRangeInserted(II)V
  :L2
    return-void
  :L3
  .line 596
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "position: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, ". size:"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method public addAll(Ljava/util/Collection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "+TT;>;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "collection"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 612
    invoke-interface { p1 }, Ljava/util/Collection;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    goto :L2
  :L0
    const/4 v0, 1
    const/4 v1, 0
  .line 614
    invoke-static { p0, v1, v0, v1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->displayEmptyView$default(Lcom/chad/library/adapter4/BaseQuickAdapter;Ljava/util/List;ILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 0
  .line 616
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemRemoved(I)V
  :L1
  .line 619
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
  .line 620
    invoke-direct { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getMutableItems()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1, p1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    move-result v1
    if-eqz v1, :L2
  .line 621
    invoke-interface { p1 }, Ljava/util/Collection;->size()I
    move-result p1
    invoke-virtual { p0, v0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemRangeInserted(II)V
  :L2
    return-void
.end method

.method public final addOnItemChildClickListener(ILcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;)Lcom/chad/library/adapter4/BaseQuickAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener<",
      "TT;>;)",
      "Lcom/chad/library/adapter4/BaseQuickAdapter<",
      "TT;TVH;>;"
    }
  .end annotation
  .registers 5
    const-string v0, "listener"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 748
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/BaseQuickAdapter;
  .line 750
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemChildClickArray:Landroid/util/SparseArray;
    if-nez v0, :L0
    new-instance v0, Landroid/util/SparseArray;
    const/4 v1, 2
    invoke-direct { v0, v1 }, Landroid/util/SparseArray;-><init>(I)V
  :L0
  .line 751
    invoke-virtual { v0, p1, p2 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
  .line 749
    iput-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemChildClickArray:Landroid/util/SparseArray;
    return-object p0
.end method

.method public final addOnItemChildLongClickListener(ILcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildLongClickListener;)Lcom/chad/library/adapter4/BaseQuickAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildLongClickListener<",
      "TT;>;)",
      "Lcom/chad/library/adapter4/BaseQuickAdapter<",
      "TT;TVH;>;"
    }
  .end annotation
  .registers 5
    const-string v0, "listener"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 760
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/BaseQuickAdapter;
  .line 761
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemChildLongClickArray:Landroid/util/SparseArray;
    if-nez v0, :L0
    new-instance v0, Landroid/util/SparseArray;
    const/4 v1, 2
    invoke-direct { v0, v1 }, Landroid/util/SparseArray;-><init>(I)V
  :L0
  .line 762
    invoke-virtual { v0, p1, p2 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
  .line 761
    iput-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemChildLongClickArray:Landroid/util/SparseArray;
    return-object p0
.end method

.method public final addOnViewAttachStateChangeListener(Lcom/chad/library/adapter4/BaseQuickAdapter$OnViewAttachStateChangeListener;)Lcom/chad/library/adapter4/BaseQuickAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/chad/library/adapter4/BaseQuickAdapter$OnViewAttachStateChangeListener;",
      ")",
      "Lcom/chad/library/adapter4/BaseQuickAdapter<",
      "TT;TVH;>;"
    }
  .end annotation
  .registers 4
    const-string v0, "listener"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 770
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/BaseQuickAdapter;
  .line 772
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnViewAttachStateChangeListeners:Ljava/util/List;
    if-nez v0, :L0
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    check-cast v0, Ljava/util/List;
  :L0
  .line 773
    invoke-interface { v0, p1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
  .line 774
    move-object v1, v0
    check-cast v1, Ljava/util/Collection;
    invoke-interface { v1, p1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L1
  .line 771
    iput-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnViewAttachStateChangeListeners:Ljava/util/List;
    return-object p0
.end method

.method protected bindViewClickListener(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TVH;I)V"
    }
  .end annotation
  .registers 8
    const-string/jumbo p2, "viewHolder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 318
    iget-object p2, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemClickListener:Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener;
    if-eqz p2, :L0
  .line 319
    iget-object p2, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    new-instance v0, Lcom/chad/library/adapter4/BaseQuickAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v0, p1, p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter$$ExternalSyntheticLambda0;-><init>(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;)V
    invoke-virtual { p2, v0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L0
  .line 327
    iget-object p2, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemLongClickListener:Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemLongClickListener;
    if-eqz p2, :L1
  .line 328
    iget-object p2, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    new-instance v0, Lcom/chad/library/adapter4/BaseQuickAdapter$$ExternalSyntheticLambda1;
    invoke-direct { v0, p1, p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter$$ExternalSyntheticLambda1;-><init>(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;)V
    invoke-virtual { p2, v0 }, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  :L1
  .line 337
    iget-object p2, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemChildClickArray:Landroid/util/SparseArray;
    const/4 v0, 0
    if-eqz p2, :L4
  .line 338
    invoke-virtual { p2 }, Landroid/util/SparseArray;->size()I
    move-result v1
    move v2, v0
  :L2
    if-ge v2, v1, :L4
  .line 339
    invoke-virtual { p2, v2 }, Landroid/util/SparseArray;->keyAt(I)I
    move-result v3
  .line 341
    iget-object v4, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v4, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :L3
    invoke-static { v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  .line 342
    new-instance v4, Lcom/chad/library/adapter4/BaseQuickAdapter$$ExternalSyntheticLambda2;
    invoke-direct { v4, p1, p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter$$ExternalSyntheticLambda2;-><init>(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;)V
    invoke-virtual { v3, v4 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L3
    add-int/lit8 v2, v2, 1
    goto :L2
  :L4
  .line 353
    iget-object p2, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemChildLongClickArray:Landroid/util/SparseArray;
    if-eqz p2, :L7
  .line 354
    invoke-virtual { p2 }, Landroid/util/SparseArray;->size()I
    move-result v1
  :L5
    if-ge v0, v1, :L7
  .line 355
    invoke-virtual { p2, v0 }, Landroid/util/SparseArray;->keyAt(I)I
    move-result v2
  .line 357
    iget-object v3, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v3, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :L6
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  .line 358
    new-instance v3, Lcom/chad/library/adapter4/BaseQuickAdapter$$ExternalSyntheticLambda3;
    invoke-direct { v3, p1, p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter$$ExternalSyntheticLambda3;-><init>(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/BaseQuickAdapter;)V
    invoke-virtual { v2, v3 }, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  :L6
    add-int/lit8 v0, v0, 1
    goto :L5
  :L7
    return-void
.end method

.method public final clearOnViewAttachStateChangeListener()V
  .registers 2
  .line 784
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnViewAttachStateChangeListeners:Ljava/util/List;
    if-eqz v0, :L0
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  :L0
    return-void
.end method

.method public final displayEmptyView(Ljava/util/List;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "+TT;>;)Z"
    }
  .end annotation
  .registers 3
    const-string v0, "list"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 459
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->stateView:Landroid/view/View;
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->isStateViewEnable:Z
    if-nez v0, :L0
    goto :L1
  :L0
  .line 460
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    return p1
  :L1
    const/4 p1, 0
    return p1
.end method

.method public final getAnimationEnable()Z
  .registers 2
  .line 142
    iget-boolean v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->animationEnable:Z
    return v0
.end method

.method public final getContext()Landroid/content/Context;
  .registers 3
  .line 60
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getRecyclerView()Landroidx/recyclerview/widget/RecyclerView;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "getContext(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object v0
.end method

.method public final getEmptyView()Landroid/view/View;
  .registers 2
  .line 136
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->stateView:Landroid/view/View;
    return-object v0
.end method

.method public final getItem(I)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TT;"
    }
  .end annotation
  .registers 3
  .line 423
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-static { v0, p1 }, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final getItemAnimation()Lcom/chad/library/adapter4/animation/ItemAnimator;
  .registers 2
  .line 154
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->itemAnimation:Lcom/chad/library/adapter4/animation/ItemAnimator;
    return-object v0
.end method

.method public final getItemCount()I
  .registers 3
    const/4 v0, 0
    const/4 v1, 1
  .line 212
    invoke-static { p0, v0, v1, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->displayEmptyView$default(Lcom/chad/library/adapter4/BaseQuickAdapter;Ljava/util/List;ILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return v1
  :L0
  .line 215
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItemCount(Ljava/util/List;)I
    move-result v0
    return v0
.end method

.method protected getItemCount(Ljava/util/List;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "+TT;>;)I"
    }
  .end annotation
  .registers 3
    const-string v0, "items"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 196
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p1
    return p1
.end method

.method public getItemId(I)J
  .registers 4
    int-to-long v0, p1
    return-wide v0
.end method

.method public final getItemViewType(I)I
  .registers 4
    const/4 v0, 0
    const/4 v1, 1
  .line 227
    invoke-static { p0, v0, v1, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->displayEmptyView$default(Lcom/chad/library/adapter4/BaseQuickAdapter;Ljava/util/List;ILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    sget p1, Lcom/chad/library/adapter4/BaseQuickAdapter;->EMPTY_VIEW:I
    return p1
  :L0
  .line 228
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItemViewType(ILjava/util/List;)I
    move-result p1
    return p1
.end method

.method protected getItemViewType(ILjava/util/List;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/List<",
      "+TT;>;)I"
    }
  .end annotation
  .registers 3
    const-string p1, "list"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 p1, 0
    return p1
.end method

.method public getItems()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 32
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->items:Ljava/util/List;
    return-object v0
.end method

.method public final getOnItemClickListener()Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 740
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemClickListener:Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener;
    return-object v0
.end method

.method public final getOnItemLongClickListener()Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemLongClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemLongClickListener<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 746
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemLongClickListener:Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemLongClickListener;
    return-object v0
.end method

.method public final getRecyclerView()Landroidx/recyclerview/widget/RecyclerView;
  .registers 3
  .line 52
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->_recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v0, :L0
  .line 55
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    return-object v0
  :L0
  .line 52
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Please get it after onAttachedToRecyclerView()"
    invoke-virtual { v1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public final getStateView()Landroid/view/View;
  .registers 2
  .line 110
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->stateView:Landroid/view/View;
    return-object v0
.end method

.method public final isAnimationFirstOnly()Z
  .registers 2
  .line 148
    iget-boolean v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->isAnimationFirstOnly:Z
    return v0
.end method

.method public final isEmptyViewEnable()Z
  .registers 2
  .line 83
    iget-boolean v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->isStateViewEnable:Z
    return v0
.end method

.method public final isEmptyViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
  .registers 3
    const-string v0, "<this>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 72
    instance-of p1, p1, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;
    return p1
.end method

.method public isFullSpanItem(I)Z
  .registers 3
  .line 412
    sget v0, Lcom/chad/library/adapter4/BaseQuickAdapter;->EMPTY_VIEW:I
    if-ne p1, v0, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public final isStateViewEnable()Z
  .registers 2
  .line 89
    iget-boolean v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->isStateViewEnable:Z
    return v0
.end method

.method public final itemIndexOfFirst(Ljava/lang/Object;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)I"
    }
  .end annotation
  .registers 5
    const-string v0, "item"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 431
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
  .line 837
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
    const/4 v1, 0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
  .line 431
    invoke-static { p1, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
    return v1
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    const/4 p1, -1
    return p1
.end method

.method public move(II)V
  .registers 5
    if-ltz p1, :L0
  .line 709
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p1, v0, :L0
    if-ltz p2, :L0
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p2, v0, :L0
  .line 710
    invoke-direct { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getMutableItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
    move-result-object v0
  .line 711
    invoke-direct { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getMutableItems()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1, p2, v0 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  .line 712
    invoke-virtual { p0, p1, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemMoved(II)V
  :L0
    return-void
.end method

.method public onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 3
    const-string v0, "recyclerView"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 304
    iput-object p1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->_recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    return-void
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .registers 4
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 244
    instance-of v0, p1, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;
    if-eqz v0, :L0
  .line 245
    check-cast p1, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;
    iget-object p2, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->stateView:Landroid/view/View;
    invoke-virtual { p1, p2 }, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;->changeStateView(Landroid/view/View;)V
    return-void
  :L0
  .line 249
    invoke-virtual { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItem(I)Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { p0, p1, p2, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
    return-void
.end method

.method protected abstract onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TVH;ITT;)V"
    }
  .end annotation
.end method

.method protected onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TVH;ITT;",
      "Ljava/util/List<",
      "+",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
  .registers 6
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "payloads"
    invoke-static { p4, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 188
    invoke-virtual { p0, p1, p2, p3 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
    return-void
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "I",
      "Ljava/util/List<",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
  .registers 5
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "payloads"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 255
    invoke-interface { p3 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
  .line 256
    invoke-virtual { p0, p1, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    return-void
  :L0
  .line 260
    instance-of v0, p1, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;
    if-eqz v0, :L1
  .line 261
    check-cast p1, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;
    iget-object p2, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->stateView:Landroid/view/View;
    invoke-virtual { p1, p2 }, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;->changeStateView(Landroid/view/View;)V
    return-void
  :L1
  .line 265
    invoke-virtual { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItem(I)Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { p0, p1, p2, v0, p3 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;Ljava/util/List;)V
    return-void
.end method

.method protected abstract onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Landroid/view/ViewGroup;",
      "I)TVH;"
    }
  .end annotation
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 10
    const-string v0, "parent"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 234
    sget v0, Lcom/chad/library/adapter4/BaseQuickAdapter;->EMPTY_VIEW:I
    if-ne p2, v0, :L0
  .line 235
    new-instance v1, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;
    iget-object v3, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->stateView:Landroid/view/View;
    const/4 v5, 4
    const/4 v6, 0
    const/4 v4, 0
    move-object v2, p1
    invoke-direct/range { v1 .. v6 }, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;-><init>(Landroid/view/ViewGroup;Landroid/view/View;Landroid/widget/FrameLayout;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object v1
  :L0
    move-object v2, p1
  .line 238
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object p1
    const-string v0, "getContext(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p0, p1, v2, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
  .line 239
    invoke-virtual { p0, p1, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->bindViewClickListener(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    return-object p1
.end method

.method public onDetachedFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 3
    const-string v0, "recyclerView"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 p1, 0
  .line 309
    iput-object p1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->_recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    return-void
.end method

.method protected onItemChildClick(Landroid/view/View;I)V
  .registers 5
    const-string/jumbo v0, "v"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 395
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemChildClickArray:Landroid/util/SparseArray;
    if-eqz v0, :L0
    invoke-virtual { p1 }, Landroid/view/View;->getId()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;
    if-eqz v0, :L0
    invoke-interface { v0, p0, p1, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildClickListener;->onItemClick(Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;I)V
  :L0
    return-void
.end method

.method protected onItemChildLongClick(Landroid/view/View;I)Z
  .registers 5
    const-string/jumbo v0, "v"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 399
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemChildLongClickArray:Landroid/util/SparseArray;
    if-eqz v0, :L0
    invoke-virtual { p1 }, Landroid/view/View;->getId()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildLongClickListener;
    if-eqz v0, :L0
    invoke-interface { v0, p0, p1, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemChildLongClickListener;->onItemLongClick(Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;I)Z
    move-result p1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method protected onItemClick(Landroid/view/View;I)V
  .registers 4
    const-string/jumbo v0, "v"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 379
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemClickListener:Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener;
    if-eqz v0, :L0
    invoke-interface { v0, p0, p1, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener;->onClick(Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;I)V
  :L0
    return-void
.end method

.method protected onItemLongClick(Landroid/view/View;I)Z
  .registers 4
    const-string/jumbo v0, "v"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 391
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemLongClickListener:Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemLongClickListener;
    if-eqz v0, :L0
    invoke-interface { v0, p0, p1, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemLongClickListener;->onLongClick(Lcom/chad/library/adapter4/BaseQuickAdapter;Landroid/view/View;I)Z
    move-result p1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 4
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 282
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 284
    instance-of v0, p1, Lcom/chad/library/adapter4/viewholder/StateLayoutVH;
    if-nez v0, :L1
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItemViewType(I)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->isFullSpanItem(I)Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 287
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->runAnimator(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    goto :L2
  :L1
  .line 285
    invoke-static { p1 }, Lcom/chad/library/adapter4/util/AdapterUtilsKt;->asStaggeredGridFullSpan(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L2
  .line 290
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnViewAttachStateChangeListeners:Ljava/util/List;
    if-eqz v0, :L4
    check-cast v0, Ljava/lang/Iterable;
  .line 832
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/chad/library/adapter4/BaseQuickAdapter$OnViewAttachStateChangeListener;
  .line 291
    invoke-interface { v1, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter$OnViewAttachStateChangeListener;->onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    goto :L3
  :L4
    return-void
.end method

.method public onViewDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 4
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 297
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnViewAttachStateChangeListeners:Ljava/util/List;
    if-eqz v0, :L1
    check-cast v0, Ljava/lang/Iterable;
  .line 834
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/chad/library/adapter4/BaseQuickAdapter$OnViewAttachStateChangeListener;
  .line 298
    invoke-interface { v1, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter$OnViewAttachStateChangeListener;->onViewDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    goto :L0
  :L1
    return-void
.end method

.method public remove(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 650
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0, p1 }, Ljava/util/List;->indexOf(Ljava/lang/Object;)I
    move-result p1
    const/4 v0, -1
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 652
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->removeAt(I)V
    return-void
.end method

.method public removeAt(I)V
  .registers 5
  .line 632
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p1, v0, :L1
  .line 635
    invoke-direct { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getMutableItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
  .line 636
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemRemoved(I)V
    const/4 p1, 1
    const/4 v0, 0
  .line 639
    invoke-static { p0, v0, p1, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->displayEmptyView$default(Lcom/chad/library/adapter4/BaseQuickAdapter;Ljava/util/List;ILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 0
  .line 640
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemInserted(I)V
  :L0
    return-void
  :L1
  .line 633
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "position: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ". size:"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public removeAtRange(Lkotlin/ranges/IntRange;)V
  .registers 7
    const-string v0, "range"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 661
    invoke-virtual { p1 }, Lkotlin/ranges/IntRange;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    goto :L5
  :L0
  .line 664
    invoke-virtual { p1 }, Lkotlin/ranges/IntRange;->getFirst()I
    move-result v0
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    if-ge v0, v1, :L6
  .line 668
    invoke-virtual { p1 }, Lkotlin/ranges/IntRange;->getLast()I
    move-result v0
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    const/4 v2, 1
    if-lt v0, v1, :L1
  .line 669
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    sub-int/2addr v0, v2
    goto :L2
  :L1
  .line 671
    invoke-virtual { p1 }, Lkotlin/ranges/IntRange;->getLast()I
    move-result v0
  :L2
  .line 674
    invoke-virtual { p1 }, Lkotlin/ranges/IntRange;->getFirst()I
    move-result v1
    if-gt v1, v0, :L4
    move v3, v0
  :L3
  .line 675
    invoke-direct { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getMutableItems()Ljava/util/List;
    move-result-object v4
    invoke-interface { v4, v3 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
    if-eq v3, v1, :L4
    add-int/lit8 v3, v3, -1
    goto :L3
  :L4
  .line 678
    invoke-virtual { p1 }, Lkotlin/ranges/IntRange;->getFirst()I
    move-result v1
    invoke-virtual { p1 }, Lkotlin/ranges/IntRange;->getFirst()I
    move-result p1
    sub-int/2addr v0, p1
    add-int/2addr v0, v2
    invoke-virtual { p0, v1, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemRangeRemoved(II)V
    const/4 p1, 0
  .line 681
    invoke-static { p0, p1, v2, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->displayEmptyView$default(Lcom/chad/library/adapter4/BaseQuickAdapter;Ljava/util/List;ILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L5
    const/4 p1, 0
  .line 682
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemInserted(I)V
  :L5
    return-void
  :L6
  .line 665
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Range first position: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Lkotlin/ranges/IntRange;->getFirst()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " - last position: "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p1 }, Lkotlin/ranges/IntRange;->getLast()I
    move-result p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ". size:"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public final removeOnItemChildClickListener(I)Lcom/chad/library/adapter4/BaseQuickAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Lcom/chad/library/adapter4/BaseQuickAdapter<",
      "TT;TVH;>;"
    }
  .end annotation
  .registers 3
  .line 755
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/BaseQuickAdapter;
  .line 756
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemChildClickArray:Landroid/util/SparseArray;
    if-eqz v0, :L0
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->remove(I)V
  :L0
    return-object p0
.end method

.method public final removeOnItemChildLongClickListener(I)Lcom/chad/library/adapter4/BaseQuickAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Lcom/chad/library/adapter4/BaseQuickAdapter<",
      "TT;TVH;>;"
    }
  .end annotation
  .registers 3
  .line 766
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/BaseQuickAdapter;
  .line 767
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemChildLongClickArray:Landroid/util/SparseArray;
    if-eqz v0, :L0
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->remove(I)V
  :L0
    return-object p0
.end method

.method public final removeOnViewAttachStateChangeListener(Lcom/chad/library/adapter4/BaseQuickAdapter$OnViewAttachStateChangeListener;)V
  .registers 3
    const-string v0, "listener"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 780
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnViewAttachStateChangeListeners:Ljava/util/List;
    if-eqz v0, :L0
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L0
    return-void
.end method

.method public set(ILjava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(ITT;)V"
    }
  .end annotation
  .registers 5
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 545
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p1, v0, :L0
  .line 548
    invoke-direct { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getMutableItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0, p1, p2 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
  .line 549
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemChanged(I)V
    return-void
  :L0
  .line 546
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "position: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, ". size:"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method public final setAnimationEnable(Z)V
  .registers 2
  .line 142
    iput-boolean p1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->animationEnable:Z
    return-void
.end method

.method public final setAnimationFirstOnly(Z)V
  .registers 2
  .line 148
    iput-boolean p1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->isAnimationFirstOnly:Z
    return-void
.end method

.method public final setEmptyView(Landroid/view/View;)V
  .registers 2
  .line 134
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->setStateView(Landroid/view/View;)V
    return-void
.end method

.method public final setEmptyViewEnable(Z)V
  .registers 2
  .line 81
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->setStateViewEnable(Z)V
    return-void
.end method

.method public final setEmptyViewLayout(Landroid/content/Context;I)V
  .annotation runtime Lkotlin/Deprecated;
    message = "\u4f7f\u7528 setStateViewLayout()"
    replaceWith = .subannotation Lkotlin/ReplaceWith;
      expression = "setStateViewLayout(context, layoutResId)"
      imports = {
      }
    .end subannotation
  .end annotation
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 452
    invoke-virtual { p0, p1, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->setStateViewLayout(Landroid/content/Context;I)V
    return-void
.end method

.method public final setItemAnimation(Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;)V
  .registers 8
    const-string v0, "animationType"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 499
    sget-object v0, Lcom/chad/library/adapter4/BaseQuickAdapter$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->ordinal()I
    move-result p1
    aget p1, v0, p1
    const/4 v0, 1
    if-eq p1, v0, :L4
    const/4 v1, 2
    if-eq p1, v1, :L3
    const/4 v1, 3
    const/4 v2, 0
    const-wide/16 v3, 0
    if-eq p1, v1, :L2
    const/4 v1, 4
    if-eq p1, v1, :L1
    const/4 v1, 5
    if-ne p1, v1, :L0
  .line 504
    new-instance p1, Lcom/chad/library/adapter4/animation/SlideInRightAnimation;
    invoke-direct { p1, v3, v4, v0, v2 }, Lcom/chad/library/adapter4/animation/SlideInRightAnimation;-><init>(JILkotlin/jvm/internal/DefaultConstructorMarker;)V
    check-cast p1, Lcom/chad/library/adapter4/animation/ItemAnimator;
    goto :L5
  :L0
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;
    invoke-direct { p1 }, Lkotlin/NoWhenBranchMatchedException;-><init>()V
    throw p1
  :L1
  .line 503
    new-instance p1, Lcom/chad/library/adapter4/animation/SlideInLeftAnimation;
    invoke-direct { p1, v3, v4, v0, v2 }, Lcom/chad/library/adapter4/animation/SlideInLeftAnimation;-><init>(JILkotlin/jvm/internal/DefaultConstructorMarker;)V
    check-cast p1, Lcom/chad/library/adapter4/animation/ItemAnimator;
    goto :L5
  :L2
  .line 502
    new-instance p1, Lcom/chad/library/adapter4/animation/SlideInBottomAnimation;
    invoke-direct { p1, v3, v4, v0, v2 }, Lcom/chad/library/adapter4/animation/SlideInBottomAnimation;-><init>(JILkotlin/jvm/internal/DefaultConstructorMarker;)V
    check-cast p1, Lcom/chad/library/adapter4/animation/ItemAnimator;
    goto :L5
  :L3
  .line 501
    new-instance v0, Lcom/chad/library/adapter4/animation/ScaleInAnimation;
    const/4 v4, 3
    const/4 v5, 0
    const-wide/16 v1, 0
    const/4 v3, 0
    invoke-direct/range { v0 .. v5 }, Lcom/chad/library/adapter4/animation/ScaleInAnimation;-><init>(JFILkotlin/jvm/internal/DefaultConstructorMarker;)V
    move-object p1, v0
    check-cast p1, Lcom/chad/library/adapter4/animation/ItemAnimator;
    goto :L5
  :L4
  .line 500
    new-instance v0, Lcom/chad/library/adapter4/animation/AlphaInAnimation;
    const/4 v4, 3
    const/4 v5, 0
    const-wide/16 v1, 0
    const/4 v3, 0
    invoke-direct/range { v0 .. v5 }, Lcom/chad/library/adapter4/animation/AlphaInAnimation;-><init>(JFILkotlin/jvm/internal/DefaultConstructorMarker;)V
    move-object p1, v0
    check-cast p1, Lcom/chad/library/adapter4/animation/ItemAnimator;
  :L5
  .line 499
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->setItemAnimation(Lcom/chad/library/adapter4/animation/ItemAnimator;)V
    return-void
.end method

.method public final setItemAnimation(Lcom/chad/library/adapter4/animation/ItemAnimator;)V
  .registers 3
    const/4 v0, 1
  .line 156
    iput-boolean v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->animationEnable:Z
  .line 157
    iput-object p1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->itemAnimation:Lcom/chad/library/adapter4/animation/ItemAnimator;
    return-void
.end method

.method public setItems(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "+TT;>;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 32
    iput-object p1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->items:Ljava/util/List;
    return-void
.end method

.method public final setOnItemClickListener(Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener;)Lcom/chad/library/adapter4/BaseQuickAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener<",
      "TT;>;)",
      "Lcom/chad/library/adapter4/BaseQuickAdapter<",
      "TT;TVH;>;"
    }
  .end annotation
  .registers 3
  .line 736
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/BaseQuickAdapter;
  .line 737
    iput-object p1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemClickListener:Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemClickListener;
    return-object p0
.end method

.method public final setOnItemLongClickListener(Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemLongClickListener;)Lcom/chad/library/adapter4/BaseQuickAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemLongClickListener<",
      "TT;>;)",
      "Lcom/chad/library/adapter4/BaseQuickAdapter<",
      "TT;TVH;>;"
    }
  .end annotation
  .registers 3
  .line 742
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/BaseQuickAdapter;
  .line 743
    iput-object p1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mOnItemLongClickListener:Lcom/chad/library/adapter4/BaseQuickAdapter$OnItemLongClickListener;
    return-object p0
.end method

.method public final setStateView(Landroid/view/View;)V
  .registers 5
    const/4 v0, 0
    const/4 v1, 1
  .line 112
    invoke-static { p0, v0, v1, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->displayEmptyView$default(Lcom/chad/library/adapter4/BaseQuickAdapter;Ljava/util/List;ILjava/lang/Object;)Z
    move-result v2
  .line 114
    iput-object p1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->stateView:Landroid/view/View;
  .line 116
    invoke-static { p0, v0, v1, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->displayEmptyView$default(Lcom/chad/library/adapter4/BaseQuickAdapter;Ljava/util/List;ILjava/lang/Object;)Z
    move-result p1
    const/4 v0, 0
    if-eqz v2, :L0
    if-nez p1, :L0
  .line 119
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemRemoved(I)V
    return-void
  :L0
    if-eqz p1, :L1
    if-nez v2, :L1
  .line 121
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemInserted(I)V
    return-void
  :L1
    if-eqz v2, :L2
    if-eqz p1, :L2
  .line 123
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemChanged(ILjava/lang/Object;)V
  :L2
    return-void
.end method

.method public final setStateViewEnable(Z)V
  .registers 5
    const/4 v0, 0
    const/4 v1, 1
  .line 91
    invoke-static { p0, v0, v1, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->displayEmptyView$default(Lcom/chad/library/adapter4/BaseQuickAdapter;Ljava/util/List;ILjava/lang/Object;)Z
    move-result v2
  .line 93
    iput-boolean p1, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->isStateViewEnable:Z
  .line 95
    invoke-static { p0, v0, v1, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->displayEmptyView$default(Lcom/chad/library/adapter4/BaseQuickAdapter;Ljava/util/List;ILjava/lang/Object;)Z
    move-result p1
    const/4 v0, 0
    if-eqz v2, :L0
    if-nez p1, :L0
  .line 98
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemRemoved(I)V
    return-void
  :L0
    if-eqz p1, :L1
    if-nez v2, :L1
  .line 100
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemInserted(I)V
    return-void
  :L1
    if-eqz v2, :L2
    if-eqz p1, :L2
  .line 102
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemChanged(ILjava/lang/Object;)V
  :L2
    return-void
.end method

.method public final setStateViewLayout(Landroid/content/Context;I)V
  .registers 5
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 441
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    new-instance v1, Landroid/widget/FrameLayout;
    invoke-direct { v1, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    check-cast v1, Landroid/view/ViewGroup;
    const/4 p1, 0
    invoke-virtual { v0, p2, v1, p1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->setStateView(Landroid/view/View;)V
    return-void
.end method

.method protected startItemAnimator(Landroid/animation/Animator;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 4
    const-string v0, "anim"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "holder"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 490
    invoke-virtual { p1 }, Landroid/animation/Animator;->start()V
    return-void
.end method

.method public submitList(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "+TT;>;)V"
    }
  .end annotation
  .registers 5
    if-nez p1, :L0
  .line 516
    invoke-static { }, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;
    move-result-object p1
  :L0
    const/4 v0, -1
  .line 518
    iput v0, p0, Lcom/chad/library/adapter4/BaseQuickAdapter;->mLastPosition:I
    const/4 v0, 1
    const/4 v1, 0
  .line 520
    invoke-static { p0, v1, v0, v1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->displayEmptyView$default(Lcom/chad/library/adapter4/BaseQuickAdapter;Ljava/util/List;ILjava/lang/Object;)Z
    move-result v0
  .line 521
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->displayEmptyView(Ljava/util/List;)Z
    move-result v1
    const/4 v2, 0
    if-eqz v0, :L1
    if-nez v1, :L1
  .line 524
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->setItems(Ljava/util/List;)V
  .line 525
    invoke-virtual { p0, v2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemRemoved(I)V
  .line 526
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p1
    invoke-virtual { p0, v2, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemRangeInserted(II)V
    return-void
  :L1
    if-eqz v1, :L2
    if-nez v0, :L2
  .line 528
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    invoke-virtual { p0, v2, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemRangeRemoved(II)V
  .line 529
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->setItems(Ljava/util/List;)V
  .line 530
    invoke-virtual { p0, v2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemInserted(I)V
    return-void
  :L2
    if-eqz v0, :L3
    if-eqz v1, :L3
  .line 532
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->setItems(Ljava/util/List;)V
  .line 533
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p0, v2, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemChanged(ILjava/lang/Object;)V
    return-void
  :L3
  .line 535
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->setItems(Ljava/util/List;)V
  .line 536
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyDataSetChanged()V
    return-void
.end method

.method public swap(II)V
  .registers 4
    if-ltz p1, :L0
  .line 694
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p1, v0, :L0
    if-ltz p2, :L0
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p2, v0, :L0
  .line 695
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-static { v0, p1, p2 }, Ljava/util/Collections;->swap(Ljava/util/List;II)V
  .line 696
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemChanged(I)V
  .line 697
    invoke-virtual { p0, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->notifyItemChanged(I)V
  :L0
    return-void
.end method
