.class public Lcom/reandroid/dex/ins/Opcode;
.super Ljava/lang/Object;
.source "Opcode.java"

# interfaces
.implements Lcom/reandroid/dex/program/InstructionOpcode;
.implements Lcom/reandroid/arsc/base/BlockCreator;
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/ins/Ins;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/program/InstructionOpcode;",
        "Lcom/reandroid/arsc/base/BlockCreator<",
        "TT;>;",
        "Lcom/reandroid/dex/smali/SmaliFormat;"
    }
.end annotation


# static fields
.field public static final ADD_DOUBLE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final ADD_DOUBLE_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final ADD_FLOAT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final ADD_FLOAT_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final ADD_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final ADD_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final ADD_INT_LIT16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22s;",
            ">;"
        }
    .end annotation
.end field

.field public static final ADD_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22b;",
            ">;"
        }
    .end annotation
.end field

.field public static final ADD_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final ADD_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final AGET:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final AGET_BOOLEAN:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final AGET_BYTE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final AGET_CHAR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final AGET_OBJECT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final AGET_SHORT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final AGET_WIDE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final AND_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final AND_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final AND_INT_LIT16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22s;",
            ">;"
        }
    .end annotation
.end field

.field public static final AND_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22b;",
            ">;"
        }
    .end annotation
.end field

.field public static final AND_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final AND_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final APUT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final APUT_BOOLEAN:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final APUT_BYTE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final APUT_CHAR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final APUT_OBJECT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final APUT_SHORT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final APUT_WIDE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final ARRAY_LENGTH:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final ARRAY_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsArrayData;",
            ">;"
        }
    .end annotation
.end field

.field public static final CHECK_CAST:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final CMPG_DOUBLE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final CMPG_FLOAT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final CMPL_DOUBLE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final CMPL_FLOAT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final CMP_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final CONST:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsConst;",
            ">;"
        }
    .end annotation
.end field

.field public static final CONST_16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsConst16;",
            ">;"
        }
    .end annotation
.end field

.field public static final CONST_4:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsConst4;",
            ">;"
        }
    .end annotation
.end field

.field public static final CONST_CLASS:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final CONST_HIGH16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsConst16High;",
            ">;"
        }
    .end annotation
.end field

.field public static final CONST_METHOD_HANDLE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final CONST_METHOD_TYPE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final CONST_STRING:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsConstString;",
            ">;"
        }
    .end annotation
.end field

.field public static final CONST_STRING_JUMBO:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsConstStringJumbo;",
            ">;"
        }
    .end annotation
.end field

.field public static final CONST_WIDE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsConstWide;",
            ">;"
        }
    .end annotation
.end field

.field public static final CONST_WIDE_16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsConstWide16;",
            ">;"
        }
    .end annotation
.end field

.field public static final CONST_WIDE_32:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsConstWide32;",
            ">;"
        }
    .end annotation
.end field

.field public static final CONST_WIDE_HIGH16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsConstWideHigh16;",
            ">;"
        }
    .end annotation
.end field

.field public static final DIV_DOUBLE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final DIV_DOUBLE_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final DIV_FLOAT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final DIV_FLOAT_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final DIV_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final DIV_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final DIV_INT_LIT16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22s;",
            ">;"
        }
    .end annotation
.end field

.field public static final DIV_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22b;",
            ">;"
        }
    .end annotation
.end field

.field public static final DIV_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final DIV_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final DOUBLE_TO_FLOAT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final DOUBLE_TO_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final DOUBLE_TO_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final EXECUTE_INLINE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins35mi;",
            ">;"
        }
    .end annotation
.end field

.field public static final EXECUTE_INLINE_RANGE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins3rmi;",
            ">;"
        }
    .end annotation
.end field

.field public static final FILLED_NEW_ARRAY:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins35c;",
            ">;"
        }
    .end annotation
.end field

.field public static final FILLED_NEW_ARRAY_RANGE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins3rc;",
            ">;"
        }
    .end annotation
.end field

.field public static final FILL_ARRAY_DATA:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsFillArrayData;",
            ">;"
        }
    .end annotation
.end field

.field public static final FLOAT_TO_DOUBLE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final FLOAT_TO_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final FLOAT_TO_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final GOTO:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsGoto;",
            ">;"
        }
    .end annotation
.end field

.field public static final GOTO_16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsGoto;",
            ">;"
        }
    .end annotation
.end field

.field public static final GOTO_32:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsGoto;",
            ">;"
        }
    .end annotation
.end field

.field public static final IF_EQ:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22t;",
            ">;"
        }
    .end annotation
.end field

.field public static final IF_EQZ:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21t;",
            ">;"
        }
    .end annotation
.end field

.field public static final IF_GE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22t;",
            ">;"
        }
    .end annotation
.end field

.field public static final IF_GEZ:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21t;",
            ">;"
        }
    .end annotation
.end field

.field public static final IF_GT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22t;",
            ">;"
        }
    .end annotation
.end field

.field public static final IF_GTZ:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21t;",
            ">;"
        }
    .end annotation
.end field

.field public static final IF_LE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22t;",
            ">;"
        }
    .end annotation
.end field

.field public static final IF_LEZ:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21t;",
            ">;"
        }
    .end annotation
.end field

.field public static final IF_LT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22t;",
            ">;"
        }
    .end annotation
.end field

.field public static final IF_LTZ:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21t;",
            ">;"
        }
    .end annotation
.end field

.field public static final IF_NE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22t;",
            ">;"
        }
    .end annotation
.end field

.field public static final IF_NEZ:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21t;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET_BOOLEAN:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET_BOOLEAN_QUICK:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22cs;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET_BYTE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET_BYTE_QUICK:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22cs;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET_CHAR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET_CHAR_QUICK:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22cs;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET_OBJECT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET_OBJECT_QUICK:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22cs;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET_OBJECT_VOLATILE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET_QUICK:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22cs;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET_SHORT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET_SHORT_QUICK:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22cs;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET_VOLATILE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET_WIDE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET_WIDE_QUICK:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22cs;",
            ">;"
        }
    .end annotation
.end field

.field public static final IGET_WIDE_VOLATILE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final INSTANCE_OF:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final INT_TO_BYTE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final INT_TO_CHAR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final INT_TO_DOUBLE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final INT_TO_FLOAT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final INT_TO_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final INT_TO_SHORT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_CUSTOM:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins35c;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_CUSTOM_RANGE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins3rc;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_DIRECT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins35c;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_DIRECT_EMPTY:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins35c;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_DIRECT_RANGE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins3rc;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_INTERFACE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins35c;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_INTERFACE_RANGE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins3rc;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_OBJECT_INIT_RANGE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins3rc;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_POLYMORPHIC:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins45cc;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_POLYMORPHIC_RANGE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins4rcc;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_STATIC:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins35c;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_STATIC_RANGE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins3rc;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_SUPER:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins35c;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_SUPER_QUICK:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins35ms;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_SUPER_QUICK_RANGE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins3rms;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_SUPER_RANGE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins3rc;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_VIRTUAL:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins35c;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_VIRTUAL_QUICK:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins35ms;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_VIRTUAL_QUICK_RANGE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins3rms;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVOKE_VIRTUAL_RANGE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins3rc;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT_BOOLEAN:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT_BOOLEAN_QUICK:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22cs;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT_BYTE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT_BYTE_QUICK:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22cs;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT_CHAR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT_CHAR_QUICK:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22cs;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT_OBJECT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT_OBJECT_QUICK:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22cs;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT_OBJECT_VOLATILE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT_QUICK:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22cs;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT_SHORT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT_SHORT_QUICK:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22cs;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT_VOLATILE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT_WIDE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT_WIDE_QUICK:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22cs;",
            ">;"
        }
    .end annotation
.end field

.field public static final IPUT_WIDE_VOLATILE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final LONG_TO_DOUBLE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final LONG_TO_FLOAT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final LONG_TO_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MONITOR_ENTER:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins11x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MONITOR_EXIT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins11x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOVE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOVE_16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins32x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOVE_EXCEPTION:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins11x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOVE_FROM16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOVE_OBJECT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOVE_OBJECT_16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins32x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOVE_OBJECT_FROM16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOVE_RESULT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins11x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOVE_RESULT_OBJECT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins11x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOVE_RESULT_WIDE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins11x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOVE_WIDE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOVE_WIDE_16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins32x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOVE_WIDE_FROM16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MUL_DOUBLE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MUL_DOUBLE_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MUL_FLOAT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MUL_FLOAT_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MUL_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MUL_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MUL_INT_LIT16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22s;",
            ">;"
        }
    .end annotation
.end field

.field public static final MUL_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22b;",
            ">;"
        }
    .end annotation
.end field

.field public static final MUL_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final MUL_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field private static final NAME_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;>;"
        }
    .end annotation
.end field

.field public static final NEG_DOUBLE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final NEG_FLOAT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final NEG_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final NEG_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final NEW_ARRAY:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22c;",
            ">;"
        }
    .end annotation
.end field

.field public static final NEW_INSTANCE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final NOP:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsNop;",
            ">;"
        }
    .end annotation
.end field

.field public static final NOT_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final NOT_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final OPCODES:Lcom/reandroid/dex/program/Opcodes;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/program/Opcodes<",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;>;"
        }
    .end annotation
.end field

.field public static final OR_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final OR_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final OR_INT_LIT16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22s;",
            ">;"
        }
    .end annotation
.end field

.field public static final OR_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22b;",
            ">;"
        }
    .end annotation
.end field

.field public static final OR_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final OR_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final PACKED_SWITCH:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsPackedSwitch;",
            ">;"
        }
    .end annotation
.end field

.field public static final PACKED_SWITCH_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsPackedSwitchData;",
            ">;"
        }
    .end annotation
.end field

.field private static final PAYLOADS:[Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation
.end field

.field public static final REM_DOUBLE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final REM_DOUBLE_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final REM_FLOAT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final REM_FLOAT_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final REM_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final REM_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final REM_INT_LIT16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22s;",
            ">;"
        }
    .end annotation
.end field

.field public static final REM_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22b;",
            ">;"
        }
    .end annotation
.end field

.field public static final REM_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final REM_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final RETURN:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins11x;",
            ">;"
        }
    .end annotation
.end field

.field public static final RETURN_OBJECT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins11x;",
            ">;"
        }
    .end annotation
.end field

.field public static final RETURN_VOID:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins10x;",
            ">;"
        }
    .end annotation
.end field

.field public static final RETURN_VOID_BARRIER:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins10x;",
            ">;"
        }
    .end annotation
.end field

.field public static final RETURN_VOID_NO_BARRIER:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins10x;",
            ">;"
        }
    .end annotation
.end field

.field public static final RETURN_WIDE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins11x;",
            ">;"
        }
    .end annotation
.end field

.field public static final RSUB_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22s;",
            ">;"
        }
    .end annotation
.end field

.field public static final RSUB_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22b;",
            ">;"
        }
    .end annotation
.end field

.field public static final SGET:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SGET_BOOLEAN:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SGET_BYTE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SGET_CHAR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SGET_OBJECT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SGET_OBJECT_VOLATILE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SGET_SHORT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SGET_VOLATILE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SGET_WIDE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SGET_WIDE_VOLATILE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SHL_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final SHL_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final SHL_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22b;",
            ">;"
        }
    .end annotation
.end field

.field public static final SHL_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final SHL_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final SHR_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final SHR_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final SHR_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22b;",
            ">;"
        }
    .end annotation
.end field

.field public static final SHR_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final SHR_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final SPARSE_SWITCH:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsSparseSwitch;",
            ">;"
        }
    .end annotation
.end field

.field public static final SPARSE_SWITCH_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsSparseSwitchData;",
            ">;"
        }
    .end annotation
.end field

.field public static final SPUT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SPUT_BOOLEAN:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SPUT_BYTE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SPUT_CHAR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SPUT_OBJECT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SPUT_OBJECT_VOLATILE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SPUT_SHORT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SPUT_VOLATILE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SPUT_WIDE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SPUT_WIDE_VOLATILE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins21c;",
            ">;"
        }
    .end annotation
.end field

.field public static final SUB_DOUBLE:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final SUB_DOUBLE_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final SUB_FLOAT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final SUB_FLOAT_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final SUB_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final SUB_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final SUB_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final SUB_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final THROW:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins11x;",
            ">;"
        }
    .end annotation
.end field

.field public static final THROW_VERIFICATION_ERROR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins20bc;",
            ">;"
        }
    .end annotation
.end field

.field public static final USHR_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final USHR_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final USHR_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22b;",
            ">;"
        }
    .end annotation
.end field

.field public static final USHR_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final USHR_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field private static final VALUES:[Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation
.end field

.field private static final VALUES_2:[Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation
.end field

.field private static final VALUES_3:[Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation
.end field

.field public static final XOR_INT:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final XOR_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field

.field public static final XOR_INT_LIT16:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22s;",
            ">;"
        }
    .end annotation
.end field

.field public static final XOR_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins22b;",
            ">;"
        }
    .end annotation
.end field

.field public static final XOR_LONG:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins23x;",
            ">;"
        }
    .end annotation
.end field

.field public static final XOR_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/Ins12x;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final name:Ljava/lang/String;

.field private final opcodeFormat:Lcom/reandroid/dex/ins/OpcodeFormat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/ins/OpcodeFormat<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final size:I

