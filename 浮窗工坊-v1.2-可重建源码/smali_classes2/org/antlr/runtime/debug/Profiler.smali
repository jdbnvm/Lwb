.class public Lorg/antlr/runtime/debug/Profiler;
.super Lorg/antlr/runtime/debug/BlankDebugEventListener;
.source "Profiler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/antlr/runtime/debug/Profiler$DecisionEvent;,
        Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;,
        Lorg/antlr/runtime/debug/Profiler$ProfileStats;
    }
.end annotation


# static fields
.field public static final DATA_SEP:Ljava/lang/String; = "\t"

.field public static final RUNTIME_STATS_FILENAME:Ljava/lang/String; = "runtime.stats"

.field public static final Version:Ljava/lang/String; = "3"

.field static dump:Z

.field public static final newline:Ljava/lang/String;


# instance fields
.field protected backtrackDepth:I

.field protected currentGrammarFileName:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected currentLine:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected currentPos:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected currentRuleName:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected decisionEvents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/antlr/runtime/debug/Profiler$DecisionEvent;",
            ">;"
        }
    .end annotation
.end field

.field protected decisionStack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lorg/antlr/runtime/debug/Profiler$DecisionEvent;",
            ">;"
        }
    .end annotation
.end field

.field protected decisions:Lorg/antlr/runtime/misc/DoubleKeyMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/antlr/runtime/misc/DoubleKeyMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;",
            ">;"
        }
    .end annotation
.end field

.field protected lastRealTokenTouchedInDecision:Lorg/antlr/runtime/Token;

.field public parser:Lorg/antlr/runtime/debug/DebugParser;

.field protected ruleLevel:I

.field stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

.field protected uniqueRules:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    const-string v0, "line.separator"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/antlr/runtime/debug/Profiler;->newline:Ljava/lang/String;

    const/4 v0, 0x0

    .line 42
    sput-boolean v0, Lorg/antlr/runtime/debug/Profiler;->dump:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 148
    invoke-direct {p0}, Lorg/antlr/runtime/debug/BlankDebugEventListener;-><init>()V

    const/4 v0, 0x0

    .line 122
    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->parser:Lorg/antlr/runtime/debug/DebugParser;

    const/4 v0, 0x0

    .line 126
    iput v0, p0, Lorg/antlr/runtime/debug/Profiler;->ruleLevel:I

    .line 129
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->uniqueRules:Ljava/util/Set;

    .line 130
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->currentGrammarFileName:Ljava/util/Stack;

    .line 131
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->currentRuleName:Ljava/util/Stack;

    .line 132
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->currentLine:Ljava/util/Stack;

    .line 133
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->currentPos:Ljava/util/Stack;

    .line 137
    new-instance v0, Lorg/antlr/runtime/misc/DoubleKeyMap;

    invoke-direct {v0}, Lorg/antlr/runtime/misc/DoubleKeyMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->decisions:Lorg/antlr/runtime/misc/DoubleKeyMap;

    .line 141
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->decisionEvents:Ljava/util/List;

    .line 142
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->decisionStack:Ljava/util/Stack;

    .line 146
    new-instance v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    invoke-direct {v0}, Lorg/antlr/runtime/debug/Profiler$ProfileStats;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/debug/DebugParser;)V
    .locals 1

    .line 151
    invoke-direct {p0}, Lorg/antlr/runtime/debug/BlankDebugEventListener;-><init>()V

    const/4 v0, 0x0

    .line 122
    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->parser:Lorg/antlr/runtime/debug/DebugParser;

    const/4 v0, 0x0

    .line 126
    iput v0, p0, Lorg/antlr/runtime/debug/Profiler;->ruleLevel:I

    .line 129
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->uniqueRules:Ljava/util/Set;

    .line 130
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->currentGrammarFileName:Ljava/util/Stack;

    .line 131
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->currentRuleName:Ljava/util/Stack;

    .line 132
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->currentLine:Ljava/util/Stack;

    .line 133
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->currentPos:Ljava/util/Stack;

    .line 137
    new-instance v0, Lorg/antlr/runtime/misc/DoubleKeyMap;

    invoke-direct {v0}, Lorg/antlr/runtime/misc/DoubleKeyMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->decisions:Lorg/antlr/runtime/misc/DoubleKeyMap;

    .line 141
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->decisionEvents:Ljava/util/List;

    .line 142
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->decisionStack:Ljava/util/Stack;

    .line 146
    new-instance v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    invoke-direct {v0}, Lorg/antlr/runtime/debug/Profiler$ProfileStats;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    .line 152
    iput-object p1, p0, Lorg/antlr/runtime/debug/Profiler;->parser:Lorg/antlr/runtime/debug/DebugParser;

    return-void
