.class public Lorg/jf/dexlib2/immutable/ImmutableDexFile;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/jf/dexlib2/iface/DexFile;


# instance fields
.field protected final classes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableClassDef;",
            ">;"
        }
    .end annotation
.end field

.field private markerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/extra/DexMarker;",
            ">;"
        }
    .end annotation
.end field

.field private final opcodes:Lorg/jf/dexlib2/Opcodes;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/Opcodes;Ljava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/Opcodes;",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/iface/ClassDef;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p2}, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->immutableSetOf(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p2

    iput-object p2, p0, Lorg/jf/dexlib2/immutable/ImmutableDexFile;->classes:Ljava/util/Set;

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableDexFile;->opcodes:Lorg/jf/dexlib2/Opcodes;

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/Opcodes;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/Opcodes;",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableClassDef;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p2}, Lorg/jf/util/ImmutableUtils;->nullToEmptySet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p2

    iput-object p2, p0, Lorg/jf/dexlib2/immutable/ImmutableDexFile;->classes:Ljava/util/Set;

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableDexFile;->opcodes:Lorg/jf/dexlib2/Opcodes;

    return-void
.end method

.method public static of(Lorg/jf/dexlib2/iface/DexFile;)Lorg/jf/dexlib2/immutable/ImmutableDexFile;
    .locals 3

    instance-of v0, p0, Lorg/jf/dexlib2/immutable/ImmutableDexFile;

    if-eqz v0, :cond_0

    check-cast p0, Lorg/jf/dexlib2/immutable/ImmutableDexFile;

    return-object p0

    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/ImmutableDexFile;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/DexFile;->getOpcodes()Lorg/jf/dexlib2/Opcodes;

    move-result-object v1

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/DexFile;->getClasses()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/jf/dexlib2/immutable/ImmutableDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;Ljava/util/Collection;)V

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/DexFile;->getMarkers()Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/immutable/ImmutableDexFile;->setMarkerList(Ljava/util/List;)V

    return-object v0
.end method


# virtual methods
.method public getClasses()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableClassDef;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableDexFile;->classes:Ljava/util/Set;

    return-object p0
.end method

.method public getMarkers()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/extra/DexMarker;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jf/dexlib2/immutable/ImmutableDexFile;->markerList:Ljava/util/List;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jf/dexlib2/immutable/ImmutableDexFile;->markerList:Ljava/util/List;

    :cond_0
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableDexFile;->markerList:Ljava/util/List;

    return-object p0
.end method

.method public getOpcodes()Lorg/jf/dexlib2/Opcodes;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableDexFile;->opcodes:Lorg/jf/dexlib2/Opcodes;

    return-object p0
.end method

.method public setMarkerList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/extra/DexMarker;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableDexFile;->markerList:Ljava/util/List;

    return-void
.end method
