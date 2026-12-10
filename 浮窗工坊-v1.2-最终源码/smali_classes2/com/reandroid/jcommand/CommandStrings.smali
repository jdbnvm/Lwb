.class public Lcom/reandroid/jcommand/CommandStrings;
.super Ljava/lang/Object;
.source "CommandStrings.java"


# static fields
.field public static final duplicate_option_exception:Ljava/lang/String;

.field public static final empty_command_args_exception:Ljava/lang/String;

.field public static final invalid_type_format:Ljava/lang/String;

.field public static final missing_value_exception:Ljava/lang/String;

.field public static final title_commands:Ljava/lang/String;

.field public static final title_example:Ljava/lang/String;

.field public static final title_flags:Ljava/lang/String;

.field public static final title_notes:Ljava/lang/String;

.field public static final title_options:Ljava/lang/String;

.field public static final title_other_options:Ljava/lang/String;

.field public static final title_usage:Ljava/lang/String;

.field public static final unknown_command_exception:Ljava/lang/String;

.field public static final unknown_option_exception:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    const-string v0, "title_commands"

    invoke-static {v0}, Lcom/reandroid/jcommand/utils/CommandUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/jcommand/CommandStrings;->title_commands:Ljava/lang/String;

    .line 22
    const-string v0, "title_other_options"

    invoke-static {v0}, Lcom/reandroid/jcommand/utils/CommandUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/jcommand/CommandStrings;->title_other_options:Ljava/lang/String;

    .line 23
    const-string v0, "title_options"

    invoke-static {v0}, Lcom/reandroid/jcommand/utils/CommandUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/jcommand/CommandStrings;->title_options:Ljava/lang/String;

    .line 24
    const-string v0, "title_flags"

    invoke-static {v0}, Lcom/reandroid/jcommand/utils/CommandUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/jcommand/CommandStrings;->title_flags:Ljava/lang/String;

    .line 25
    const-string v0, "title_usage"

    invoke-static {v0}, Lcom/reandroid/jcommand/utils/CommandUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/jcommand/CommandStrings;->title_usage:Ljava/lang/String;

    .line 26
    const-string v0, "title_example"

    invoke-static {v0}, Lcom/reandroid/jcommand/utils/CommandUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/jcommand/CommandStrings;->title_example:Ljava/lang/String;

    .line 27
    const-string v0, "title_notes"

    invoke-static {v0}, Lcom/reandroid/jcommand/utils/CommandUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/jcommand/CommandStrings;->title_notes:Ljava/lang/String;

    .line 28
    const-string v0, "invalid_type_format"

    invoke-static {v0}, Lcom/reandroid/jcommand/utils/CommandUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/jcommand/CommandStrings;->invalid_type_format:Ljava/lang/String;

    .line 29
    const-string v0, "missing_value_exception"

    invoke-static {v0}, Lcom/reandroid/jcommand/utils/CommandUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/jcommand/CommandStrings;->missing_value_exception:Ljava/lang/String;

    .line 30
    const-string v0, "unknown_option_exception"

    invoke-static {v0}, Lcom/reandroid/jcommand/utils/CommandUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/jcommand/CommandStrings;->unknown_option_exception:Ljava/lang/String;

    .line 31
    const-string v0, "unknown_command_exception"

    invoke-static {v0}, Lcom/reandroid/jcommand/utils/CommandUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/jcommand/CommandStrings;->unknown_command_exception:Ljava/lang/String;

    .line 32
    const-string v0, "duplicate_option_exception"

    invoke-static {v0}, Lcom/reandroid/jcommand/utils/CommandUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/jcommand/CommandStrings;->duplicate_option_exception:Ljava/lang/String;

    .line 33
    const-string v0, "empty_command_args_exception"

    invoke-static {v0}, Lcom/reandroid/jcommand/utils/CommandUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/jcommand/CommandStrings;->empty_command_args_exception:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