.end method

.method public static toString(Lorg/antlr/runtime/debug/Profiler$ProfileStats;)Ljava/lang/String;
    .locals 4

    .line 543
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ANTLR Runtime Report; Profile Version "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 545
    iget-object v1, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->Version:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 546
    sget-object v1, Lorg/antlr/runtime/debug/Profiler;->newline:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 547
    const-string v2, "parser name "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 548
    iget-object v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 549
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 550
    const-string v2, "Number of rule invocations "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 551
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numRuleInvocations:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 552
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 553
    const-string v2, "Number of unique rules visited "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 554
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numUniqueRulesInvoked:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 555
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 556
    const-string v2, "Number of decision events "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 557
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numDecisionEvents:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 558
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 559
    const-string v2, "Overall average k per decision event "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 560
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->avgkPerDecisionEvent:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 561
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 562
    const-string v2, "Number of backtracking occurrences (can be multiple per decision) "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 563
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numBacktrackOccurrences:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 564
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 565
    const-string v2, "Overall average k per decision event that backtracks "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 566
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->avgkPerBacktrackingDecisionEvent:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 567
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 568
    const-string v2, "Number of rule invocations while backtracking "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 569
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numGuessingRuleInvocations:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 570
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 571
    const-string v2, "num decisions that potentially backtrack "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 572
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numDecisionsThatPotentiallyBacktrack:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 573
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 574
    const-string v2, "num decisions that do backtrack "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 575
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numDecisionsThatDoBacktrack:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 576
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 577
    const-string v2, "num decisions that potentially backtrack but don\'t "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 578
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numDecisionsThatPotentiallyBacktrack:I

    iget v3, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numDecisionsThatDoBacktrack:I

    sub-int/2addr v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 579
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 580
    const-string v2, "average % of time a potentially backtracking decision backtracks "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 581
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->averageDecisionPercentBacktracks:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 582
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 583
    const-string v2, "num unique decisions covered "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 584
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numDecisionsCovered:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 585
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 586
    const-string v2, "max rule invocation nesting depth "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 587
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->maxRuleInvocationDepth:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 588
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 635
    const-string v2, "rule memoization cache size "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 636
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numMemoizationCacheEntries:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 637
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 638
    const-string v2, "number of rule memoization cache hits "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 639
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numMemoizationCacheHits:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 640
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 641
    const-string v2, "number of rule memoization cache misses "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 642
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numMemoizationCacheMisses:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 643
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 647
    const-string v2, "number of tokens "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 648
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numTokens:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 649
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 650
    const-string v2, "number of hidden tokens "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 651
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numHiddenTokens:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 652
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 653
    const-string v2, "number of char "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 654
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numCharsMatched:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 655
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 656
    const-string v2, "number of hidden char "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 657
    iget v2, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numHiddenCharsMatched:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 658
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 659
    const-string v2, "number of syntax errors "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 660
    iget p0, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numReportedErrors:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 661
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 662
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public LT(ILorg/antlr/runtime/Token;)V
    .locals 4

    .line 301
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/Profiler;->inDecision()Z

    move-result v0

    if-eqz v0, :cond_2

    if-lez p1, :cond_2

    .line 302
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/Profiler;->currentDecision()Lorg/antlr/runtime/debug/Profiler$DecisionEvent;

    move-result-object v0

    .line 303
    sget-boolean v1, Lorg/antlr/runtime/debug/Profiler;->dump:Z

    if-eqz v1, :cond_0

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "LT("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ")="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " index "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-interface {p2}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " relative to "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->decision:Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    iget-object v2, v2, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->ruleName:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "-"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->decision:Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    iget v2, v2, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->decision:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " start index "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->startIndex:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 305
    :cond_0
    iget-object p1, p0, Lorg/antlr/runtime/debug/Profiler;->lastRealTokenTouchedInDecision:Lorg/antlr/runtime/Token;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result p1

    invoke-interface {p2}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result v0

    if-ge p1, v0, :cond_2

    .line 308
    :cond_1
    iput-object p2, p0, Lorg/antlr/runtime/debug/Profiler;->lastRealTokenTouchedInDecision:Lorg/antlr/runtime/Token;

    .line 309
    sget-boolean p1, Lorg/antlr/runtime/debug/Profiler;->dump:Z

    if-eqz p1, :cond_2

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "set last token "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->lastRealTokenTouchedInDecision:Lorg/antlr/runtime/Token;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public beginBacktrack(I)V
    .locals 3

    .line 347
    sget-boolean v0, Lorg/antlr/runtime/debug/Profiler;->dump:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "enter backtrack "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 348
    :cond_0
    iget p1, p0, Lorg/antlr/runtime/debug/Profiler;->backtrackDepth:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lorg/antlr/runtime/debug/Profiler;->backtrackDepth:I

    .line 349
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/Profiler;->currentDecision()Lorg/antlr/runtime/debug/Profiler$DecisionEvent;

    move-result-object p1

    .line 350
    iget-object v1, p1, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->decision:Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    iget-boolean v1, v1, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->couldBacktrack:Z

    if-eqz v1, :cond_1

    .line 351
    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v1, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numBacktrackOccurrences:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numBacktrackOccurrences:I

    .line 352
    iget-object p0, p1, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->decision:Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    iget v1, p0, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->numBacktrackOccurrences:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->numBacktrackOccurrences:I

    .line 353
    iput-boolean v0, p1, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->backtracks:Z

    :cond_1
    return-void
