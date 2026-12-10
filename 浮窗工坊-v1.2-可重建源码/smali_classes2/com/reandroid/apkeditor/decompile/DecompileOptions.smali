.class public Lcom/reandroid/apkeditor/decompile/DecompileOptions;
.super Lcom/reandroid/apkeditor/OptionsWithFramework;
.source "DecompileOptions.java"


# annotations
.annotation runtime Lcom/reandroid/jcommand/annotations/CommandOptions;
    alternates = {
        "decode"
    }
    description = "decode_description"
    examples = {
        "decode_example_1",
        "decode_example_2",
        "decode_example_3",
        "decode_example_4",
        "decode_example_5"
    }
    name = "d"
    notes = {
        "decode_note_1",
        "decode_note_2"
    }
    usage = "decode_usage"
.end annotation


# static fields
.field public static final COMMENT_LEVEL_BASIC:Ljava/lang/String; = "basic"

.field public static final COMMENT_LEVEL_DETAIL:Ljava/lang/String; = "detail"

.field public static final COMMENT_LEVEL_DETAIL2:Ljava/lang/String; = "detail2"

.field public static final COMMENT_LEVEL_FULL:Ljava/lang/String; = "full"

.field public static final COMMENT_LEVEL_OFF:Ljava/lang/String; = "off"


# instance fields
.field public commentLevel:Ljava/lang/String;
    .annotation runtime Lcom/reandroid/jcommand/annotations/ChoiceArg;
        description = "comment_level"
        name = "-comment-level"
        values = {
            "off",
            "basic",
            "detail",
            "detail2",
            "full"
        }
    .end annotation
.end field

.field public dex:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "raw_dex"
        flag = true
        name = "-dex"
    .end annotation
.end field

.field public dexLib:Ljava/lang/String;
    .annotation runtime Lcom/reandroid/jcommand/annotations/ChoiceArg;
        description = "dex_lib"
        name = "-dex-lib"
        values = {
            "internal",
            "jf"
        }
    .end annotation
.end field

.field public dexMarkers:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "dump_dex_markers"
        flag = true
        name = "-dex-markers"
    .end annotation
.end field

.field public dexProfile:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "decode_dex_profile"
        flag = true
        name = "-dex-profile"
    .end annotation
.end field

.field public keepResPath:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "keep_original_res"
        flag = true
        name = "-keep-res-path"
    .end annotation
.end field

.field public loadDex:I
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "decode_load_dex"
        name = "-load-dex"
    .end annotation
.end field

.field public noCache:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "decode_no_cache"
        flag = true
        name = "-no-cache"
    .end annotation
.end field

.field public noDexDebug:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "no_dex_debug"
        flag = true
        name = "-no-dex-debug"
    .end annotation
.end field

.field public final removeAnnotations:Ljava/util/List;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "remove_annotation"
        name = "-remove-annotation"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public resDirName:Ljava/lang/String;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "res_dir_name"
        name = "-res-dir"
    .end annotation
.end field

.field public signaturesDirectory:Ljava/io/File;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "signatures_path"
        name = "-sig"
    .end annotation
.end field

.field public smaliRegisters:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "smali_registers"
        flag = true
        name = "-smali-registers"
    .end annotation
.end field

.field public splitJson:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "split_json"
        flag = true
        name = "-split-json"
    .end annotation
.end field

.field public type:Ljava/lang/String;
    .annotation runtime Lcom/reandroid/jcommand/annotations/ChoiceArg;
        description = "decode_types"
        name = "-t"
        values = {
            "xml",
            "json",
            "raw",
            "sig"
        }
    .end annotation
.end field

.field public validateResDir:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "validate_resources_dir"
        flag = true
        name = "-vrd"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 117
    invoke-direct {p0}, Lcom/reandroid/apkeditor/OptionsWithFramework;-><init>()V

    .line 46
    const-string v0, "xml"

    iput-object v0, p0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->type:Ljava/lang/String;

    const/4 v0, 0x3

    .line 81
    iput v0, p0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->loadDex:I

    .line 84
    const-string v0, "internal"

    iput-object v0, p0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->dexLib:Ljava/lang/String;

    .line 96
    const-string v0, "basic"

    iput-object v0, p0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->commentLevel:Ljava/lang/String;

    .line 114
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->removeAnnotations:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public containsCommentLevel(Ljava/lang/String;)Z
    .locals 6

    .line 134
    iget-object p0, p0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->commentLevel:Ljava/lang/String;

    .line 135
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "off"

    if-eqz v0, :cond_0

    .line 136
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 138
    :cond_0
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 139
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 141
    :cond_1
    const-string v0, "basic"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "detail"

    const/4 v2, 0x1

    const-string v3, "detail2"

    const/4 v4, 0x0

    const-string v5, "full"

    if-eqz v0, :cond_3

    .line 142
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 143
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 144
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 145
    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    return v4

    :cond_2
    return v2

    .line 147
    :cond_3
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 148
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 149
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 150
    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v4

    :cond_4
    return v2

    .line 152
    :cond_5
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 153
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 154
    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    return v4

    :cond_6
    return v2

    .line 156
    :cond_7
    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 157
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_8
    return v4
.end method

.method public generateOutputFromInput(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 164
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "_decompile_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->generateOutputFromInput(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newCommandExecutor()Lcom/reandroid/apkeditor/CommandExecutor;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->newCommandExecutor()Lcom/reandroid/apkeditor/decompile/Decompiler;

    move-result-object p0

    return-object p0
.end method

.method public newCommandExecutor()Lcom/reandroid/apkeditor/decompile/Decompiler;
    .locals 1

    .line 122
    new-instance v0, Lcom/reandroid/apkeditor/decompile/Decompiler;

    invoke-direct {v0, p0}, Lcom/reandroid/apkeditor/decompile/Decompiler;-><init>(Lcom/reandroid/apkeditor/decompile/DecompileOptions;)V

    return-object v0
.end method

.method public validateInput(ZZ)V
    .locals 0

    const/4 p1, 0x1

    const/4 p2, 0x0

    .line 127
    invoke-super {p0, p1, p2}, Lcom/reandroid/apkeditor/OptionsWithFramework;->validateInput(ZZ)V

    return-void
.end method

.method public validateOutput(Z)V
    .locals 0

    const/4 p1, 0x0

    .line 131
    invoke-super {p0, p1}, Lcom/reandroid/apkeditor/OptionsWithFramework;->validateOutput(Z)V

    return-void
.end method