.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 45

    .line 319
    new-instance v0, Lcom/reandroid/dex/ins/OpcodeFormat$Format10x;

    invoke-direct {v0}, Lcom/reandroid/dex/ins/OpcodeFormat$Format10x;-><init>()V

    .line 320
    new-instance v1, Lcom/reandroid/dex/ins/OpcodeFormat$Format11x;

    invoke-direct {v1}, Lcom/reandroid/dex/ins/OpcodeFormat$Format11x;-><init>()V

    .line 321
    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format11x;

    sget-object v3, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v3}, Lcom/reandroid/dex/ins/OpcodeFormat$Format11x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    .line 322
    new-instance v3, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    invoke-direct {v3}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>()V

    .line 323
    new-instance v4, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v5, Lcom/reandroid/dex/common/RegisterFormat;->RW4_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v4, v5}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    .line 324
    new-instance v5, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v6, Lcom/reandroid/dex/common/RegisterFormat;->RW4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v5, v6}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    .line 325
    new-instance v6, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v7, Lcom/reandroid/dex/common/RegisterFormat;->RW4W_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v6, v7}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    .line 326
    new-instance v7, Lcom/reandroid/dex/ins/OpcodeFormat$Format20bc;

    invoke-direct {v7}, Lcom/reandroid/dex/ins/OpcodeFormat$Format20bc;-><init>()V

    .line 328
    new-instance v8, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;

    sget-object v9, Lcom/reandroid/dex/common/OperandType;->TYPE:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v8, v9}, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    .line 329
    new-instance v9, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;

    sget-object v10, Lcom/reandroid/dex/common/OperandType;->FIELD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v9, v10}, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    .line 330
    new-instance v10, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;

    sget-object v11, Lcom/reandroid/dex/common/RegisterFormat;->READ8:Lcom/reandroid/dex/common/RegisterFormat;

    sget-object v12, Lcom/reandroid/dex/common/OperandType;->FIELD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v10, v11, v12}, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    .line 331
    new-instance v11, Lcom/reandroid/dex/ins/OpcodeFormat$Format21t;

    invoke-direct {v11}, Lcom/reandroid/dex/ins/OpcodeFormat$Format21t;-><init>()V

    .line 332
    new-instance v12, Lcom/reandroid/dex/ins/OpcodeFormat$Format22b;

    invoke-direct {v12}, Lcom/reandroid/dex/ins/OpcodeFormat$Format22b;-><init>()V

    .line 333
    new-instance v13, Lcom/reandroid/dex/ins/OpcodeFormat$Format22c;

    sget-object v14, Lcom/reandroid/dex/common/OperandType;->FIELD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v13, v14}, Lcom/reandroid/dex/ins/OpcodeFormat$Format22c;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    .line 334
    new-instance v14, Lcom/reandroid/dex/ins/OpcodeFormat$Format22c;

    sget-object v15, Lcom/reandroid/dex/common/RegisterFormat;->READ4_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    move-object/from16 v16, v7

    sget-object v7, Lcom/reandroid/dex/common/OperandType;->FIELD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v14, v15, v7}, Lcom/reandroid/dex/ins/OpcodeFormat$Format22c;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    .line 335
    new-instance v7, Lcom/reandroid/dex/ins/OpcodeFormat$Format22c;

    sget-object v15, Lcom/reandroid/dex/common/OperandType;->TYPE:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v7, v15}, Lcom/reandroid/dex/ins/OpcodeFormat$Format22c;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    .line 336
    new-instance v15, Lcom/reandroid/dex/ins/OpcodeFormat$Format22cs;

    move-object/from16 v17, v12

    sget-object v12, Lcom/reandroid/dex/common/OperandType;->FIELD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v15, v12}, Lcom/reandroid/dex/ins/OpcodeFormat$Format22cs;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    .line 337
    new-instance v12, Lcom/reandroid/dex/ins/OpcodeFormat$Format22s;

    invoke-direct {v12}, Lcom/reandroid/dex/ins/OpcodeFormat$Format22s;-><init>()V

    move-object/from16 v18, v15

    .line 338
    new-instance v15, Lcom/reandroid/dex/ins/OpcodeFormat$Format22t;

    invoke-direct {v15}, Lcom/reandroid/dex/ins/OpcodeFormat$Format22t;-><init>()V

    move-object/from16 v19, v12

    .line 339
    new-instance v12, Lcom/reandroid/dex/ins/OpcodeFormat$Format22x;

    invoke-direct {v12}, Lcom/reandroid/dex/ins/OpcodeFormat$Format22x;-><init>()V

    move-object/from16 v20, v5

    .line 340
    new-instance v5, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;

    invoke-direct {v5}, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;-><init>()V

    move-object/from16 v21, v6

    .line 341
    new-instance v6, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;

    move-object/from16 v22, v4

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8W_READ8W_READ8W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v6, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    .line 342
    new-instance v4, Lcom/reandroid/dex/ins/OpcodeFormat$Format23xAput;

    invoke-direct {v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format23xAput;-><init>()V

    move-object/from16 v23, v6

    .line 344
    new-instance v6, Lcom/reandroid/dex/ins/OpcodeFormat$Format32x;

    invoke-direct {v6}, Lcom/reandroid/dex/ins/OpcodeFormat$Format32x;-><init>()V

    move-object/from16 v24, v10

    .line 345
    new-instance v10, Lcom/reandroid/dex/ins/OpcodeFormat$Format35c;

    move-object/from16 v25, v9

    sget-object v9, Lcom/reandroid/dex/common/OperandType;->METHOD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v10, v9}, Lcom/reandroid/dex/ins/OpcodeFormat$Format35c;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    .line 346
    new-instance v9, Lcom/reandroid/dex/ins/OpcodeFormat$Format3rc;

    move-object/from16 v26, v10

    sget-object v10, Lcom/reandroid/dex/common/OperandType;->METHOD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v9, v10}, Lcom/reandroid/dex/ins/OpcodeFormat$Format3rc;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    .line 348
    new-instance v10, Lcom/reandroid/dex/ins/OpcodeFormat$FormatGoto;

    invoke-direct {v10}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatGoto;-><init>()V

    move-object/from16 v27, v9

    const/16 v9, 0x100

    move-object/from16 v28, v14

    .line 350
    new-array v14, v9, [Lcom/reandroid/dex/ins/Opcode;

    .line 351
    sput-object v14, Lcom/reandroid/dex/ins/Opcode;->VALUES:[Lcom/reandroid/dex/ins/Opcode;

    const/4 v9, 0x3

    move-object/from16 v29, v14

    .line 352
    new-array v14, v9, [Lcom/reandroid/dex/ins/Opcode;

    sput-object v14, Lcom/reandroid/dex/ins/Opcode;->PAYLOADS:[Lcom/reandroid/dex/ins/Opcode;

    const/16 v9, 0xc

    move-object/from16 v31, v14

    .line 353
    new-array v14, v9, [Lcom/reandroid/dex/ins/Opcode;

    sput-object v14, Lcom/reandroid/dex/ins/Opcode;->VALUES_2:[Lcom/reandroid/dex/ins/Opcode;

    const/4 v9, 0x1

    move-object/from16 v32, v14

    .line 354
    new-array v14, v9, [Lcom/reandroid/dex/ins/Opcode;

    sput-object v14, Lcom/reandroid/dex/ins/Opcode;->VALUES_3:[Lcom/reandroid/dex/ins/Opcode;

    .line 355
    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    .line 356
    sput-object v9, Lcom/reandroid/dex/ins/Opcode;->NAME_MAP:Ljava/util/Map;

    move-object/from16 v34, v14

    .line 358
    new-instance v14, Lcom/reandroid/dex/ins/Opcode;

    move-object/from16 v35, v9

    new-instance v9, Lcom/reandroid/dex/ins/OpcodeFormat$FormatNop;

    invoke-direct {v9}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatNop;-><init>()V

    move-object/from16 v36, v13

    const/4 v13, 0x0

    move-object/from16 v37, v4

    const/4 v4, 0x2

    move-object/from16 v38, v11

    const-string v11, "nop"

    invoke-direct {v14, v13, v4, v11, v9}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v14, Lcom/reandroid/dex/ins/Opcode;->NOP:Lcom/reandroid/dex/ins/Opcode;

    .line 359
    aput-object v14, v29, v13

    .line 360
    new-instance v9, Lcom/reandroid/dex/ins/Opcode;

    const-string v11, "move"

    const/4 v14, 0x1

    invoke-direct {v9, v14, v4, v11, v3}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v9, Lcom/reandroid/dex/ins/Opcode;->MOVE:Lcom/reandroid/dex/ins/Opcode;

    .line 361
    aput-object v9, v29, v14

    .line 362
    new-instance v9, Lcom/reandroid/dex/ins/Opcode;

    const-string v11, "move/from16"

    const/4 v14, 0x4

    invoke-direct {v9, v4, v14, v11, v12}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v9, Lcom/reandroid/dex/ins/Opcode;->MOVE_FROM16:Lcom/reandroid/dex/ins/Opcode;

    .line 363
    aput-object v9, v29, v4

    .line 364
    new-instance v9, Lcom/reandroid/dex/ins/Opcode;

    const-string v11, "move/16"

    move/from16 v39, v13

    const/4 v13, 0x6

    const/4 v4, 0x3

    invoke-direct {v9, v4, v13, v11, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v9, Lcom/reandroid/dex/ins/Opcode;->MOVE_16:Lcom/reandroid/dex/ins/Opcode;

    .line 365
    aput-object v9, v29, v4

    .line 366
    new-instance v4, Lcom/reandroid/dex/ins/Opcode;

    new-instance v9, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v11, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v9, v11}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const-string v11, "move-wide"

    const/4 v13, 0x2

    invoke-direct {v4, v14, v13, v11, v9}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v4, Lcom/reandroid/dex/ins/Opcode;->MOVE_WIDE:Lcom/reandroid/dex/ins/Opcode;

    .line 368
    aput-object v4, v29, v14

    .line 369
    new-instance v4, Lcom/reandroid/dex/ins/Opcode;

    new-instance v9, Lcom/reandroid/dex/ins/OpcodeFormat$Format22x;

    sget-object v11, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8W_READ16W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v9, v11}, Lcom/reandroid/dex/ins/OpcodeFormat$Format22x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/4 v11, 0x5

    const-string v13, "move-wide/from16"

    invoke-direct {v4, v11, v14, v13, v9}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v4, Lcom/reandroid/dex/ins/Opcode;->MOVE_WIDE_FROM16:Lcom/reandroid/dex/ins/Opcode;

    .line 371
    aput-object v4, v29, v11

    .line 372
    new-instance v4, Lcom/reandroid/dex/ins/Opcode;

    new-instance v9, Lcom/reandroid/dex/ins/OpcodeFormat$Format32x;

    sget-object v13, Lcom/reandroid/dex/common/RegisterFormat;->WRITE16W_READ16W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v9, v13}, Lcom/reandroid/dex/ins/OpcodeFormat$Format32x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const-string v13, "move-wide/16"

    move/from16 v41, v11

    const/4 v11, 0x6

    invoke-direct {v4, v11, v11, v13, v9}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v4, Lcom/reandroid/dex/ins/Opcode;->MOVE_WIDE_16:Lcom/reandroid/dex/ins/Opcode;

    .line 374
    aput-object v4, v29, v11

    .line 375
    new-instance v4, Lcom/reandroid/dex/ins/Opcode;

    const-string v9, "move-object"

    const/4 v11, 0x7

    const/4 v13, 0x2

    invoke-direct {v4, v11, v13, v9, v3}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v4, Lcom/reandroid/dex/ins/Opcode;->MOVE_OBJECT:Lcom/reandroid/dex/ins/Opcode;

    .line 376
    aput-object v4, v29, v11

    .line 377
    new-instance v4, Lcom/reandroid/dex/ins/Opcode;

    const-string v9, "move-object/from16"

    const/16 v13, 0x8

    invoke-direct {v4, v13, v14, v9, v12}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v4, Lcom/reandroid/dex/ins/Opcode;->MOVE_OBJECT_FROM16:Lcom/reandroid/dex/ins/Opcode;

    .line 378
    aput-object v4, v29, v13

    .line 379
    new-instance v4, Lcom/reandroid/dex/ins/Opcode;

    const-string v9, "move-object/16"

    const/16 v12, 0x9

    move/from16 v42, v11

    const/4 v11, 0x6

    invoke-direct {v4, v12, v11, v9, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v4, Lcom/reandroid/dex/ins/Opcode;->MOVE_OBJECT_16:Lcom/reandroid/dex/ins/Opcode;

    .line 380
    aput-object v4, v29, v12

    .line 381
    new-instance v4, Lcom/reandroid/dex/ins/Opcode;

    const-string v6, "move-result"

    const/16 v9, 0xa

    const/4 v11, 0x2

    invoke-direct {v4, v9, v11, v6, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v4, Lcom/reandroid/dex/ins/Opcode;->MOVE_RESULT:Lcom/reandroid/dex/ins/Opcode;

    .line 382
    aput-object v4, v29, v9

    .line 383
    new-instance v4, Lcom/reandroid/dex/ins/Opcode;

    new-instance v6, Lcom/reandroid/dex/ins/OpcodeFormat$Format11x;

    move/from16 v43, v12

    sget-object v12, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v6, v12}, Lcom/reandroid/dex/ins/OpcodeFormat$Format11x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v12, 0xb

    const-string v13, "move-result-wide"

    invoke-direct {v4, v12, v11, v13, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v4, Lcom/reandroid/dex/ins/Opcode;->MOVE_RESULT_WIDE:Lcom/reandroid/dex/ins/Opcode;

    .line 385
    aput-object v4, v29, v12

    .line 386
    new-instance v4, Lcom/reandroid/dex/ins/Opcode;

    const-string v6, "move-result-object"

    const/16 v13, 0xc

    invoke-direct {v4, v13, v11, v6, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v4, Lcom/reandroid/dex/ins/Opcode;->MOVE_RESULT_OBJECT:Lcom/reandroid/dex/ins/Opcode;

    .line 387
    aput-object v4, v29, v13

    .line 388
    new-instance v4, Lcom/reandroid/dex/ins/Opcode;

    const/16 v6, 0xd

    const-string v13, "move-exception"

    invoke-direct {v4, v6, v11, v13, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v4, Lcom/reandroid/dex/ins/Opcode;->MOVE_EXCEPTION:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xd

    .line 389
    aput-object v4, v29, v2

    .line 390
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0xe

    const-string v6, "return-void"

    invoke-direct {v2, v4, v11, v6, v0}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->RETURN_VOID:Lcom/reandroid/dex/ins/Opcode;

    .line 391
    aput-object v2, v29, v4

    .line 392
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0xf

    const-string v6, "return"

    invoke-direct {v2, v4, v11, v6, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->RETURN:Lcom/reandroid/dex/ins/Opcode;

    .line 393
    aput-object v2, v29, v4

    .line 394
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    new-instance v4, Lcom/reandroid/dex/ins/OpcodeFormat$Format11x;

    sget-object v6, Lcom/reandroid/dex/common/RegisterFormat;->READ8W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v4, v6}, Lcom/reandroid/dex/ins/OpcodeFormat$Format11x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v6, 0x10

    const-string v13, "return-wide"

    invoke-direct {v2, v6, v11, v13, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->RETURN_WIDE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x10

    .line 396
    aput-object v2, v29, v4

    .line 397
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x11

    const-string v6, "return-object"

    invoke-direct {v2, v4, v11, v6, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->RETURN_OBJECT:Lcom/reandroid/dex/ins/Opcode;

    .line 398
    aput-object v2, v29, v4

    .line 399
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    new-instance v4, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConst4;

    invoke-direct {v4}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConst4;-><init>()V

    const/16 v6, 0x12

    const-string v13, "const/4"

    invoke-direct {v2, v6, v11, v13, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_4:Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x12

    .line 400
    aput-object v2, v29, v4

    .line 401
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    new-instance v4, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConst16;

    invoke-direct {v4}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConst16;-><init>()V

    const/16 v6, 0x13

    const-string v11, "const/16"

    invoke-direct {v2, v6, v14, v11, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_16:Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x13

    .line 402
    aput-object v2, v29, v4

    .line 403
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    new-instance v4, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConst;

    invoke-direct {v4}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConst;-><init>()V

    const/16 v6, 0x14

    const-string v11, "const"

    const/4 v13, 0x6

    invoke-direct {v2, v6, v13, v11, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST:Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x14

    .line 404
    aput-object v2, v29, v4

    .line 405
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    new-instance v4, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConst16High;

    invoke-direct {v4}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConst16High;-><init>()V

    const/16 v6, 0x15

    const-string v11, "const/high16"

    invoke-direct {v2, v6, v14, v11, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_HIGH16:Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x15

    .line 406
    aput-object v2, v29, v4

    .line 407
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    new-instance v4, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstWide16;

    invoke-direct {v4}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstWide16;-><init>()V

    const/16 v6, 0x16

    const-string v11, "const-wide/16"

    invoke-direct {v2, v6, v14, v11, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_16:Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x16

    .line 408
    aput-object v2, v29, v4

    .line 409
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    new-instance v4, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstWide32;

    invoke-direct {v4}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstWide32;-><init>()V

    const/16 v6, 0x17

    const-string v11, "const-wide/32"

    const/4 v13, 0x6

    invoke-direct {v2, v6, v13, v11, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_32:Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x17

    .line 410
    aput-object v2, v29, v4

    .line 411
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    new-instance v4, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstWide;

    invoke-direct {v4}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstWide;-><init>()V

    const/16 v6, 0x18

    const-string v11, "const-wide"

    invoke-direct {v2, v6, v9, v11, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x18

    .line 412
    aput-object v2, v29, v4

    .line 413
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    new-instance v4, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstWideHigh16;

    invoke-direct {v4}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstWideHigh16;-><init>()V

    const/16 v6, 0x19

    const-string v11, "const-wide/high16"

    invoke-direct {v2, v6, v14, v11, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_HIGH16:Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x19

    .line 414
    aput-object v2, v29, v4

    .line 415
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    new-instance v4, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstString;

    invoke-direct {v4}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstString;-><init>()V

    const/16 v6, 0x1a

    const-string v11, "const-string"

    invoke-direct {v2, v6, v14, v11, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_STRING:Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x1a

    .line 416
    aput-object v2, v29, v4

    .line 417
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    new-instance v4, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstStringJumbo;

    invoke-direct {v4}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstStringJumbo;-><init>()V

    const/16 v6, 0x1b

    const-string v11, "const-string/jumbo"

    const/4 v13, 0x6

    invoke-direct {v2, v6, v13, v11, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_STRING_JUMBO:Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x1b

    .line 418
    aput-object v2, v29, v4

    .line 419
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x1c

    const-string v6, "const-class"

    invoke-direct {v2, v4, v14, v6, v8}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_CLASS:Lcom/reandroid/dex/ins/Opcode;

    .line 420
    aput-object v2, v29, v4

    .line 421
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x1d

    const-string v6, "monitor-enter"

    const/4 v13, 0x2

    invoke-direct {v2, v4, v13, v6, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->MONITOR_ENTER:Lcom/reandroid/dex/ins/Opcode;

    .line 422
    aput-object v2, v29, v4

    .line 423
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x1e

    const-string v6, "monitor-exit"

    invoke-direct {v2, v4, v13, v6, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->MONITOR_EXIT:Lcom/reandroid/dex/ins/Opcode;

    .line 424
    aput-object v2, v29, v4

    .line 425
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x1f

    const-string v6, "check-cast"

    invoke-direct {v2, v4, v14, v6, v8}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->CHECK_CAST:Lcom/reandroid/dex/ins/Opcode;

    .line 426
    aput-object v2, v29, v4

    .line 427
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x20

    const-string v6, "instance-of"

    invoke-direct {v2, v4, v14, v6, v7}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->INSTANCE_OF:Lcom/reandroid/dex/ins/Opcode;

    .line 428
    aput-object v2, v29, v4

    .line 429
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x21

    const-string v6, "array-length"

    const/4 v13, 0x2

    invoke-direct {v2, v4, v13, v6, v3}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->ARRAY_LENGTH:Lcom/reandroid/dex/ins/Opcode;

    .line 430
    aput-object v2, v29, v4

    .line 431
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x22

    const-string v6, "new-instance"

    invoke-direct {v2, v4, v14, v6, v8}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->NEW_INSTANCE:Lcom/reandroid/dex/ins/Opcode;

    .line 432
    aput-object v2, v29, v4

    .line 433
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x23

    const-string v6, "new-array"

    invoke-direct {v2, v4, v14, v6, v7}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->NEW_ARRAY:Lcom/reandroid/dex/ins/Opcode;

    .line 434
    aput-object v2, v29, v4

    .line 435
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    new-instance v4, Lcom/reandroid/dex/ins/OpcodeFormat$Format35c;

    sget-object v6, Lcom/reandroid/dex/common/OperandType;->TYPE:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v4, v6}, Lcom/reandroid/dex/ins/OpcodeFormat$Format35c;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    const/16 v6, 0x24

    const-string v7, "filled-new-array"

    const/4 v13, 0x6

    invoke-direct {v2, v6, v13, v7, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->FILLED_NEW_ARRAY:Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x24

    .line 436
    aput-object v2, v29, v4

    .line 437
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    new-instance v4, Lcom/reandroid/dex/ins/OpcodeFormat$Format3rc;

    sget-object v6, Lcom/reandroid/dex/common/OperandType;->TYPE:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v4, v6}, Lcom/reandroid/dex/ins/OpcodeFormat$Format3rc;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    const/16 v6, 0x25

    const-string v7, "filled-new-array/range"

    invoke-direct {v2, v6, v13, v7, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->FILLED_NEW_ARRAY_RANGE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x25

    .line 438
    aput-object v2, v29, v4

    .line 439
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    new-instance v4, Lcom/reandroid/dex/ins/OpcodeFormat$FormatFillArrayData;

    invoke-direct {v4}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatFillArrayData;-><init>()V

    const/16 v6, 0x26

    const-string v7, "fill-array-data"

    invoke-direct {v2, v6, v13, v7, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->FILL_ARRAY_DATA:Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x26

    .line 440
    aput-object v2, v29, v4

    .line 441
    new-instance v2, Lcom/reandroid/dex/ins/Opcode;

    const/16 v4, 0x27

    const-string v6, "throw"

    const/4 v13, 0x2

    invoke-direct {v2, v4, v13, v6, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v2, Lcom/reandroid/dex/ins/Opcode;->THROW:Lcom/reandroid/dex/ins/Opcode;

    const/16 v1, 0x27

    .line 442
    aput-object v2, v29, v1

    .line 443
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x28

    const-string v4, "goto"

    invoke-direct {v1, v2, v13, v4, v10}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->GOTO:Lcom/reandroid/dex/ins/Opcode;

    .line 444
    aput-object v1, v29, v2

    .line 445
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x29

    const-string v4, "goto/16"

    invoke-direct {v1, v2, v14, v4, v10}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->GOTO_16:Lcom/reandroid/dex/ins/Opcode;

    .line 446
    aput-object v1, v29, v2

    .line 447
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x2a

    const-string v4, "goto/32"

    const/4 v13, 0x6

    invoke-direct {v1, v2, v13, v4, v10}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->GOTO_32:Lcom/reandroid/dex/ins/Opcode;

    .line 448
    aput-object v1, v29, v2

    .line 449
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$FormatPackedSwitch;

    invoke-direct {v2}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatPackedSwitch;-><init>()V

    const/16 v4, 0x2b

    const-string v6, "packed-switch"

    invoke-direct {v1, v4, v13, v6, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->PACKED_SWITCH:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x2b

    .line 450
    aput-object v1, v29, v2

    .line 451
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$FormatSparseSwitch;

    invoke-direct {v2}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatSparseSwitch;-><init>()V

    const/16 v4, 0x2c

    const-string v6, "sparse-switch"

    invoke-direct {v1, v4, v13, v6, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SPARSE_SWITCH:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x2c

    .line 452
    aput-object v1, v29, v2

    .line 453
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x2d

    const-string v4, "cmpl-float"

    invoke-direct {v1, v2, v14, v4, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->CMPL_FLOAT:Lcom/reandroid/dex/ins/Opcode;

    .line 454
    aput-object v1, v29, v2

    .line 455
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x2e

    const-string v4, "cmpg-float"

    invoke-direct {v1, v2, v14, v4, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->CMPG_FLOAT:Lcom/reandroid/dex/ins/Opcode;

    .line 456
    aput-object v1, v29, v2

    .line 457
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8_READ8W_READ8W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x2f

    const-string v6, "cmpl-double"

    invoke-direct {v1, v4, v14, v6, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->CMPL_DOUBLE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x2f

    .line 459
    aput-object v1, v29, v2

    .line 460
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8_READ8W_READ8W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x30

    const-string v6, "cmpg-double"

    invoke-direct {v1, v4, v14, v6, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->CMPG_DOUBLE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x30

    .line 462
    aput-object v1, v29, v2

    .line 463
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8_READ8W_READ8W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x31

    const-string v6, "cmp-long"

    invoke-direct {v1, v4, v14, v6, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->CMP_LONG:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x31

    .line 465
    aput-object v1, v29, v2

    .line 466
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x32

    const-string v4, "if-eq"

    invoke-direct {v1, v2, v14, v4, v15}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IF_EQ:Lcom/reandroid/dex/ins/Opcode;

    .line 467
    aput-object v1, v29, v2

    .line 468
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x33

    const-string v4, "if-ne"

    invoke-direct {v1, v2, v14, v4, v15}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IF_NE:Lcom/reandroid/dex/ins/Opcode;

    .line 469
    aput-object v1, v29, v2

    .line 470
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x34

    const-string v4, "if-lt"

    invoke-direct {v1, v2, v14, v4, v15}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IF_LT:Lcom/reandroid/dex/ins/Opcode;

    .line 471
    aput-object v1, v29, v2

    .line 472
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x35

    const-string v4, "if-ge"

    invoke-direct {v1, v2, v14, v4, v15}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IF_GE:Lcom/reandroid/dex/ins/Opcode;

    .line 473
    aput-object v1, v29, v2

    .line 474
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x36

    const-string v4, "if-gt"

    invoke-direct {v1, v2, v14, v4, v15}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IF_GT:Lcom/reandroid/dex/ins/Opcode;

    .line 475
    aput-object v1, v29, v2

    .line 476
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x37

    const-string v4, "if-le"

    invoke-direct {v1, v2, v14, v4, v15}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IF_LE:Lcom/reandroid/dex/ins/Opcode;

    .line 477
    aput-object v1, v29, v2

    .line 478
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x38

    const-string v4, "if-eqz"

    move-object/from16 v6, v38

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IF_EQZ:Lcom/reandroid/dex/ins/Opcode;

    .line 479
    aput-object v1, v29, v2

    .line 480
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x39

    const-string v4, "if-nez"

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IF_NEZ:Lcom/reandroid/dex/ins/Opcode;

    .line 481
    aput-object v1, v29, v2

    .line 482
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x3a

    const-string v4, "if-ltz"

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IF_LTZ:Lcom/reandroid/dex/ins/Opcode;

    .line 483
    aput-object v1, v29, v2

    .line 484
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x3b

    const-string v4, "if-gez"

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IF_GEZ:Lcom/reandroid/dex/ins/Opcode;

    .line 485
    aput-object v1, v29, v2

    .line 486
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x3c

    const-string v4, "if-gtz"

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IF_GTZ:Lcom/reandroid/dex/ins/Opcode;

    .line 487
    aput-object v1, v29, v2

    .line 488
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x3d

    const-string v4, "if-lez"

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IF_LEZ:Lcom/reandroid/dex/ins/Opcode;

    .line 489
    aput-object v1, v29, v2

    .line 490
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x44

    const-string v4, "aget"

    invoke-direct {v1, v2, v14, v4, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->AGET:Lcom/reandroid/dex/ins/Opcode;

    .line 491
    aput-object v1, v29, v2

    .line 492
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8W_READ8_READ8:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x45

    const-string v6, "aget-wide"

    invoke-direct {v1, v4, v14, v6, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->AGET_WIDE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x45

    .line 494
    aput-object v1, v29, v2

    .line 495
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x46

    const-string v4, "aget-object"

    invoke-direct {v1, v2, v14, v4, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->AGET_OBJECT:Lcom/reandroid/dex/ins/Opcode;

    .line 496
    aput-object v1, v29, v2

    .line 497
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x47

    const-string v4, "aget-boolean"

    invoke-direct {v1, v2, v14, v4, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->AGET_BOOLEAN:Lcom/reandroid/dex/ins/Opcode;

    .line 498
    aput-object v1, v29, v2

    .line 499
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x48

    const-string v4, "aget-byte"

    invoke-direct {v1, v2, v14, v4, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->AGET_BYTE:Lcom/reandroid/dex/ins/Opcode;

    .line 500
    aput-object v1, v29, v2

    .line 501
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x49

    const-string v4, "aget-char"

    invoke-direct {v1, v2, v14, v4, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->AGET_CHAR:Lcom/reandroid/dex/ins/Opcode;

    .line 502
    aput-object v1, v29, v2

    .line 503
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x4a

    const-string v4, "aget-short"

    invoke-direct {v1, v2, v14, v4, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->AGET_SHORT:Lcom/reandroid/dex/ins/Opcode;

    .line 504
    aput-object v1, v29, v2

    .line 505
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x4b

    const-string v4, "aput"

    move-object/from16 v6, v37

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->APUT:Lcom/reandroid/dex/ins/Opcode;

    .line 506
    aput-object v1, v29, v2

    .line 507
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format23xAput;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->READ8W_READ8_READ8:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format23xAput;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x4c

    const-string v7, "aput-wide"

    invoke-direct {v1, v4, v14, v7, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->APUT_WIDE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x4c

    .line 509
    aput-object v1, v29, v2

    .line 510
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x4d

    const-string v4, "aput-object"

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->APUT_OBJECT:Lcom/reandroid/dex/ins/Opcode;

    .line 511
    aput-object v1, v29, v2

    .line 512
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x4e

    const-string v4, "aput-boolean"

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->APUT_BOOLEAN:Lcom/reandroid/dex/ins/Opcode;

    .line 513
    aput-object v1, v29, v2

    .line 514
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x4f

    const-string v4, "aput-byte"

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->APUT_BYTE:Lcom/reandroid/dex/ins/Opcode;

    .line 515
    aput-object v1, v29, v2

    .line 516
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x50

    const-string v4, "aput-char"

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->APUT_CHAR:Lcom/reandroid/dex/ins/Opcode;

    .line 517
    aput-object v1, v29, v2

    .line 518
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x51

    const-string v4, "aput-short"

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->APUT_SHORT:Lcom/reandroid/dex/ins/Opcode;

    .line 519
    aput-object v1, v29, v2

    .line 520
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x52

    const-string v4, "iget"

    move-object/from16 v6, v36

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IGET:Lcom/reandroid/dex/ins/Opcode;

    .line 521
    aput-object v1, v29, v2

    .line 522
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format22c;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    sget-object v7, Lcom/reandroid/dex/common/OperandType;->FIELD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v2, v4, v7}, Lcom/reandroid/dex/ins/OpcodeFormat$Format22c;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    const/16 v4, 0x53

    const-string v7, "iget-wide"

    invoke-direct {v1, v4, v14, v7, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IGET_WIDE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x53

    .line 524
    aput-object v1, v29, v2

    .line 525
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x54

    const-string v4, "iget-object"

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IGET_OBJECT:Lcom/reandroid/dex/ins/Opcode;

    .line 526
    aput-object v1, v29, v2

    .line 527
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x55

    const-string v4, "iget-boolean"

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IGET_BOOLEAN:Lcom/reandroid/dex/ins/Opcode;

    .line 528
    aput-object v1, v29, v2

    .line 529
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x56

    const-string v4, "iget-byte"

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IGET_BYTE:Lcom/reandroid/dex/ins/Opcode;

    .line 530
    aput-object v1, v29, v2

    .line 531
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x57

    const-string v4, "iget-char"

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IGET_CHAR:Lcom/reandroid/dex/ins/Opcode;

    .line 532
    aput-object v1, v29, v2

    .line 533
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x58

    const-string v4, "iget-short"

    invoke-direct {v1, v2, v14, v4, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IGET_SHORT:Lcom/reandroid/dex/ins/Opcode;

    .line 534
    aput-object v1, v29, v2

    .line 535
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x59

    const-string v4, "iput"

    move-object/from16 v7, v28

    invoke-direct {v1, v2, v14, v4, v7}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IPUT:Lcom/reandroid/dex/ins/Opcode;

    .line 536
    aput-object v1, v29, v2

    .line 537
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format22c;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->READ4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    sget-object v8, Lcom/reandroid/dex/common/OperandType;->FIELD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v2, v4, v8}, Lcom/reandroid/dex/ins/OpcodeFormat$Format22c;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    const/16 v4, 0x5a

    const-string v8, "iput-wide"

    invoke-direct {v1, v4, v14, v8, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IPUT_WIDE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x5a

    .line 539
    aput-object v1, v29, v2

    .line 540
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x5b

    const-string v4, "iput-object"

    invoke-direct {v1, v2, v14, v4, v7}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IPUT_OBJECT:Lcom/reandroid/dex/ins/Opcode;

    .line 541
    aput-object v1, v29, v2

    .line 542
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x5c

    const-string v4, "iput-boolean"

    invoke-direct {v1, v2, v14, v4, v7}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IPUT_BOOLEAN:Lcom/reandroid/dex/ins/Opcode;

    .line 543
    aput-object v1, v29, v2

    .line 544
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x5d

    const-string v4, "iput-byte"

    invoke-direct {v1, v2, v14, v4, v7}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IPUT_BYTE:Lcom/reandroid/dex/ins/Opcode;

    .line 545
    aput-object v1, v29, v2

    .line 546
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x5e

    const-string v4, "iput-char"

    invoke-direct {v1, v2, v14, v4, v7}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IPUT_CHAR:Lcom/reandroid/dex/ins/Opcode;

    .line 547
    aput-object v1, v29, v2

    .line 548
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x5f

    const-string v4, "iput-short"

    invoke-direct {v1, v2, v14, v4, v7}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IPUT_SHORT:Lcom/reandroid/dex/ins/Opcode;

    .line 549
    aput-object v1, v29, v2

    .line 550
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x60

    const-string v4, "sget"

    move-object/from16 v8, v25

    invoke-direct {v1, v2, v14, v4, v8}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SGET:Lcom/reandroid/dex/ins/Opcode;

    .line 551
    aput-object v1, v29, v2

    .line 552
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8W:Lcom/reandroid/dex/common/RegisterFormat;

    sget-object v10, Lcom/reandroid/dex/common/OperandType;->FIELD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v2, v4, v10}, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    const/16 v4, 0x61

    const-string v10, "sget-wide"

    invoke-direct {v1, v4, v14, v10, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SGET_WIDE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x61

    .line 554
    aput-object v1, v29, v2

    .line 555
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x62

    const-string v4, "sget-object"

    invoke-direct {v1, v2, v14, v4, v8}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SGET_OBJECT:Lcom/reandroid/dex/ins/Opcode;

    .line 556
    aput-object v1, v29, v2

    .line 557
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x63

    const-string v4, "sget-boolean"

    invoke-direct {v1, v2, v14, v4, v8}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SGET_BOOLEAN:Lcom/reandroid/dex/ins/Opcode;

    .line 558
    aput-object v1, v29, v2

    .line 559
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x64

    const-string v4, "sget-byte"

    invoke-direct {v1, v2, v14, v4, v8}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SGET_BYTE:Lcom/reandroid/dex/ins/Opcode;

    .line 560
    aput-object v1, v29, v2

    .line 561
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x65

    const-string v4, "sget-char"

    invoke-direct {v1, v2, v14, v4, v8}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SGET_CHAR:Lcom/reandroid/dex/ins/Opcode;

    .line 562
    aput-object v1, v29, v2

    .line 563
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x66

    const-string v4, "sget-short"

    invoke-direct {v1, v2, v14, v4, v8}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SGET_SHORT:Lcom/reandroid/dex/ins/Opcode;

    .line 564
    aput-object v1, v29, v2

    .line 565
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x67

    const-string v4, "sput"

    move-object/from16 v10, v24

    invoke-direct {v1, v2, v14, v4, v10}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SPUT:Lcom/reandroid/dex/ins/Opcode;

    .line 566
    aput-object v1, v29, v2

    .line 567
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->READ8W:Lcom/reandroid/dex/common/RegisterFormat;

    sget-object v11, Lcom/reandroid/dex/common/OperandType;->FIELD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v2, v4, v11}, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    const/16 v4, 0x68

    const-string v11, "sput-wide"

    invoke-direct {v1, v4, v14, v11, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SPUT_WIDE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x68

    .line 569
    aput-object v1, v29, v2

    .line 570
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x69

    const-string v4, "sput-object"

    invoke-direct {v1, v2, v14, v4, v10}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SPUT_OBJECT:Lcom/reandroid/dex/ins/Opcode;

    .line 571
    aput-object v1, v29, v2

    .line 572
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x6a

    const-string v4, "sput-boolean"

    invoke-direct {v1, v2, v14, v4, v10}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SPUT_BOOLEAN:Lcom/reandroid/dex/ins/Opcode;

    .line 573
    aput-object v1, v29, v2

    .line 574
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x6b

    const-string v4, "sput-byte"

    invoke-direct {v1, v2, v14, v4, v10}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SPUT_BYTE:Lcom/reandroid/dex/ins/Opcode;

    .line 575
    aput-object v1, v29, v2

    .line 576
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x6c

    const-string v4, "sput-char"

    invoke-direct {v1, v2, v14, v4, v10}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SPUT_CHAR:Lcom/reandroid/dex/ins/Opcode;

    .line 577
    aput-object v1, v29, v2

    .line 578
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x6d

    const-string v4, "sput-short"

    invoke-direct {v1, v2, v14, v4, v10}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SPUT_SHORT:Lcom/reandroid/dex/ins/Opcode;

    .line 579
    aput-object v1, v29, v2

    .line 580
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x6e

    const-string v4, "invoke-virtual"

    move-object/from16 v11, v26

    const/4 v13, 0x6

    invoke-direct {v1, v2, v13, v4, v11}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INVOKE_VIRTUAL:Lcom/reandroid/dex/ins/Opcode;

    .line 581
    aput-object v1, v29, v2

    .line 582
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x6f

    const-string v4, "invoke-super"

    invoke-direct {v1, v2, v13, v4, v11}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INVOKE_SUPER:Lcom/reandroid/dex/ins/Opcode;

    .line 583
    aput-object v1, v29, v2

    .line 584
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x70

    const-string v4, "invoke-direct"

    invoke-direct {v1, v2, v13, v4, v11}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INVOKE_DIRECT:Lcom/reandroid/dex/ins/Opcode;

    .line 585
    aput-object v1, v29, v2

    .line 586
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x71

    const-string v4, "invoke-static"

    invoke-direct {v1, v2, v13, v4, v11}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INVOKE_STATIC:Lcom/reandroid/dex/ins/Opcode;

    .line 587
    aput-object v1, v29, v2

    .line 588
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x72

    const-string v4, "invoke-interface"

    invoke-direct {v1, v2, v13, v4, v11}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INVOKE_INTERFACE:Lcom/reandroid/dex/ins/Opcode;

    .line 589
    aput-object v1, v29, v2

    .line 590
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x73

    const-string v4, "return-void-no-barrier"

    const/4 v13, 0x2

    invoke-direct {v1, v2, v13, v4, v0}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->RETURN_VOID_NO_BARRIER:Lcom/reandroid/dex/ins/Opcode;

    .line 591
    aput-object v1, v29, v2

    .line 592
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x74

    const-string v4, "invoke-virtual/range"

    move-object/from16 v13, v27

    const/4 v15, 0x6

    invoke-direct {v1, v2, v15, v4, v13}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INVOKE_VIRTUAL_RANGE:Lcom/reandroid/dex/ins/Opcode;

    .line 593
    aput-object v1, v29, v2

    .line 594
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x75

    const-string v4, "invoke-super/range"

    invoke-direct {v1, v2, v15, v4, v13}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INVOKE_SUPER_RANGE:Lcom/reandroid/dex/ins/Opcode;

    .line 595
    aput-object v1, v29, v2

    .line 596
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x76

    const-string v4, "invoke-direct/range"

    invoke-direct {v1, v2, v15, v4, v13}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INVOKE_DIRECT_RANGE:Lcom/reandroid/dex/ins/Opcode;

    .line 597
    aput-object v1, v29, v2

    .line 598
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x77

    const-string v4, "invoke-static/range"

    invoke-direct {v1, v2, v15, v4, v13}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INVOKE_STATIC_RANGE:Lcom/reandroid/dex/ins/Opcode;

    .line 599
    aput-object v1, v29, v2

    .line 600
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x78

    const-string v4, "invoke-interface/range"

    invoke-direct {v1, v2, v15, v4, v13}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INVOKE_INTERFACE_RANGE:Lcom/reandroid/dex/ins/Opcode;

    .line 601
    aput-object v1, v29, v2

    .line 602
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x7b

    const-string v4, "neg-int"

    const/4 v15, 0x2

    invoke-direct {v1, v2, v15, v4, v3}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->NEG_INT:Lcom/reandroid/dex/ins/Opcode;

    .line 603
    aput-object v1, v29, v2

    .line 604
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x7c

    const-string v4, "not-int"

    invoke-direct {v1, v2, v15, v4, v3}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->NOT_INT:Lcom/reandroid/dex/ins/Opcode;

    .line 605
    aput-object v1, v29, v2

    .line 606
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4W_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x7d

    move/from16 v24, v9

    const-string v9, "neg-long"

    invoke-direct {v1, v4, v15, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->NEG_LONG:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x7d

    .line 608
    aput-object v1, v29, v2

    .line 609
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4W_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x7e

    const-string v9, "not-long"

    invoke-direct {v1, v4, v15, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->NOT_LONG:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x7e

    .line 611
    aput-object v1, v29, v2

    .line 612
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x7f

    const-string v4, "neg-float"

    invoke-direct {v1, v2, v15, v4, v3}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->NEG_FLOAT:Lcom/reandroid/dex/ins/Opcode;

    .line 613
    aput-object v1, v29, v2

    .line 614
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4W_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x80

    const-string v9, "neg-double"

    invoke-direct {v1, v4, v15, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->NEG_DOUBLE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x80

    .line 616
    aput-object v1, v29, v2

    .line 617
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x81

    const-string v9, "int-to-long"

    invoke-direct {v1, v4, v15, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INT_TO_LONG:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x81

    .line 619
    aput-object v1, v29, v2

    .line 620
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x82

    const-string v4, "int-to-float"

    invoke-direct {v1, v2, v15, v4, v3}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INT_TO_FLOAT:Lcom/reandroid/dex/ins/Opcode;

    .line 621
    aput-object v1, v29, v2

    .line 622
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x83

    const-string v9, "int-to-double"

    invoke-direct {v1, v4, v15, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INT_TO_DOUBLE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x83

    .line 624
    aput-object v1, v29, v2

    .line 625
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x84

    const-string v9, "long-to-int"

    invoke-direct {v1, v4, v15, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->LONG_TO_INT:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x84

    .line 627
    aput-object v1, v29, v2

    .line 628
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x85

    const-string v9, "long-to-float"

    invoke-direct {v1, v4, v15, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->LONG_TO_FLOAT:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x85

    .line 630
    aput-object v1, v29, v2

    .line 631
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4W_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x86

    const-string v9, "long-to-double"

    invoke-direct {v1, v4, v15, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->LONG_TO_DOUBLE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x86

    .line 633
    aput-object v1, v29, v2

    .line 634
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x87

    const-string v4, "float-to-int"

    invoke-direct {v1, v2, v15, v4, v3}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->FLOAT_TO_INT:Lcom/reandroid/dex/ins/Opcode;

    .line 635
    aput-object v1, v29, v2

    .line 636
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x88

    const-string v9, "float-to-long"

    invoke-direct {v1, v4, v15, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->FLOAT_TO_LONG:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x88

    .line 638
    aput-object v1, v29, v2

    .line 639
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x89

    const-string v9, "float-to-double"

    invoke-direct {v1, v4, v15, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->FLOAT_TO_DOUBLE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x89

    .line 641
    aput-object v1, v29, v2

    .line 642
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x8a

    const-string v9, "double-to-int"

    invoke-direct {v1, v4, v15, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->DOUBLE_TO_INT:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x8a

    .line 644
    aput-object v1, v29, v2

    .line 645
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4W_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x8b

    const-string v9, "double-to-long"

    invoke-direct {v1, v4, v15, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->DOUBLE_TO_LONG:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x8b

    .line 647
    aput-object v1, v29, v2

    .line 648
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v4, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v4, 0x8c

    const-string v9, "double-to-float"

    invoke-direct {v1, v4, v15, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->DOUBLE_TO_FLOAT:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x8c

    .line 650
    aput-object v1, v29, v2

    .line 651
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x8d

    const-string v4, "int-to-byte"

    invoke-direct {v1, v2, v15, v4, v3}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INT_TO_BYTE:Lcom/reandroid/dex/ins/Opcode;

    .line 652
    aput-object v1, v29, v2

    .line 653
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x8e

    const-string v4, "int-to-char"

    invoke-direct {v1, v2, v15, v4, v3}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INT_TO_CHAR:Lcom/reandroid/dex/ins/Opcode;

    .line 654
    aput-object v1, v29, v2

    .line 655
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x8f

    const-string v4, "int-to-short"

    invoke-direct {v1, v2, v15, v4, v3}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INT_TO_SHORT:Lcom/reandroid/dex/ins/Opcode;

    .line 656
    aput-object v1, v29, v2

    .line 657
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x90

    const-string v3, "add-int"

    invoke-direct {v1, v2, v14, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->ADD_INT:Lcom/reandroid/dex/ins/Opcode;

    .line 658
    aput-object v1, v29, v2

    .line 659
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x91

    const-string v3, "sub-int"

    invoke-direct {v1, v2, v14, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SUB_INT:Lcom/reandroid/dex/ins/Opcode;

    .line 660
    aput-object v1, v29, v2

    .line 661
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x92

    const-string v3, "mul-int"

    invoke-direct {v1, v2, v14, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->MUL_INT:Lcom/reandroid/dex/ins/Opcode;

    .line 662
    aput-object v1, v29, v2

    .line 663
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x93

    const-string v3, "div-int"

    invoke-direct {v1, v2, v14, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->DIV_INT:Lcom/reandroid/dex/ins/Opcode;

    .line 664
    aput-object v1, v29, v2

    .line 665
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x94

    const-string v3, "rem-int"

    invoke-direct {v1, v2, v14, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->REM_INT:Lcom/reandroid/dex/ins/Opcode;

    .line 666
    aput-object v1, v29, v2

    .line 667
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x95

    const-string v3, "and-int"

    invoke-direct {v1, v2, v14, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->AND_INT:Lcom/reandroid/dex/ins/Opcode;

    .line 668
    aput-object v1, v29, v2

    .line 669
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x96

    const-string v3, "or-int"

    invoke-direct {v1, v2, v14, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->OR_INT:Lcom/reandroid/dex/ins/Opcode;

    .line 670
    aput-object v1, v29, v2

    .line 671
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x97

    const-string v3, "xor-int"

    invoke-direct {v1, v2, v14, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->XOR_INT:Lcom/reandroid/dex/ins/Opcode;

    .line 672
    aput-object v1, v29, v2

    .line 673
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x98

    const-string v3, "shl-int"

    invoke-direct {v1, v2, v14, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SHL_INT:Lcom/reandroid/dex/ins/Opcode;

    .line 674
    aput-object v1, v29, v2

    .line 675
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x99

    const-string v3, "shr-int"

    invoke-direct {v1, v2, v14, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SHR_INT:Lcom/reandroid/dex/ins/Opcode;

    .line 676
    aput-object v1, v29, v2

    .line 677
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x9a

    const-string v3, "ushr-int"

    invoke-direct {v1, v2, v14, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->USHR_INT:Lcom/reandroid/dex/ins/Opcode;

    .line 678
    aput-object v1, v29, v2

    .line 679
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x9b

    const-string v3, "add-long"

    move-object/from16 v4, v23

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->ADD_LONG:Lcom/reandroid/dex/ins/Opcode;

    .line 680
    aput-object v1, v29, v2

    .line 681
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x9c

    const-string v3, "sub-long"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SUB_LONG:Lcom/reandroid/dex/ins/Opcode;

    .line 682
    aput-object v1, v29, v2

    .line 683
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x9d

    const-string v3, "mul-long"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->MUL_LONG:Lcom/reandroid/dex/ins/Opcode;

    .line 684
    aput-object v1, v29, v2

    .line 685
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x9e

    const-string v3, "div-long"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->DIV_LONG:Lcom/reandroid/dex/ins/Opcode;

    .line 686
    aput-object v1, v29, v2

    .line 687
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0x9f

    const-string v3, "rem-long"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->REM_LONG:Lcom/reandroid/dex/ins/Opcode;

    .line 688
    aput-object v1, v29, v2

    .line 689
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xa0

    const-string v3, "and-long"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->AND_LONG:Lcom/reandroid/dex/ins/Opcode;

    .line 690
    aput-object v1, v29, v2

    .line 691
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xa1

    const-string v3, "or-long"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->OR_LONG:Lcom/reandroid/dex/ins/Opcode;

    .line 692
    aput-object v1, v29, v2

    .line 693
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xa2

    const-string v3, "xor-long"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->XOR_LONG:Lcom/reandroid/dex/ins/Opcode;

    .line 694
    aput-object v1, v29, v2

    .line 695
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;

    sget-object v3, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8W_READ8W_READ8:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v3}, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v3, 0xa3

    const-string v9, "shl-long"

    invoke-direct {v1, v3, v14, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SHL_LONG:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xa3

    .line 697
    aput-object v1, v29, v2

    .line 698
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;

    sget-object v3, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8W_READ8W_READ8:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v3}, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v3, 0xa4

    const-string v9, "shr-long"

    invoke-direct {v1, v3, v14, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SHR_LONG:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xa4

    .line 700
    aput-object v1, v29, v2

    .line 701
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;

    sget-object v3, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8W_READ8W_READ8:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v3}, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v3, 0xa5

    const-string v9, "ushr-long"

    invoke-direct {v1, v3, v14, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->USHR_LONG:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xa5

    .line 703
    aput-object v1, v29, v2

    .line 704
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xa6

    const-string v3, "add-float"

    invoke-direct {v1, v2, v14, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->ADD_FLOAT:Lcom/reandroid/dex/ins/Opcode;

    .line 705
    aput-object v1, v29, v2

    .line 706
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xa7

    const-string v3, "sub-float"

    invoke-direct {v1, v2, v14, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SUB_FLOAT:Lcom/reandroid/dex/ins/Opcode;

    .line 707
    aput-object v1, v29, v2

    .line 708
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xa8

    const-string v3, "mul-float"

    invoke-direct {v1, v2, v14, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->MUL_FLOAT:Lcom/reandroid/dex/ins/Opcode;

    .line 709
    aput-object v1, v29, v2

    .line 710
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xa9

    const-string v3, "div-float"

    invoke-direct {v1, v2, v14, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->DIV_FLOAT:Lcom/reandroid/dex/ins/Opcode;

    .line 711
    aput-object v1, v29, v2

    .line 712
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xaa

    const-string v3, "rem-float"

    invoke-direct {v1, v2, v14, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->REM_FLOAT:Lcom/reandroid/dex/ins/Opcode;

    .line 713
    aput-object v1, v29, v2

    .line 714
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xab

    const-string v3, "add-double"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->ADD_DOUBLE:Lcom/reandroid/dex/ins/Opcode;

    .line 715
    aput-object v1, v29, v2

    .line 716
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xac

    const-string v3, "sub-double"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SUB_DOUBLE:Lcom/reandroid/dex/ins/Opcode;

    .line 717
    aput-object v1, v29, v2

    .line 718
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xad

    const-string v3, "mul-double"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->MUL_DOUBLE:Lcom/reandroid/dex/ins/Opcode;

    .line 719
    aput-object v1, v29, v2

    .line 720
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xae

    const-string v3, "div-double"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->DIV_DOUBLE:Lcom/reandroid/dex/ins/Opcode;

    .line 721
    aput-object v1, v29, v2

    .line 722
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xaf

    const-string v3, "rem-double"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->REM_DOUBLE:Lcom/reandroid/dex/ins/Opcode;

    .line 723
    aput-object v1, v29, v2

    .line 724
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xb0

    const-string v3, "add-int/2addr"

    move-object/from16 v4, v22

    const/4 v15, 0x2

    invoke-direct {v1, v2, v15, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->ADD_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 725
    aput-object v1, v29, v2

    .line 726
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xb1

    const-string v3, "sub-int/2addr"

    invoke-direct {v1, v2, v15, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SUB_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 727
    aput-object v1, v29, v2

    .line 728
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xb2

    const-string v3, "mul-int/2addr"

    invoke-direct {v1, v2, v15, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->MUL_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 729
    aput-object v1, v29, v2

    .line 730
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xb3

    const-string v3, "div-int/2addr"

    invoke-direct {v1, v2, v15, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->DIV_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 731
    aput-object v1, v29, v2

    .line 732
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xb4

    const-string v3, "rem-int/2addr"

    invoke-direct {v1, v2, v15, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->REM_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 733
    aput-object v1, v29, v2

    .line 734
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xb5

    const-string v3, "and-int/2addr"

    invoke-direct {v1, v2, v15, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->AND_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 735
    aput-object v1, v29, v2

    .line 736
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xb6

    const-string v3, "or-int/2addr"

    invoke-direct {v1, v2, v15, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->OR_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 737
    aput-object v1, v29, v2

    .line 738
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xb7

    const-string v3, "xor-int/2addr"

    invoke-direct {v1, v2, v15, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->XOR_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 739
    aput-object v1, v29, v2

    .line 740
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xb8

    const-string v3, "shl-int/2addr"

    invoke-direct {v1, v2, v15, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SHL_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 741
    aput-object v1, v29, v2

    .line 742
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xb9

    const-string v3, "shr-int/2addr"

    invoke-direct {v1, v2, v15, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SHR_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 743
    aput-object v1, v29, v2

    .line 744
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xba

    const-string v3, "ushr-int/2addr"

    invoke-direct {v1, v2, v15, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->USHR_INT_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 745
    aput-object v1, v29, v2

    .line 746
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xbb

    const-string v3, "add-long/2addr"

    move-object/from16 v5, v21

    invoke-direct {v1, v2, v15, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->ADD_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 747
    aput-object v1, v29, v2

    .line 748
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xbc

    const-string v3, "sub-long/2addr"

    invoke-direct {v1, v2, v15, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SUB_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 749
    aput-object v1, v29, v2

    .line 750
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;

    sget-object v3, Lcom/reandroid/dex/common/RegisterFormat;->RW4W_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v2, v3}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    const/16 v3, 0xbd

    const-string v9, "mul-long/2addr"

    invoke-direct {v1, v3, v15, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->MUL_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xbd

    .line 752
    aput-object v1, v29, v2

    .line 753
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xbe

    const-string v3, "div-long/2addr"

    invoke-direct {v1, v2, v15, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->DIV_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 754
    aput-object v1, v29, v2

    .line 755
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xbf

    const-string v3, "rem-long/2addr"

    invoke-direct {v1, v2, v15, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->REM_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 756
    aput-object v1, v29, v2

    .line 757
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xc0

    const-string v3, "and-long/2addr"

    invoke-direct {v1, v2, v15, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->AND_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 758
    aput-object v1, v29, v2

    .line 759
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xc1

    const-string v3, "or-long/2addr"

    move-object/from16 v9, v20

    invoke-direct {v1, v2, v15, v3, v9}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->OR_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 760
    aput-object v1, v29, v2

    .line 761
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xc2

    const-string v3, "xor-long/2addr"

    invoke-direct {v1, v2, v15, v3, v9}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->XOR_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 762
    aput-object v1, v29, v2

    .line 763
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xc3

    const-string v3, "shl-long/2addr"

    invoke-direct {v1, v2, v15, v3, v9}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SHL_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 764
    aput-object v1, v29, v2

    .line 765
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xc4

    const-string v3, "shr-long/2addr"

    invoke-direct {v1, v2, v15, v3, v9}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SHR_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 766
    aput-object v1, v29, v2

    .line 767
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xc5

    const-string v3, "ushr-long/2addr"

    invoke-direct {v1, v2, v15, v3, v9}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->USHR_LONG_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 768
    aput-object v1, v29, v2

    .line 769
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xc6

    const-string v3, "add-float/2addr"

    invoke-direct {v1, v2, v15, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->ADD_FLOAT_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 770
    aput-object v1, v29, v2

    .line 771
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xc7

    const-string v3, "sub-float/2addr"

    invoke-direct {v1, v2, v15, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SUB_FLOAT_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 772
    aput-object v1, v29, v2

    .line 773
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xc8

    const-string v3, "mul-float/2addr"

    invoke-direct {v1, v2, v15, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->MUL_FLOAT_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 774
    aput-object v1, v29, v2

    .line 775
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xc9

    const-string v3, "div-float/2addr"

    invoke-direct {v1, v2, v15, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->DIV_FLOAT_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 776
    aput-object v1, v29, v2

    .line 777
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xca

    const-string v3, "rem-float/2addr"

    invoke-direct {v1, v2, v15, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->REM_FLOAT_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 778
    aput-object v1, v29, v2

    .line 779
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xcb

    const-string v3, "add-double/2addr"

    invoke-direct {v1, v2, v15, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->ADD_DOUBLE_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 780
    aput-object v1, v29, v2

    .line 781
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xcc

    const-string v3, "sub-double/2addr"

    invoke-direct {v1, v2, v15, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SUB_DOUBLE_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 782
    aput-object v1, v29, v2

    .line 783
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xcd

    const-string v3, "mul-double/2addr"

    invoke-direct {v1, v2, v15, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->MUL_DOUBLE_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 784
    aput-object v1, v29, v2

    .line 785
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xce

    const-string v3, "div-double/2addr"

    invoke-direct {v1, v2, v15, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->DIV_DOUBLE_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 786
    aput-object v1, v29, v2

    .line 787
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xcf

    const-string v3, "rem-double/2addr"

    invoke-direct {v1, v2, v15, v3, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->REM_DOUBLE_2ADDR:Lcom/reandroid/dex/ins/Opcode;

    .line 788
    aput-object v1, v29, v2

    .line 789
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xd0

    const-string v3, "add-int/lit16"

    move-object/from16 v4, v19

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->ADD_INT_LIT16:Lcom/reandroid/dex/ins/Opcode;

    .line 790
    aput-object v1, v29, v2

    .line 791
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xd1

    const-string v3, "rsub-int"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->RSUB_INT:Lcom/reandroid/dex/ins/Opcode;

    .line 792
    aput-object v1, v29, v2

    .line 793
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xd2

    const-string v3, "mul-int/lit16"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->MUL_INT_LIT16:Lcom/reandroid/dex/ins/Opcode;

    .line 794
    aput-object v1, v29, v2

    .line 795
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xd3

    const-string v3, "div-int/lit16"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->DIV_INT_LIT16:Lcom/reandroid/dex/ins/Opcode;

    .line 796
    aput-object v1, v29, v2

    .line 797
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xd4

    const-string v3, "rem-int/lit16"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->REM_INT_LIT16:Lcom/reandroid/dex/ins/Opcode;

    .line 798
    aput-object v1, v29, v2

    .line 799
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xd5

    const-string v3, "and-int/lit16"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->AND_INT_LIT16:Lcom/reandroid/dex/ins/Opcode;

    .line 800
    aput-object v1, v29, v2

    .line 801
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xd6

    const-string v3, "or-int/lit16"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->OR_INT_LIT16:Lcom/reandroid/dex/ins/Opcode;

    .line 802
    aput-object v1, v29, v2

    .line 803
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xd7

    const-string v3, "xor-int/lit16"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->XOR_INT_LIT16:Lcom/reandroid/dex/ins/Opcode;

    .line 804
    aput-object v1, v29, v2

    .line 806
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xd8

    const-string v3, "add-int/lit8"

    move-object/from16 v4, v17

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->ADD_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;

    .line 807
    aput-object v1, v29, v2

    .line 808
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xd9

    const-string v3, "rsub-int/lit8"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->RSUB_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;

    .line 809
    aput-object v1, v29, v2

    .line 810
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xda

    const-string v3, "mul-int/lit8"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->MUL_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;

    .line 811
    aput-object v1, v29, v2

    .line 812
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xdb

    const-string v3, "div-int/lit8"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->DIV_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;

    .line 813
    aput-object v1, v29, v2

    .line 814
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xdc

    const-string v3, "rem-int/lit8"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->REM_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;

    .line 815
    aput-object v1, v29, v2

    .line 816
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xdd

    const-string v3, "and-int/lit8"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->AND_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;

    .line 817
    aput-object v1, v29, v2

    .line 818
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xde

    const-string v3, "or-int/lit8"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->OR_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;

    .line 819
    aput-object v1, v29, v2

    .line 820
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xdf

    const-string v3, "xor-int/lit8"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->XOR_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;

    .line 821
    aput-object v1, v29, v2

    .line 822
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xe0

    const-string v3, "shl-int/lit8"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SHL_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;

    .line 823
    aput-object v1, v29, v2

    .line 824
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xe1

    const-string v3, "shr-int/lit8"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SHR_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;

    .line 825
    aput-object v1, v29, v2

    .line 826
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xe2

    const-string v3, "ushr-int/lit8"

    invoke-direct {v1, v2, v14, v3, v4}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->USHR_INT_LIT8:Lcom/reandroid/dex/ins/Opcode;

    .line 827
    aput-object v1, v29, v2

    .line 828
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xe3

    const-string v3, "iget-volatile"

    invoke-direct {v1, v2, v14, v3, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IGET_VOLATILE:Lcom/reandroid/dex/ins/Opcode;

    .line 829
    aput-object v1, v29, v2

    .line 830
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xe4

    const-string v3, "iput-volatile"

    invoke-direct {v1, v2, v14, v3, v7}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IPUT_VOLATILE:Lcom/reandroid/dex/ins/Opcode;

    .line 831
    aput-object v1, v29, v2

    .line 832
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xe5

    const-string v3, "sget-volatile"

    invoke-direct {v1, v2, v14, v3, v8}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SGET_VOLATILE:Lcom/reandroid/dex/ins/Opcode;

    .line 833
    aput-object v1, v29, v2

    .line 834
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xe6

    const-string v3, "sput-volatile"

    invoke-direct {v1, v2, v14, v3, v10}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SPUT_VOLATILE:Lcom/reandroid/dex/ins/Opcode;

    .line 835
    aput-object v1, v29, v2

    .line 836
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xe7

    const-string v3, "iget-object-volatile"

    invoke-direct {v1, v2, v14, v3, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IGET_OBJECT_VOLATILE:Lcom/reandroid/dex/ins/Opcode;

    .line 837
    aput-object v1, v29, v2

    .line 838
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format22c;

    sget-object v3, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    sget-object v4, Lcom/reandroid/dex/common/OperandType;->FIELD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v2, v3, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format22c;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    const/16 v3, 0xe8

    const-string v4, "iget-wide-volatile"

    invoke-direct {v1, v3, v14, v4, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IGET_WIDE_VOLATILE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xe8

    .line 840
    aput-object v1, v29, v2

    .line 841
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format22c;

    sget-object v3, Lcom/reandroid/dex/common/RegisterFormat;->READ4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    sget-object v4, Lcom/reandroid/dex/common/OperandType;->FIELD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v2, v3, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format22c;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    const/16 v3, 0xe9

    const-string v4, "iput-wide-volatile"

    invoke-direct {v1, v3, v14, v4, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IPUT_WIDE_VOLATILE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xe9

    .line 843
    aput-object v1, v29, v2

    .line 844
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;

    sget-object v3, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8W:Lcom/reandroid/dex/common/RegisterFormat;

    sget-object v4, Lcom/reandroid/dex/common/OperandType;->FIELD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v2, v3, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    const/16 v3, 0xea

    const-string v4, "sget-wide-volatile"

    invoke-direct {v1, v3, v14, v4, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SGET_WIDE_VOLATILE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xea

    .line 846
    aput-object v1, v29, v2

    .line 847
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;

    sget-object v3, Lcom/reandroid/dex/common/RegisterFormat;->READ8W:Lcom/reandroid/dex/common/RegisterFormat;

    sget-object v4, Lcom/reandroid/dex/common/OperandType;->FIELD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v2, v3, v4}, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    const/16 v3, 0xeb

    const-string v4, "sput-wide-volatile"

    invoke-direct {v1, v3, v14, v4, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->SPUT_WIDE_VOLATILE:Lcom/reandroid/dex/ins/Opcode;

    .line 849
    aput-object v1, v29, v3

    .line 850
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const/16 v2, 0xec

    const-string v4, "iput-byte-quick"

    move-object/from16 v5, v18

    invoke-direct {v1, v2, v14, v4, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->IPUT_BYTE_QUICK:Lcom/reandroid/dex/ins/Opcode;

    .line 851
    aput-object v1, v29, v2

    .line 852
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const-string v2, "throw-verification-error"

    const/16 v4, 0xed

    move-object/from16 v7, v16

    invoke-direct {v1, v4, v14, v2, v7}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->THROW_VERIFICATION_ERROR:Lcom/reandroid/dex/ins/Opcode;

    .line 853
    aput-object v1, v29, v4

    .line 855
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format35mi;

    sget-object v7, Lcom/reandroid/dex/common/OperandType;->METHOD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v2, v7}, Lcom/reandroid/dex/ins/OpcodeFormat$Format35mi;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    const/16 v7, 0xee

    const-string v9, "execute-inline"

    const/4 v15, 0x6

    invoke-direct {v1, v7, v15, v9, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->EXECUTE_INLINE:Lcom/reandroid/dex/ins/Opcode;

    .line 856
    aput-object v1, v29, v7

    .line 857
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    new-instance v2, Lcom/reandroid/dex/ins/OpcodeFormat$Format3rmi;

    sget-object v9, Lcom/reandroid/dex/common/OperandType;->METHOD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v2, v9}, Lcom/reandroid/dex/ins/OpcodeFormat$Format3rmi;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    const/16 v9, 0xef

    move/from16 v16, v12

    const-string v12, "execute-inline/range"

    invoke-direct {v1, v9, v15, v12, v2}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->EXECUTE_INLINE_RANGE:Lcom/reandroid/dex/ins/Opcode;

    .line 858
    aput-object v1, v29, v9

    .line 859
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const-string v2, "invoke-direct-empty"

    const/16 v12, 0xf0

    invoke-direct {v1, v12, v15, v2, v11}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->INVOKE_DIRECT_EMPTY:Lcom/reandroid/dex/ins/Opcode;

    .line 860
    aput-object v1, v29, v12

    .line 861
    new-instance v1, Lcom/reandroid/dex/ins/Opcode;

    const-string v2, "return-void-barrier"

    const/16 v11, 0xf1

    const/4 v15, 0x2

    invoke-direct {v1, v11, v15, v2, v0}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v1, Lcom/reandroid/dex/ins/Opcode;->RETURN_VOID_BARRIER:Lcom/reandroid/dex/ins/Opcode;

    .line 862
    aput-object v1, v29, v11

    .line 863
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    const-string v1, "iget-quick"

    const/16 v2, 0xf2

    invoke-direct {v0, v2, v14, v1, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->IGET_QUICK:Lcom/reandroid/dex/ins/Opcode;

    .line 864
    aput-object v0, v29, v2

    .line 865
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    new-instance v1, Lcom/reandroid/dex/ins/OpcodeFormat$Format22cs;

    sget-object v15, Lcom/reandroid/dex/common/RegisterFormat;->READ4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    sget-object v2, Lcom/reandroid/dex/common/OperandType;->FIELD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v1, v15, v2}, Lcom/reandroid/dex/ins/OpcodeFormat$Format22cs;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    const/16 v2, 0xf3

    const-string v15, "iget-wide-quick"

    invoke-direct {v0, v2, v14, v15, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->IGET_WIDE_QUICK:Lcom/reandroid/dex/ins/Opcode;

    const/16 v1, 0xf3

    .line 867
    aput-object v0, v29, v1

    .line 868
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    const/16 v1, 0xf4

    const-string v2, "iget-object-quick"

    invoke-direct {v0, v1, v14, v2, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->IGET_OBJECT_QUICK:Lcom/reandroid/dex/ins/Opcode;

    .line 869
    aput-object v0, v29, v1

    .line 870
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    const/16 v1, 0xf5

    const-string v2, "iput-quick"

    invoke-direct {v0, v1, v14, v2, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->IPUT_QUICK:Lcom/reandroid/dex/ins/Opcode;

    .line 871
    aput-object v0, v29, v1

    .line 872
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    new-instance v1, Lcom/reandroid/dex/ins/OpcodeFormat$Format22cs;

    sget-object v2, Lcom/reandroid/dex/common/RegisterFormat;->READ4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    sget-object v15, Lcom/reandroid/dex/common/OperandType;->FIELD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v1, v2, v15}, Lcom/reandroid/dex/ins/OpcodeFormat$Format22cs;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    const/16 v2, 0xf6

    const-string v15, "iput-wide-quick"

    invoke-direct {v0, v2, v14, v15, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->IPUT_WIDE_QUICK:Lcom/reandroid/dex/ins/Opcode;

    const/16 v1, 0xf6

    .line 874
    aput-object v0, v29, v1

    .line 875
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    const/16 v1, 0xf7

    const-string v2, "iput-object-quick"

    invoke-direct {v0, v1, v14, v2, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->IPUT_OBJECT_QUICK:Lcom/reandroid/dex/ins/Opcode;

    .line 876
    aput-object v0, v29, v1

    .line 877
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    new-instance v1, Lcom/reandroid/dex/ins/OpcodeFormat$Format35ms;

    sget-object v2, Lcom/reandroid/dex/common/OperandType;->METHOD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v1, v2}, Lcom/reandroid/dex/ins/OpcodeFormat$Format35ms;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    const/16 v2, 0xf8

    const-string v15, "invoke-virtual-quick"

    const/4 v11, 0x6

    invoke-direct {v0, v2, v11, v15, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->INVOKE_VIRTUAL_QUICK:Lcom/reandroid/dex/ins/Opcode;

    const/16 v1, 0xf8

    .line 878
    aput-object v0, v29, v1

    .line 879
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    new-instance v1, Lcom/reandroid/dex/ins/OpcodeFormat$Format3rms;

    sget-object v2, Lcom/reandroid/dex/common/OperandType;->METHOD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v1, v2}, Lcom/reandroid/dex/ins/OpcodeFormat$Format3rms;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    const/16 v2, 0xf9

    const-string v15, "invoke-virtual-quick/range"

    invoke-direct {v0, v2, v11, v15, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->INVOKE_VIRTUAL_QUICK_RANGE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v1, 0xf9

    .line 880
    aput-object v0, v29, v1

    .line 882
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    new-instance v1, Lcom/reandroid/dex/ins/OpcodeFormat$Format45cc;

    sget-object v2, Lcom/reandroid/dex/common/OperandType;->METHOD_AND_PROTO:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v1, v2}, Lcom/reandroid/dex/ins/OpcodeFormat$Format45cc;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    const/16 v2, 0xfa

    const-string v11, "invoke-polymorphic"

    const/16 v15, 0x8

    invoke-direct {v0, v2, v15, v11, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->INVOKE_POLYMORPHIC:Lcom/reandroid/dex/ins/Opcode;

    .line 883
    aput-object v0, v29, v2

    .line 884
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    new-instance v1, Lcom/reandroid/dex/ins/OpcodeFormat$Format4rcc;

    sget-object v11, Lcom/reandroid/dex/common/OperandType;->METHOD_AND_PROTO:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v1, v11}, Lcom/reandroid/dex/ins/OpcodeFormat$Format4rcc;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    const/16 v11, 0xfb

    const-string v2, "invoke-polymorphic/range"

    invoke-direct {v0, v11, v15, v2, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->INVOKE_POLYMORPHIC_RANGE:Lcom/reandroid/dex/ins/Opcode;

    .line 885
    aput-object v0, v29, v11

    .line 887
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    new-instance v1, Lcom/reandroid/dex/ins/OpcodeFormat$Format35c;

    sget-object v2, Lcom/reandroid/dex/common/OperandType;->CALL_SITE:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v1, v2}, Lcom/reandroid/dex/ins/OpcodeFormat$Format35c;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    const/16 v2, 0xfc

    const-string v15, "invoke-custom"

    const/4 v11, 0x6

    invoke-direct {v0, v2, v11, v15, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->INVOKE_CUSTOM:Lcom/reandroid/dex/ins/Opcode;

    const/16 v1, 0xfc

    .line 888
    aput-object v0, v29, v1

    .line 889
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    new-instance v1, Lcom/reandroid/dex/ins/OpcodeFormat$Format3rc;

    sget-object v2, Lcom/reandroid/dex/common/OperandType;->CALL_SITE:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v1, v2}, Lcom/reandroid/dex/ins/OpcodeFormat$Format3rc;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    const/16 v2, 0xfd

    const-string v15, "invoke-custom/range"

    invoke-direct {v0, v2, v11, v15, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->INVOKE_CUSTOM_RANGE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v1, 0xfd

    .line 890
    aput-object v0, v29, v1

    .line 892
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    new-instance v1, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;

    sget-object v2, Lcom/reandroid/dex/common/OperandType;->METHOD_HANDLE:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v1, v2}, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    const/16 v2, 0xfe

    const-string v11, "const-method-handle"

    invoke-direct {v0, v2, v14, v11, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_METHOD_HANDLE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v1, 0xfe

    .line 893
    aput-object v0, v29, v1

    .line 895
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    new-instance v1, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;

    sget-object v2, Lcom/reandroid/dex/common/OperandType;->PROTO:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v1, v2}, Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    const/16 v2, 0xff

    const-string v11, "const-method-type"

    invoke-direct {v0, v2, v14, v11, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_METHOD_TYPE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v1, 0xff

    .line 896
    aput-object v0, v29, v1

    .line 899
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    new-instance v1, Lcom/reandroid/dex/ins/OpcodeFormat$FormatPackedSwitchData;

    invoke-direct {v1}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatPackedSwitchData;-><init>()V

    const/16 v2, 0x100

    const/4 v11, -0x1

    const-string v15, "packed-switch-payload"

    invoke-direct {v0, v2, v11, v15, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->PACKED_SWITCH_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    .line 900
    aput-object v0, v31, v39

    .line 901
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    new-instance v1, Lcom/reandroid/dex/ins/OpcodeFormat$FormatSparseSwitchData;

    invoke-direct {v1}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatSparseSwitchData;-><init>()V

    const/16 v2, 0x200

    const-string v15, "sparse-switch-payload"

    invoke-direct {v0, v2, v11, v15, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->SPARSE_SWITCH_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    const/16 v33, 0x1

    .line 902
    aput-object v0, v31, v33

    .line 903
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    new-instance v1, Lcom/reandroid/dex/ins/OpcodeFormat$FormatArrayData;

    invoke-direct {v1}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatArrayData;-><init>()V

    const/16 v2, 0x300

    const-string v15, "array-data"

    invoke-direct {v0, v2, v11, v15, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->ARRAY_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    const/16 v40, 0x2

    .line 904
    aput-object v0, v31, v40

    .line 907
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    const-string v1, "iput-boolean-quick"

    invoke-direct {v0, v3, v14, v1, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->IPUT_BOOLEAN_QUICK:Lcom/reandroid/dex/ins/Opcode;

    .line 908
    aput-object v0, v32, v39

    .line 909
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    const-string v1, "iput-char-quick"

    invoke-direct {v0, v4, v14, v1, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->IPUT_CHAR_QUICK:Lcom/reandroid/dex/ins/Opcode;

    const/16 v33, 0x1

    .line 910
    aput-object v0, v32, v33

    .line 911
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    const-string v1, "iput-short-quick"

    invoke-direct {v0, v7, v14, v1, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->IPUT_SHORT_QUICK:Lcom/reandroid/dex/ins/Opcode;

    const/16 v40, 0x2

    .line 912
    aput-object v0, v32, v40

    .line 913
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    const-string v1, "iget-boolean-quick"

    invoke-direct {v0, v9, v14, v1, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->IGET_BOOLEAN_QUICK:Lcom/reandroid/dex/ins/Opcode;

    const/16 v30, 0x3

    .line 914
    aput-object v0, v32, v30

    .line 915
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    const-string v1, "invoke-object-init/range"

    const/4 v11, 0x6

    invoke-direct {v0, v12, v11, v1, v13}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->INVOKE_OBJECT_INIT_RANGE:Lcom/reandroid/dex/ins/Opcode;

    .line 916
    aput-object v0, v32, v14

    .line 917
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    const-string v1, "iget-char-quick"

    const/16 v2, 0xf1

    invoke-direct {v0, v2, v14, v1, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->IGET_CHAR_QUICK:Lcom/reandroid/dex/ins/Opcode;

    .line 918
    aput-object v0, v32, v41

    .line 919
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    const-string v1, "iget-short-quick"

    const/16 v2, 0xf2

    invoke-direct {v0, v2, v14, v1, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->IGET_SHORT_QUICK:Lcom/reandroid/dex/ins/Opcode;

    const/4 v13, 0x6

    .line 920
    aput-object v0, v32, v13

    .line 923
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    new-instance v1, Lcom/reandroid/dex/ins/OpcodeFormat$Format35ms;

    sget-object v2, Lcom/reandroid/dex/common/OperandType;->METHOD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v1, v2}, Lcom/reandroid/dex/ins/OpcodeFormat$Format35ms;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    const-string v2, "invoke-super-quick"

    const/16 v3, 0xfa

    invoke-direct {v0, v3, v13, v2, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->INVOKE_SUPER_QUICK:Lcom/reandroid/dex/ins/Opcode;

    .line 924
    aput-object v0, v32, v42

    .line 925
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    new-instance v1, Lcom/reandroid/dex/ins/OpcodeFormat$Format3rms;

    sget-object v2, Lcom/reandroid/dex/common/OperandType;->METHOD:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {v1, v2}, Lcom/reandroid/dex/ins/OpcodeFormat$Format3rms;-><init>(Lcom/reandroid/dex/common/OperandType;)V

    const-string v2, "invoke-super-quick/range"

    const/16 v3, 0xfb

    invoke-direct {v0, v3, v13, v2, v1}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->INVOKE_SUPER_QUICK_RANGE:Lcom/reandroid/dex/ins/Opcode;

    const/16 v44, 0x8

    .line 926
    aput-object v0, v32, v44

    .line 928
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    const/16 v1, 0xfc

    const-string v2, "iput-object-volatile"

    invoke-direct {v0, v1, v14, v2, v6}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->IPUT_OBJECT_VOLATILE:Lcom/reandroid/dex/ins/Opcode;

    .line 929
    aput-object v0, v32, v43

    .line 930
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    const/16 v1, 0xfd

    const-string v2, "sget-object-volatile"

    invoke-direct {v0, v1, v14, v2, v8}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->SGET_OBJECT_VOLATILE:Lcom/reandroid/dex/ins/Opcode;

    .line 931
    aput-object v0, v32, v24

    .line 933
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    const/16 v1, 0xfe

    const-string v2, "sput-object-volatile"

    invoke-direct {v0, v1, v14, v2, v10}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->SPUT_OBJECT_VOLATILE:Lcom/reandroid/dex/ins/Opcode;

    .line 934
    aput-object v0, v32, v16

    .line 936
    new-instance v0, Lcom/reandroid/dex/ins/Opcode;

    const-string v1, "iget-byte-quick"

    invoke-direct {v0, v12, v14, v1, v5}, Lcom/reandroid/dex/ins/Opcode;-><init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->IGET_BYTE_QUICK:Lcom/reandroid/dex/ins/Opcode;

    .line 937
    aput-object v0, v34, v39

    move/from16 v0, v39

    const/16 v1, 0x100

    :goto_0
    if-ge v0, v1, :cond_1

    .line 939
    aget-object v2, v29, v0

    if-nez v2, :cond_0

    move-object/from16 v4, v35

    goto :goto_1

    .line 943
    :cond_0
    iget-object v3, v2, Lcom/reandroid/dex/ins/Opcode;->name:Ljava/lang/String;

    move-object/from16 v4, v35

    invoke-interface {v4, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v35, v4

    goto :goto_0

    :cond_1
    move-object/from16 v4, v35

    .line 946
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->PAYLOADS:[Lcom/reandroid/dex/ins/Opcode;

    array-length v1, v0

    move/from16 v2, v39

    :goto_2
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 947
    iget-object v5, v3, Lcom/reandroid/dex/ins/Opcode;->name:Ljava/lang/String;

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 950
    :cond_2
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->VALUES_2:[Lcom/reandroid/dex/ins/Opcode;

    array-length v1, v0

    move/from16 v2, v39

    :goto_3
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    .line 951
    iget-object v5, v3, Lcom/reandroid/dex/ins/Opcode;->name:Ljava/lang/String;

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 954
    :cond_3
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->VALUES_3:[Lcom/reandroid/dex/ins/Opcode;

    array-length v1, v0

    move/from16 v13, v39

    :goto_4
    if-ge v13, v1, :cond_4

    aget-object v2, v0, v13

    .line 955
    iget-object v3, v2, Lcom/reandroid/dex/ins/Opcode;->name:Ljava/lang/String;

    invoke-interface {v4, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    .line 958
    :cond_4
    new-instance v0, Lcom/reandroid/dex/ins/Opcode$1;

    invoke-direct {v0}, Lcom/reandroid/dex/ins/Opcode$1;-><init>()V

    sput-object v0, Lcom/reandroid/dex/ins/Opcode;->OPCODES:Lcom/reandroid/dex/program/Opcodes;

    return-void
.end method

.method private constructor <init>(IILjava/lang/String;Lcom/reandroid/dex/ins/OpcodeFormat;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            "Lcom/reandroid/dex/ins/OpcodeFormat<",
            "TT;>;)V"
        }
    .end annotation

    .line 987
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 988
    iput p1, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    .line 989
    iput p2, p0, Lcom/reandroid/dex/ins/Opcode;->size:I

    .line 990
    iput-object p3, p0, Lcom/reandroid/dex/ins/Opcode;->name:Ljava/lang/String;

    .line 991
    iput-object p4, p0, Lcom/reandroid/dex/ins/Opcode;->opcodeFormat:Lcom/reandroid/dex/ins/OpcodeFormat;

    return-void
.end method

.method public static getConstIntegerFor(I)Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    const/4 v0, -0x8

    if-lt p0, v0, :cond_0

    const/4 v0, 0x7

    if-gt p0, v0, :cond_0

    .line 1256
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->CONST_4:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    :cond_0
    const/16 v0, -0x8000

    if-lt p0, v0, :cond_1

    const/16 v0, 0x7fff

    if-gt p0, v0, :cond_1

    .line 1259
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->CONST_16:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    :cond_1
    const v0, 0xffff

    and-int/2addr p0, v0

    if-nez p0, :cond_2

    .line 1262
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->CONST_HIGH16:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    .line 1264
    :cond_2
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->CONST:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public static getConstWideFor(J)Lcom/reandroid/dex/ins/Opcode;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    const-wide/16 v0, -0x8000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    const-wide/16 v0, 0x7fff

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    .line 1268
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_16:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    :cond_0
    const-wide v0, 0xffffffffffffL

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    .line 1271
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_HIGH16:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    :cond_1
    const-wide/32 v0, -0x80000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_2

    const-wide/32 v0, 0x7fffffff

    cmp-long p0, p0, v0

    if-gtz p0, :cond_2

    .line 1274
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_32:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    .line 1276
    :cond_2
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public static getMove16ForType(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    .line 1336
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1339
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1340
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->MOVE_OBJECT_16:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    .line 1342
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isWide()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 1343
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->MOVE_WIDE_16:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    .line 1345
    :cond_2
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->MOVE_16:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public static getMoveForType(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    .line 1312
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1315
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1316
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->MOVE_OBJECT:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    .line 1318
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isWide()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 1319
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->MOVE_WIDE:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    .line 1321
    :cond_2
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->MOVE:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public static getMoveForType(Lcom/reandroid/dex/key/TypeKey;II)Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            "II)",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    const/16 v0, 0xff

    if-le p1, v0, :cond_0

    .line 1304
    invoke-static {p0}, Lcom/reandroid/dex/ins/Opcode;->getMove16ForType(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v0, 0xf

    if-gt p1, v0, :cond_1

    if-gt p2, v0, :cond_1

    .line 1309
    invoke-static {p0}, Lcom/reandroid/dex/ins/Opcode;->getMoveForType(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    return-object p0

    .line 1307
    :cond_1
    invoke-static {p0}, Lcom/reandroid/dex/ins/Opcode;->getMoveFrom16ForType(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    return-object p0
.end method

.method public static getMoveFrom16ForType(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    .line 1324
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1327
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1328
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->MOVE_OBJECT_FROM16:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    .line 1330
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isWide()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 1331
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->MOVE_WIDE_FROM16:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    .line 1333
    :cond_2
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->MOVE_FROM16:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public static getMoveResultForType(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    .line 1291
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1294
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1295
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->MOVE_RESULT_OBJECT:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    .line 1297
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isWide()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 1298
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->MOVE_RESULT_WIDE:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    .line 1300
    :cond_2
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->MOVE_RESULT:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public static getReturnForType(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    .line 1279
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1280
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->RETURN_VOID:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    .line 1282
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1283
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->RETURN_OBJECT:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    .line 1285
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isWide()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 1286
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->RETURN_WIDE:Lcom/reandroid/dex/ins/Opcode;

    return-object p0

    .line 1288
    :cond_2
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->RETURN:Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method private static isPrefix(B)Z
    .locals 0

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    const/4 p0, 0x0

    return p0

    :pswitch_1
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x61
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static parse(ILjava/lang/String;)Lcom/reandroid/dex/ins/Opcode;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    .line 1219
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->skipWhitespace(ILjava/lang/String;)I

    move-result p0

    .line 1220
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-ne p0, v0, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, p0, 0x1

    const/16 v2, 0x20

    .line 1223
    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    if-ge v0, p0, :cond_1

    return-object v1

    .line 1227
    :cond_1
    invoke-virtual {p1, p0, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/ins/Opcode;->valueOf(Ljava/lang/String;)Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1216
    invoke-static {v0, p0}, Lcom/reandroid/dex/ins/Opcode;->parse(ILjava/lang/String;)Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    return-object p0
.end method

.method public static parseSmali(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/ins/Opcode;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            "Z)",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    .line 1201
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    .line 1202
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v0

    invoke-static {v0}, Lcom/reandroid/dex/ins/Opcode;->isPrefix(B)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1205
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfWhiteSpaceOrComment()I

    move-result v0

    .line 1206
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v1

    sub-int/2addr v0, v1

    if-eqz p1, :cond_1

    .line 1209
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 1211
    :cond_1
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 1213
    :goto_0
    invoke-static {p0}, Lcom/reandroid/dex/ins/Opcode;->valueOf(Ljava/lang/String;)Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    return-object p0
.end method

.method public static read(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/dex/ins/Opcode;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/io/BlockReader;",
            ")",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1191
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->read()I

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 1193
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->read()I

    move-result v0

    shl-int/lit8 v0, v0, 0x8

    .line 1194
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    .line 1196
    :cond_0
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    .line 1197
    invoke-static {v0}, Lcom/reandroid/dex/ins/Opcode;->valueOf(I)Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    return-object p0
.end method

.method public static typeOfArrayOperation(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/key/TypeKey;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Lcom/reandroid/dex/key/TypeKey;"
        }
    .end annotation

    .line 1349
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->AGET_BYTE:Lcom/reandroid/dex/ins/Opcode;

    if-eq p0, v0, :cond_4

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->APUT_BYTE:Lcom/reandroid/dex/ins/Opcode;

    if-eq p0, v0, :cond_4

    .line 1352
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->AGET_CHAR:Lcom/reandroid/dex/ins/Opcode;

    if-eq p0, v0, :cond_3

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->APUT_CHAR:Lcom/reandroid/dex/ins/Opcode;

    if-eq p0, v0, :cond_3

    .line 1355
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->AGET_BOOLEAN:Lcom/reandroid/dex/ins/Opcode;

    if-eq p0, v0, :cond_2

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->APUT_BOOLEAN:Lcom/reandroid/dex/ins/Opcode;

    if-eq p0, v0, :cond_2

    .line 1358
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->AGET:Lcom/reandroid/dex/ins/Opcode;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->APUT:Lcom/reandroid/dex/ins/Opcode;

    if-eq p0, v0, :cond_1

    .line 1361
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->AGET_WIDE:Lcom/reandroid/dex/ins/Opcode;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->APUT_WIDE:Lcom/reandroid/dex/ins/Opcode;

    if-eq p0, v0, :cond_0

    .line 1364
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    .line 1362
    :cond_0
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_J:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    .line 1359
    :cond_1
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    .line 1356
    :cond_2
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_Z:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    .line 1353
    :cond_3
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_C:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    .line 1350
    :cond_4
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_B:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public static valueOf(I)Lcom/reandroid/dex/ins/Opcode;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    const/16 v0, 0xff

    if-gt p0, v0, :cond_0

    .line 1170
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->VALUES:[Lcom/reandroid/dex/ins/Opcode;

    aget-object p0, v0, p0

    return-object p0

    .line 1172
    :cond_0
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->PAYLOADS:[Lcom/reandroid/dex/ins/Opcode;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 1173
    iget v4, v3, Lcom/reandroid/dex/ins/Opcode;->value:I

    if-ne p0, v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    .line 1180
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->NAME_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/Opcode;

    return-object p0
.end method

.method public static values()Ljava/util/Iterator;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;>;"
        }
    .end annotation

    .line 1184
    new-instance v0, Lcom/reandroid/utils/collection/ArrayIterator;

    sget-object v1, Lcom/reandroid/dex/ins/Opcode;->VALUES:[Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/ArrayIterator;-><init>([Ljava/lang/Object;)V

    new-instance v1, Lcom/reandroid/utils/collection/ArrayIterator;

    sget-object v2, Lcom/reandroid/dex/ins/Opcode;->PAYLOADS:[Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {v1, v2}, Lcom/reandroid/utils/collection/ArrayIterator;-><init>([Ljava/lang/Object;)V

    new-instance v2, Lcom/reandroid/utils/collection/ArrayIterator;

    sget-object v3, Lcom/reandroid/dex/ins/Opcode;->VALUES_2:[Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {v2, v3}, Lcom/reandroid/utils/collection/ArrayIterator;-><init>([Ljava/lang/Object;)V

    new-instance v3, Lcom/reandroid/utils/collection/ArrayIterator;

    sget-object v4, Lcom/reandroid/dex/ins/Opcode;->VALUES_3:[Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {v3, v4}, Lcom/reandroid/utils/collection/ArrayIterator;-><init>([Ljava/lang/Object;)V

    invoke-static {v0, v1, v2, v3}, Lcom/reandroid/utils/collection/CombiningIterator;->four(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1160
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 p0, 0x20

    .line 1161
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 1003
    iget-object p0, p0, Lcom/reandroid/dex/ins/Opcode;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getOperandType()Lcom/reandroid/dex/common/OperandType;
    .locals 0

    .line 1152
    iget-object p0, p0, Lcom/reandroid/dex/ins/Opcode;->opcodeFormat:Lcom/reandroid/dex/ins/OpcodeFormat;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/OpcodeFormat;->getOperandType()Lcom/reandroid/dex/common/OperandType;

    move-result-object p0

    return-object p0
.end method

.method public getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;
    .locals 0

    .line 1149
    iget-object p0, p0, Lcom/reandroid/dex/ins/Opcode;->opcodeFormat:Lcom/reandroid/dex/ins/OpcodeFormat;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/OpcodeFormat;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object p0

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 1143
    iget-object p0, p0, Lcom/reandroid/dex/ins/Opcode;->opcodeFormat:Lcom/reandroid/dex/ins/OpcodeFormat;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/OpcodeFormat;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    return-object p0
.end method

.method public getSectionType2()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 1146
    iget-object p0, p0, Lcom/reandroid/dex/ins/Opcode;->opcodeFormat:Lcom/reandroid/dex/ins/OpcodeFormat;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/OpcodeFormat;->getSectionType2()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    return-object p0
.end method

.method public getValue()I
    .locals 0

    .line 999
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    return p0
.end method

.method public hasOutRegisters()Z
    .locals 0

    .line 1011
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/common/RegisterFormat;->isOut()Z

    move-result p0

    return p0
.end method

.method public isArrayGet()Z
    .locals 1

    .line 1018
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x44

    if-lt p0, v0, :cond_0

    const/16 v0, 0x4a

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isArrayOp()Z
    .locals 1

    .line 1026
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x44

    if-lt p0, v0, :cond_0

    const/16 v0, 0x51

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isArrayPut()Z
    .locals 1

    .line 1022
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x4b

    if-lt p0, v0, :cond_0

    const/16 v0, 0x51

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isBranching()Z
    .locals 1

    .line 1134
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isInsBranching()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isSwitch()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isConstInteger()Z
    .locals 1

    .line 1092
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x12

    if-lt p0, v0, :cond_0

    const/16 v0, 0x15

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isConstNumber()Z
    .locals 1

    .line 1088
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x12

    if-lt p0, v0, :cond_0

    const/16 v0, 0x19

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isConstString()Z
    .locals 1

    .line 1014
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x1a

    if-eq p0, v0, :cond_0

    const/16 v0, 0x1b

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isConstWide()Z
    .locals 1

    .line 1096
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x16

    if-lt p0, v0, :cond_0

    const/16 v0, 0x19

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isFieldGet()Z
    .locals 1

    .line 1058
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isFieldInstanceGet()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isFieldStaticGet()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isFieldInstanceGet()Z
    .locals 1

    .line 1038
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x52

    if-lt p0, v0, :cond_0

    const/16 v0, 0x58

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isFieldInstanceOp()Z
    .locals 1

    .line 1034
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x52

    if-lt p0, v0, :cond_0

    const/16 v0, 0x5f

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isFieldInstancePut()Z
    .locals 1

    .line 1042
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x59

    if-lt p0, v0, :cond_0

    const/16 v0, 0x5f

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isFieldOp()Z
    .locals 1

    .line 1030
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x52

    if-lt p0, v0, :cond_0

    const/16 v0, 0x6d

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isFieldPut()Z
    .locals 1

    .line 1061
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isFieldInstancePut()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isFieldStaticPut()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isFieldStaticGet()Z
    .locals 1

    .line 1050
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x60

    if-lt p0, v0, :cond_0

    const/16 v0, 0x66

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isFieldStaticOp()Z
    .locals 1

    .line 1046
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x60

    if-lt p0, v0, :cond_0

    const/16 v0, 0x6d

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isFieldStaticPut()Z
    .locals 1

    .line 1054
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x67

    if-lt p0, v0, :cond_0

    const/16 v0, 0x6d

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isGoto()Z
    .locals 1

    .line 1119
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x28

    if-eq p0, v0, :cond_0

    const/16 v0, 0x29

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2a

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isIfTest()Z
    .locals 1

    .line 1115
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x32

    if-lt p0, v0, :cond_0

    const/16 v0, 0x3d

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isInsBranching()Z
    .locals 1

    .line 1131
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isIfTest()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isGoto()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isMethodExit()Z
    .locals 1

    .line 1137
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isReturn()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->THROW:Lcom/reandroid/dex/ins/Opcode;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isMethodInvoke()Z
    .locals 1

    .line 1084
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x73

    if-eq p0, v0, :cond_0

    const/16 v0, 0x6e

    if-lt p0, v0, :cond_0

    const/16 v0, 0x78

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isMethodInvokeDirect()Z
    .locals 1

    .line 1072
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x70

    if-eq p0, v0, :cond_0

    const/16 v0, 0x76

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isMethodInvokeInterface()Z
    .locals 1

    .line 1080
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x72

    if-eq p0, v0, :cond_0

    const/16 v0, 0x78

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isMethodInvokeStatic()Z
    .locals 1

    .line 1076
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x71

    if-eq p0, v0, :cond_0

    const/16 v0, 0x77

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isMethodInvokeSuper()Z
    .locals 1

    .line 1068
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x6f

    if-eq p0, v0, :cond_0

    const/16 v0, 0x75

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isMethodInvokeVirtual()Z
    .locals 1

    .line 1064
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x6e

    if-eq p0, v0, :cond_0

    const/16 v0, 0x74

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isMove()Z
    .locals 2

    .line 1111
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/4 v0, 0x1

    if-lt p0, v0, :cond_0

    const/16 v1, 0x9

    if-gt p0, v1, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isMoveResult()Z
    .locals 1

    .line 1107
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0xa

    if-eq p0, v0, :cond_0

    const/16 v0, 0xb

    if-eq p0, v0, :cond_0

    const/16 v0, 0xc

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isPayload()Z
    .locals 1

    .line 1127
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x100

    if-eq p0, v0, :cond_0

    const/16 v0, 0x200

    if-eq p0, v0, :cond_0

    const/16 v0, 0x300

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isRange()Z
    .locals 0

    .line 1140
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/common/RegisterFormat;->isRange()Z

    move-result p0

    return p0
.end method

.method public isReturn()Z
    .locals 2

    .line 1100
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0xe

    const/4 v1, 0x1

    if-lt p0, v0, :cond_0

    const/16 v0, 0x11

    if-gt p0, v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0xf1

    if-eq p0, v0, :cond_1

    const/16 v0, 0x73

    if-eq p0, v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    return v1
.end method

.method public isSwitch()Z
    .locals 1

    .line 1123
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->value:I

    const/16 v0, 0x2b

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2c

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->newInstance()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/dex/ins/Ins;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 1156
    iget-object v0, p0, Lcom/reandroid/dex/ins/Opcode;->opcodeFormat:Lcom/reandroid/dex/ins/OpcodeFormat;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/OpcodeFormat;->newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0
.end method

.method public programType()Lcom/reandroid/dex/program/ProgramType;
    .locals 0

    .line 1007
    sget-object p0, Lcom/reandroid/dex/program/ProgramType;->DEX:Lcom/reandroid/dex/program/ProgramType;

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 995
    iget p0, p0, Lcom/reandroid/dex/ins/Opcode;->size:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 1165
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