.end method

.method public consumeHiddenToken(Lorg/antlr/runtime/Token;)V
    .locals 0

    .line 294
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/Profiler;->inDecision()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget p1, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numHiddenTokens:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numHiddenTokens:I

    :cond_0
    return-void
.end method

.method public consumeToken(Lorg/antlr/runtime/Token;)V
    .locals 4

    .line 264
    sget-boolean v0, Lorg/antlr/runtime/debug/Profiler;->dump:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "consume token "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 265
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/Profiler;->inDecision()Z

    move-result v0

    if-nez v0, :cond_1

    .line 266
    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget p1, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numTokens:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numTokens:I

    return-void

    .line 269
    :cond_1
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->lastRealTokenTouchedInDecision:Lorg/antlr/runtime/Token;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result v0

    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 272
    :cond_2
    iput-object p1, p0, Lorg/antlr/runtime/debug/Profiler;->lastRealTokenTouchedInDecision:Lorg/antlr/runtime/Token;

    .line 274
    :cond_3
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/Profiler;->currentDecision()Lorg/antlr/runtime/debug/Profiler$DecisionEvent;

    move-result-object v0

    .line 276
    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result p1

    .line 277
    iget v1, v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->startIndex:I

    invoke-virtual {p0, v1, p1}, Lorg/antlr/runtime/debug/Profiler;->getNumberOfHiddenTokens(II)I

    move-result p0

    .line 278
    iget v1, v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->startIndex:I

    sub-int v1, p1, v1

    sub-int/2addr v1, p0

    add-int/lit8 v1, v1, 0x1

    .line 280
    sget-boolean p0, Lorg/antlr/runtime/debug/Profiler;->dump:Z

    if-eqz p0, :cond_4

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "consume "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " tokens ahead in "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->decision:Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    iget-object v1, v1, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->ruleName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "-"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->decision:Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    iget v1, v1, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->decision:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " start index "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->startIndex:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method protected currentDecision()Lorg/antlr/runtime/debug/Profiler$DecisionEvent;
    .locals 0

    .line 382
    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->decisionStack:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;

    return-object p0
.end method

.method public endBacktrack(IZ)V
    .locals 3

    .line 360
    sget-boolean v0, Lorg/antlr/runtime/debug/Profiler;->dump:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "exit backtrack "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ": "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 361
    :cond_0
    iget p1, p0, Lorg/antlr/runtime/debug/Profiler;->backtrackDepth:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lorg/antlr/runtime/debug/Profiler;->backtrackDepth:I

    return-void
.end method

.method public enterDecision(IZ)V
    .locals 5

    const/4 v0, 0x0

    .line 217
    iput-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->lastRealTokenTouchedInDecision:Lorg/antlr/runtime/Token;

    .line 218
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numDecisionEvents:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numDecisionEvents:I

    .line 219
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->parser:Lorg/antlr/runtime/debug/DebugParser;

    invoke-virtual {v0}, Lorg/antlr/runtime/debug/DebugParser;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object v0

    invoke-interface {v0}, Lorg/antlr/runtime/TokenStream;->index()I

    move-result v0

    .line 220
    iget-object v1, p0, Lorg/antlr/runtime/debug/Profiler;->parser:Lorg/antlr/runtime/debug/DebugParser;

    invoke-virtual {v1}, Lorg/antlr/runtime/debug/DebugParser;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object v1

    .line 221
    sget-boolean v2, Lorg/antlr/runtime/debug/Profiler;->dump:Z

    if-eqz v2, :cond_0

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "enterDecision canBacktrack="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " backtrack depth "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lorg/antlr/runtime/debug/Profiler;->backtrackDepth:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " @ "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v1}, Lorg/antlr/runtime/TokenStream;->index()I

    move-result v4

    invoke-interface {v1, v4}, Lorg/antlr/runtime/TokenStream;->get(I)Lorg/antlr/runtime/Token;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " rule "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/runtime/debug/Profiler;->locationDescription()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 225
    :cond_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/Profiler;->currentGrammarFileName:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 226
    iget-object v2, p0, Lorg/antlr/runtime/debug/Profiler;->decisions:Lorg/antlr/runtime/misc/DoubleKeyMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lorg/antlr/runtime/misc/DoubleKeyMap;->get(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    if-nez v2, :cond_1

    .line 228
    new-instance v2, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    invoke-direct {v2}, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;-><init>()V

    .line 229
    iget-object v3, p0, Lorg/antlr/runtime/debug/Profiler;->decisions:Lorg/antlr/runtime/misc/DoubleKeyMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v1, v4, v2}, Lorg/antlr/runtime/misc/DoubleKeyMap;->put(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 230
    iput p1, v2, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->decision:I

    .line 231
    iget-object p1, p0, Lorg/antlr/runtime/debug/Profiler;->currentGrammarFileName:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, v2, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->fileName:Ljava/lang/String;

    .line 232
    iget-object p1, p0, Lorg/antlr/runtime/debug/Profiler;->currentRuleName:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, v2, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->ruleName:Ljava/lang/String;

    .line 233
    iget-object p1, p0, Lorg/antlr/runtime/debug/Profiler;->currentLine:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v2, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->line:I

    .line 234
    iget-object p1, p0, Lorg/antlr/runtime/debug/Profiler;->currentPos:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v2, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->pos:I

    .line 235
    iput-boolean p2, v2, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->couldBacktrack:Z

    .line 237
    :cond_1
    iget p1, v2, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->n:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v2, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->n:I

    .line 239
    new-instance p1, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;

    invoke-direct {p1}, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;-><init>()V

    .line 240
    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->decisionStack:Ljava/util/Stack;

    invoke-virtual {p0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    iput-object v2, p1, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->decision:Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    .line 242
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p1, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->startTime:J

    .line 243
    iput v0, p1, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->startIndex:I

    return-void
.end method

.method public enterRule(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 158
    iget v0, p0, Lorg/antlr/runtime/debug/Profiler;->ruleLevel:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/antlr/runtime/debug/Profiler;->ruleLevel:I

    .line 159
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numRuleInvocations:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numRuleInvocations:I

    .line 160
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->uniqueRules:Ljava/util/Set;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 161
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->maxRuleInvocationDepth:I

    iget v2, p0, Lorg/antlr/runtime/debug/Profiler;->ruleLevel:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->maxRuleInvocationDepth:I

    .line 162
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->currentGrammarFileName:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->currentRuleName:Ljava/util/Stack;

    invoke-virtual {p0, p2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public examineRuleMemoization(Lorg/antlr/runtime/IntStream;IILjava/lang/String;)V
    .locals 2

    .line 183
    sget-boolean p2, Lorg/antlr/runtime/debug/Profiler;->dump:Z

    if-eqz p2, :cond_0

    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "examine memo "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v0, " at "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-interface {p1}, Lorg/antlr/runtime/IntStream;->index()I

    move-result p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p4, ": "

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 193
    :cond_0
    iget-object p1, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    const/4 p2, -0x1

    if-ne p3, p2, :cond_1

    .line 186
    iget p2, p1, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numMemoizationCacheMisses:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p1, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numMemoizationCacheMisses:I

    .line 187
    iget-object p1, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget p2, p1, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numGuessingRuleInvocations:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p1, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numGuessingRuleInvocations:I

    .line 188
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/Profiler;->currentDecision()Lorg/antlr/runtime/debug/Profiler$DecisionEvent;

    move-result-object p0

    iget p1, p0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->numMemoizationCacheMisses:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->numMemoizationCacheMisses:I

    return-void

    .line 193
    :cond_1
    iget p2, p1, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numMemoizationCacheHits:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p1, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numMemoizationCacheHits:I

    .line 194
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/Profiler;->currentDecision()Lorg/antlr/runtime/debug/Profiler$DecisionEvent;

    move-result-object p0

    iget p1, p0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->numMemoizationCacheHits:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->numMemoizationCacheHits:I

    return-void
.end method

.method public exitDecision(I)V
    .locals 4

    .line 248
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->decisionStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;

    .line 249
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->stopTime:J

    .line 251
    iget-object v1, p0, Lorg/antlr/runtime/debug/Profiler;->lastRealTokenTouchedInDecision:Lorg/antlr/runtime/Token;

    invoke-interface {v1}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result v1

    .line 252
    iget v2, v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->startIndex:I

    invoke-virtual {p0, v2, v1}, Lorg/antlr/runtime/debug/Profiler;->getNumberOfHiddenTokens(II)I

    move-result v2

    .line 253
    iget v3, v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->startIndex:I

    sub-int/2addr v1, v3

    sub-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x1

    .line 254
    iput v1, v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->k:I

    .line 255
    iget-object v2, v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->decision:Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    iget-object v3, v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->decision:Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    iget v3, v3, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->maxk:I

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v2, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->maxk:I

    .line 257
    sget-boolean v1, Lorg/antlr/runtime/debug/Profiler;->dump:Z

    if-eqz v1, :cond_0

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "exitDecision "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " in "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->decision:Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    iget-object v2, v2, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->ruleName:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " lookahead "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v2, v0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->k:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " max token "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, p0, Lorg/antlr/runtime/debug/Profiler;->lastRealTokenTouchedInDecision:Lorg/antlr/runtime/Token;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 259
    :cond_0
    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->decisionEvents:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public exitRule(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 168
    iget p1, p0, Lorg/antlr/runtime/debug/Profiler;->ruleLevel:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lorg/antlr/runtime/debug/Profiler;->ruleLevel:I

    .line 169
    iget-object p1, p0, Lorg/antlr/runtime/debug/Profiler;->currentGrammarFileName:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 170
    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->currentRuleName:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    return-void
.end method

.method public getDecisionEvents()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/antlr/runtime/debug/Profiler$DecisionEvent;",
            ">;"
        }
    .end annotation

    .line 539
    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->decisionEvents:Ljava/util/List;

    return-object p0
.end method

.method public getDecisionStats()Lorg/antlr/runtime/misc/DoubleKeyMap;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/antlr/runtime/misc/DoubleKeyMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;",
            ">;"
        }
    .end annotation

    .line 535
    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->decisions:Lorg/antlr/runtime/misc/DoubleKeyMap;

    return-object p0
.end method

.method public getDecisionStatsDump()Ljava/lang/String;
    .locals 9

    .line 666
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "location\tn\tavgk\tmaxk\tsynpred\tsempred\tcanbacktrack\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 681
    iget-object v1, p0, Lorg/antlr/runtime/debug/Profiler;->decisions:Lorg/antlr/runtime/misc/DoubleKeyMap;

    invoke-virtual {v1}, Lorg/antlr/runtime/misc/DoubleKeyMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 682
    iget-object v3, p0, Lorg/antlr/runtime/debug/Profiler;->decisions:Lorg/antlr/runtime/misc/DoubleKeyMap;

    invoke-virtual {v3, v2}, Lorg/antlr/runtime/misc/DoubleKeyMap;->keySet(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 683
    iget-object v5, p0, Lorg/antlr/runtime/debug/Profiler;->decisions:Lorg/antlr/runtime/misc/DoubleKeyMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v5, v2, v4}, Lorg/antlr/runtime/misc/DoubleKeyMap;->get(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    .line 684
    iget v5, v4, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->decision:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 685
    const-string v5, "@"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 686
    iget-object v5, v4, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->fileName:Ljava/lang/String;

    iget-object v6, v4, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->ruleName:Ljava/lang/String;

    iget v7, v4, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->line:I

    iget v8, v4, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->pos:I

    invoke-virtual {p0, v5, v6, v7, v8}, Lorg/antlr/runtime/debug/Profiler;->locationDescription(Ljava/lang/String;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 687
    const-string v5, "\t"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 688
    iget v6, v4, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->n:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 689
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 690
    iget v6, v4, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->avgk:F

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "%.2f"

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 691
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 692
    iget v6, v4, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->maxk:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 693
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 694
    iget v6, v4, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->numBacktrackOccurrences:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 695
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 696
    iget v6, v4, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->numSemPredEvals:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 697
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 698
    iget-boolean v4, v4, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->couldBacktrack:Z

    if-eqz v4, :cond_1

    const-string v4, "1"

    goto :goto_1

    :cond_1
    const-string v4, "0"

    :goto_1
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 699
    sget-object v4, Lorg/antlr/runtime/debug/Profiler;->newline:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 702
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNumberOfHiddenTokens(II)I
    .locals 2

    .line 726
    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->parser:Lorg/antlr/runtime/debug/DebugParser;

    invoke-virtual {p0}, Lorg/antlr/runtime/debug/DebugParser;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object p0

    const/4 v0, 0x0

    .line 727
    :goto_0
    invoke-interface {p0}, Lorg/antlr/runtime/TokenStream;->size()I

    move-result v1

    if-ge p1, v1, :cond_1

    if-gt p1, p2, :cond_1

    .line 728
    invoke-interface {p0, p1}, Lorg/antlr/runtime/TokenStream;->get(I)Lorg/antlr/runtime/Token;

    move-result-object v1

    .line 729
    invoke-interface {v1}, Lorg/antlr/runtime/Token;->getChannel()I

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public getReport()Lorg/antlr/runtime/debug/Profiler$ProfileStats;
    .locals 2

    .line 527
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    const-string v1, "3"

    iput-object v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->Version:Ljava/lang/String;

    .line 528
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget-object v1, p0, Lorg/antlr/runtime/debug/Profiler;->parser:Lorg/antlr/runtime/debug/DebugParser;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->name:Ljava/lang/String;

    .line 529
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget-object v1, p0, Lorg/antlr/runtime/debug/Profiler;->uniqueRules:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    iput v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numUniqueRulesInvoked:I

    .line 531
    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    return-object p0
.end method

.method public inDecision()Z
    .locals 0

    .line 288
    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->decisionStack:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/Stack;->size()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public location(II)V
    .locals 1

    .line 211
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->currentLine:Ljava/util/Stack;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->currentPos:Ljava/util/Stack;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method protected locationDescription()Ljava/lang/String;
    .locals 4

    .line 737
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->currentGrammarFileName:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lorg/antlr/runtime/debug/Profiler;->currentRuleName:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/runtime/debug/Profiler;->currentLine:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v3, p0, Lorg/antlr/runtime/debug/Profiler;->currentPos:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p0, v0, v1, v2, v3}, Lorg/antlr/runtime/debug/Profiler;->locationDescription(Ljava/lang/String;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected locationDescription(Ljava/lang/String;Ljava/lang/String;II)Ljava/lang/String;
    .locals 0

    .line 745
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public mark(I)V
    .locals 2

    .line 366
    sget-boolean p0, Lorg/antlr/runtime/debug/Profiler;->dump:Z

    if-eqz p0, :cond_0

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mark "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public memoize(Lorg/antlr/runtime/IntStream;IILjava/lang/String;)V
    .locals 0

    .line 205
    sget-boolean p1, Lorg/antlr/runtime/debug/Profiler;->dump:Z

    if-eqz p1, :cond_0

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "memoize "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 206
    :cond_0
    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget p1, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numMemoizationCacheEntries:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numMemoizationCacheEntries:I

    return-void
.end method

.method public recognitionException(Lorg/antlr/runtime/RecognitionException;)V
    .locals 0

    .line 387
    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget p1, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numReportedErrors:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numReportedErrors:I

    return-void
.end method

.method public rewind()V
    .locals 1

    .line 376
    sget-boolean p0, Lorg/antlr/runtime/debug/Profiler;->dump:Z

    if-eqz p0, :cond_0

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "rewind"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public rewind(I)V
    .locals 2

    .line 371
    sget-boolean p0, Lorg/antlr/runtime/debug/Profiler;->dump:Z

    if-eqz p0, :cond_0

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "rewind "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public semanticPredicate(ZLjava/lang/String;)V
    .locals 2

    .line 392
    iget-object p1, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v0, p1, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numSemanticPredicates:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p1, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numSemanticPredicates:I

    .line 393
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/Profiler;->inDecision()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 394
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/Profiler;->currentDecision()Lorg/antlr/runtime/debug/Profiler$DecisionEvent;

    move-result-object p0

    .line 395
    iput-boolean v1, p0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->evalSemPred:Z

    .line 396
    iget-object p1, p0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->decision:Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    iget v0, p1, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->numSemPredEvals:I

    add-int/2addr v0, v1

    iput v0, p1, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->numSemPredEvals:I

    .line 397
    sget-boolean p1, Lorg/antlr/runtime/debug/Profiler;->dump:Z

    if-eqz p1, :cond_0

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eval "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " in "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->decision:Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    iget-object v0, v0, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->ruleName:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "-"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->decision:Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    iget p0, p0, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->decision:I

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setParser(Lorg/antlr/runtime/debug/DebugParser;)V
    .locals 0

    .line 446
    iput-object p1, p0, Lorg/antlr/runtime/debug/Profiler;->parser:Lorg/antlr/runtime/debug/DebugParser;

    return-void
.end method

.method public terminate()V
    .locals 6

    .line 404
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->decisionEvents:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;

    .line 406
    iget-object v2, v1, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->decision:Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    iget v3, v2, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->avgk:F

    iget v4, v1, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->k:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iput v3, v2, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->avgk:F

    .line 407
    iget-object v2, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v3, v2, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->avgkPerDecisionEvent:F

    iget v4, v1, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->k:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iput v3, v2, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->avgkPerDecisionEvent:F

    .line 408
    iget-boolean v2, v1, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->backtracks:Z

    if-eqz v2, :cond_0

    .line 409
    iget-object v2, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v3, v2, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->avgkPerBacktrackingDecisionEvent:F

    iget v1, v1, Lorg/antlr/runtime/debug/Profiler$DecisionEvent;->k:I

    int-to-float v1, v1

    add-float/2addr v3, v1

    iput v3, v2, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->avgkPerBacktrackingDecisionEvent:F

    goto :goto_0

    .line 412
    :cond_1
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    const/4 v1, 0x0

    iput v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->averageDecisionPercentBacktracks:F

    .line 413
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->decisions:Lorg/antlr/runtime/misc/DoubleKeyMap;

    invoke-virtual {v0}, Lorg/antlr/runtime/misc/DoubleKeyMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

    .line 414
    iget-object v2, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v3, v2, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numDecisionsCovered:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numDecisionsCovered:I

    .line 415
    iget v2, v1, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->avgk:F

    float-to-double v2, v2

    iget v4, v1, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->n:I

    int-to-double v4, v4

    div-double/2addr v2, v4

    double-to-float v2, v2

    iput v2, v1, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->avgk:F

    .line 416
    iget-boolean v2, v1, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->couldBacktrack:Z

    if-eqz v2, :cond_3

    .line 417
    iget-object v2, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v3, v2, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numDecisionsThatPotentiallyBacktrack:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numDecisionsThatPotentiallyBacktrack:I

    .line 418
    iget v2, v1, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->numBacktrackOccurrences:I

    int-to-float v2, v2

    iget v3, v1, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->n:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 420
    iget-object v3, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v4, v3, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->averageDecisionPercentBacktracks:F

    add-float/2addr v4, v2

    iput v4, v3, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->averageDecisionPercentBacktracks:F

    .line 423
    :cond_3
    iget v1, v1, Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;->numBacktrackOccurrences:I

    if-lez v1, :cond_2

    .line 424
    iget-object v1, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v2, v1, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numDecisionsThatDoBacktrack:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numDecisionsThatDoBacktrack:I

    goto :goto_1

    .line 427
    :cond_4
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->averageDecisionPercentBacktracks:F

    iget-object v2, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v2, v2, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numDecisionsThatPotentiallyBacktrack:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    iput v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->averageDecisionPercentBacktracks:F

    .line 428
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->averageDecisionPercentBacktracks:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    iput v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->averageDecisionPercentBacktracks:F

    .line 429
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->avgkPerDecisionEvent:F

    iget-object v2, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v2, v2, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numDecisionEvents:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    iput v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->avgkPerDecisionEvent:F

    .line 430
    iget-object v0, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->avgkPerBacktrackingDecisionEvent:F

    float-to-double v1, v1

    iget-object v3, p0, Lorg/antlr/runtime/debug/Profiler;->stats:Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    iget v3, v3, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->numBacktrackOccurrences:I

    int-to-double v3, v3

    div-double/2addr v1, v3

    double-to-float v1, v1

    iput v1, v0, Lorg/antlr/runtime/debug/Profiler$ProfileStats;->avgkPerBacktrackingDecisionEvent:F

    .line 432
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0}, Lorg/antlr/runtime/debug/Profiler;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 433
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0}, Lorg/antlr/runtime/debug/Profiler;->getDecisionStatsDump()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method protected toArray(Ljava/util/List;)[I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)[I"
        }
    .end annotation

    .line 715
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [I

    const/4 v0, 0x0

    .line 716
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 717
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 718
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aput v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public toNotifyString()Ljava/lang/String;
    .locals 2

    .line 452
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "3\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 455
    iget-object p0, p0, Lorg/antlr/runtime/debug/Profiler;->parser:Lorg/antlr/runtime/debug/DebugParser;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 510
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 515
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/Profiler;->getReport()Lorg/antlr/runtime/debug/Profiler$ProfileStats;

    move-result-object p0

    invoke-static {p0}, Lorg/antlr/runtime/debug/Profiler;->toString(Lorg/antlr/runtime/debug/Profiler$ProfileStats;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected trim([II)[I
    .locals 1

    .line 706
    array-length p0, p1

    if-ge p2, p0, :cond_0

    .line 707
    new-array p0, p2, [I

    const/4 v0, 0x0

    .line 708
    invoke-static {p1, v0, p0, v0, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0

    :cond_0
    return-object p1
.end method
