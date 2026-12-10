package com.p007bo.injector;

import androidx.compose.foundation.layout.BoxKt;
import androidx.compose.foundation.layout.BoxScopeInstance;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.layout.WindowInsets;
import androidx.compose.foundation.layout.WindowInsetsPaddingKt;
import androidx.compose.foundation.layout.WindowInsets_androidKt;
import androidx.compose.material3.ColorScheme;
import androidx.compose.material3.MaterialThemeKt;
import androidx.compose.material3.SurfaceKt;
import androidx.compose.material3.TextKt;
import androidx.compose.p000ui.Alignment;
import androidx.compose.p000ui.ComposedModifierKt;
import androidx.compose.p000ui.Modifier;
import androidx.compose.p000ui.layout.MeasurePolicy;
import androidx.compose.p000ui.node.ComposeUiNode;
import androidx.compose.p000ui.unit.TextUnitKt;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.Updater;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: MainActivity.kt */
@Metadata(m218k = 3, m219mv = {2, 4, 0}, m221xi = 48)
/* loaded from: classes2.dex */
public final class ComposableSingletons$MainActivityKt {
    public static final ComposableSingletons$MainActivityKt INSTANCE = new ComposableSingletons$MainActivityKt();

    /* renamed from: lambda$-167931113, reason: not valid java name */
    private static Function2<Composer, Integer, Unit> f511lambda$167931113 = ComposableLambdaKt.composableLambdaInstance(-167931113, false, new Function2() { // from class: com.bo.injector.ComposableSingletons$MainActivityKt$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(Object obj, Object obj2) {
            return ComposableSingletons$MainActivityKt.lambda__167931113$lambda$0((Composer) obj, ((Integer) obj2).intValue());
        }
    });
    private static Function2<Composer, Integer, Unit> lambda$962312252 = ComposableLambdaKt.composableLambdaInstance(962312252, false, new Function2() { // from class: com.bo.injector.ComposableSingletons$MainActivityKt$$ExternalSyntheticLambda1
        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(Object obj, Object obj2) {
            return ComposableSingletons$MainActivityKt.lambda_962312252$lambda$0((Composer) obj, ((Integer) obj2).intValue());
        }
    });
    private static Function2<Composer, Integer, Unit> lambda$789324688 = ComposableLambdaKt.composableLambdaInstance(789324688, false, new Function2() { // from class: com.bo.injector.ComposableSingletons$MainActivityKt$$ExternalSyntheticLambda2
        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(Object obj, Object obj2) {
            return ComposableSingletons$MainActivityKt.lambda_789324688$lambda$0((Composer) obj, ((Integer) obj2).intValue());
        }
    });

    /* renamed from: lambda$-1493986339, reason: not valid java name */
    private static Function3<RowScope, Composer, Integer, Unit> f509lambda$1493986339 = ComposableLambdaKt.composableLambdaInstance(-1493986339, false, new Function3() { // from class: com.bo.injector.ComposableSingletons$MainActivityKt$$ExternalSyntheticLambda3
        @Override // kotlin.jvm.functions.Function3
        public final Object invoke(Object obj, Object obj2, Object obj3) {
            return ComposableSingletons$MainActivityKt.lambda__1493986339$lambda$0((RowScope) obj, (Composer) obj2, ((Integer) obj3).intValue());
        }
    });

    /* renamed from: lambda$-303513963, reason: not valid java name */
    private static Function3<RowScope, Composer, Integer, Unit> f512lambda$303513963 = ComposableLambdaKt.composableLambdaInstance(-303513963, false, new Function3() { // from class: com.bo.injector.ComposableSingletons$MainActivityKt$$ExternalSyntheticLambda4
        @Override // kotlin.jvm.functions.Function3
        public final Object invoke(Object obj, Object obj2, Object obj3) {
            return ComposableSingletons$MainActivityKt.lambda__303513963$lambda$0((RowScope) obj, (Composer) obj2, ((Integer) obj3).intValue());
        }
    });

    /* renamed from: lambda$-1641707388, reason: not valid java name */
    private static Function3<RowScope, Composer, Integer, Unit> f510lambda$1641707388 = ComposableLambdaKt.composableLambdaInstance(-1641707388, false, new Function3() { // from class: com.bo.injector.ComposableSingletons$MainActivityKt$$ExternalSyntheticLambda5
        @Override // kotlin.jvm.functions.Function3
        public final Object invoke(Object obj, Object obj2, Object obj3) {
            return ComposableSingletons$MainActivityKt.lambda__1641707388$lambda$0((RowScope) obj, (Composer) obj2, ((Integer) obj3).intValue());
        }
    });
    private static Function3<RowScope, Composer, Integer, Unit> lambda$1771371501 = ComposableLambdaKt.composableLambdaInstance(1771371501, false, new Function3() { // from class: com.bo.injector.ComposableSingletons$MainActivityKt$$ExternalSyntheticLambda6
        @Override // kotlin.jvm.functions.Function3
        public final Object invoke(Object obj, Object obj2, Object obj3) {
            return ComposableSingletons$MainActivityKt.lambda_1771371501$lambda$0((RowScope) obj, (Composer) obj2, ((Integer) obj3).intValue());
        }
    });

    /* renamed from: getLambda$-1493986339$app, reason: not valid java name */
    public final Function3<RowScope, Composer, Integer, Unit> m7775getLambda$1493986339$app() {
        return f509lambda$1493986339;
    }

    /* renamed from: getLambda$-1641707388$app, reason: not valid java name */
    public final Function3<RowScope, Composer, Integer, Unit> m7776getLambda$1641707388$app() {
        return f510lambda$1641707388;
    }

    /* renamed from: getLambda$-167931113$app, reason: not valid java name */
    public final Function2<Composer, Integer, Unit> m7777getLambda$167931113$app() {
        return f511lambda$167931113;
    }

    /* renamed from: getLambda$-303513963$app, reason: not valid java name */
    public final Function3<RowScope, Composer, Integer, Unit> m7778getLambda$303513963$app() {
        return f512lambda$303513963;
    }

    public final Function3<RowScope, Composer, Integer, Unit> getLambda$1771371501$app() {
        return lambda$1771371501;
    }

    public final Function2<Composer, Integer, Unit> getLambda$789324688$app() {
        return lambda$789324688;
    }

    public final Function2<Composer, Integer, Unit> getLambda$962312252$app() {
        return lambda$962312252;
    }

    static final Unit lambda_789324688$lambda$0(Composer composer, int i) {
        ColorScheme colorScheme;
        ComposerKt.sourceInformation(composer, "C122@4818L278:MainActivity.kt#hkj0so");
        if (composer.shouldExecute((i & 3) != 2, i & 1)) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(789324688, i, -1, "com.bo.injector.ComposableSingletons$MainActivityKt.lambda$789324688.<anonymous> (MainActivity.kt:122)");
            }
            colorScheme = MainActivityKt.scheme;
            MaterialThemeKt.MaterialTheme(colorScheme, null, null, lambda$962312252, composer, 3078, 6);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composer.skipToGroupEnd();
        }
        return Unit.INSTANCE;
    }

    static final Unit lambda_962312252$lambda$0(Composer composer, int i) {
        long j;
        ComposerKt.sourceInformation(composer, "C123@4872L210:MainActivity.kt#hkj0so");
        if (composer.shouldExecute((i & 3) != 2, i & 1)) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(962312252, i, -1, "com.bo.injector.ComposableSingletons$MainActivityKt.lambda$962312252.<anonymous> (MainActivity.kt:123)");
            }
            j = MainActivityKt.f249Bg;
            SurfaceKt.m2779SurfaceT9BRK9s(SizeKt.fillMaxSize$default(Modifier.INSTANCE, 0.0f, 1, null), null, j, 0L, 0.0f, 0.0f, null, f511lambda$167931113, composer, 12583302, 122);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composer.skipToGroupEnd();
        }
        return Unit.INSTANCE;
    }

    static final Unit lambda__167931113$lambda$0(Composer composer, int i) {
        ComposerKt.sourceInformation(composer, "C124@4995L10,124@4949L115:MainActivity.kt#hkj0so");
        if (!composer.shouldExecute((i & 3) != 2, i & 1)) {
            composer.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-167931113, i, -1, "com.bo.injector.ComposableSingletons$MainActivityKt.lambda$-167931113.<anonymous> (MainActivity.kt:124)");
            }
            Modifier windowInsetsPadding = WindowInsetsPaddingKt.windowInsetsPadding(Modifier.INSTANCE, WindowInsets_androidKt.getSystemBars(WindowInsets.INSTANCE, composer, 6));
            ComposerKt.sourceInformationMarkerStart(composer, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
            MeasurePolicy maybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.INSTANCE.getTopStart(), false);
            ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
            CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
            Modifier materializeModifier = ComposedModifierKt.materializeModifier(composer, windowInsetsPadding);
            Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composer.startReusableNode();
            if (composer.getInserting()) {
                composer.createNode(constructor);
            } else {
                composer.useNode();
            }
            Composer m4230constructorimpl = Updater.m4230constructorimpl(composer);
            Updater.m4237setimpl(m4230constructorimpl, maybeCachedBoxMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m4237setimpl(m4230constructorimpl, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (m4230constructorimpl.getInserting() || !Intrinsics.areEqual(m4230constructorimpl.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                m4230constructorimpl.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                m4230constructorimpl.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.m4237setimpl(m4230constructorimpl, materializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composer, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
            BoxScopeInstance boxScopeInstance = BoxScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composer, -768255286, "C125@5034L8:MainActivity.kt#hkj0so");
            MainActivityKt.Screen(composer, 0);
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            composer.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        return Unit.INSTANCE;
    }

    static final Unit lambda__1493986339$lambda$0(RowScope Button, Composer composer, int i) {
        long j;
        Intrinsics.checkNotNullParameter(Button, "$this$Button");
        ComposerKt.sourceInformation(composer, "C478@20152L51:MainActivity.kt#hkj0so");
        if (composer.shouldExecute((i & 17) != 16, i & 1)) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1493986339, i, -1, "com.bo.injector.ComposableSingletons$MainActivityKt.lambda$-1493986339.<anonymous> (MainActivity.kt:478)");
            }
            long sp = TextUnitKt.getSp(14);
            j = MainActivityKt.TextMain;
            TextKt.m2922TextNvy7gAk("预览悬浮窗效果", null, j, null, sp, null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24966, 0, 262122);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composer.skipToGroupEnd();
        }
        return Unit.INSTANCE;
    }

    static final Unit lambda__303513963$lambda$0(RowScope Button, Composer composer, int i) {
        Intrinsics.checkNotNullParameter(Button, "$this$Button");
        ComposerKt.sourceInformation(composer, "C527@22365L13:MainActivity.kt#hkj0so");
        if (composer.shouldExecute((i & 17) != 16, i & 1)) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-303513963, i, -1, "com.bo.injector.ComposableSingletons$MainActivityKt.lambda$-303513963.<anonymous> (MainActivity.kt:527)");
            }
            TextKt.m2922TextNvy7gAk("安装到手机", null, 0L, null, 0L, null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 6, 0, 262142);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composer.skipToGroupEnd();
        }
        return Unit.INSTANCE;
    }

    static final Unit lambda__1641707388$lambda$0(RowScope TextButton, Composer composer, int i) {
        long j;
        Intrinsics.checkNotNullParameter(TextButton, "$this$TextButton");
        ComposerKt.sourceInformation(composer, "C533@22688L50:MainActivity.kt#hkj0so");
        if (composer.shouldExecute((i & 17) != 16, i & 1)) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1641707388, i, -1, "com.bo.injector.ComposableSingletons$MainActivityKt.lambda$-1641707388.<anonymous> (MainActivity.kt:533)");
            }
            j = MainActivityKt.TextDim;
            TextKt.m2922TextNvy7gAk("开启悬浮窗权限", null, j, null, TextUnitKt.getSp(13), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24966, 0, 262122);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composer.skipToGroupEnd();
        }
        return Unit.INSTANCE;
    }

    static final Unit lambda_1771371501$lambda$0(RowScope TextButton, Composer composer, int i) {
        long j;
        Intrinsics.checkNotNullParameter(TextButton, "$this$TextButton");
        ComposerKt.sourceInformation(composer, "C537@22918L49:MainActivity.kt#hkj0so");
        if (composer.shouldExecute((i & 17) != 16, i & 1)) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1771371501, i, -1, "com.bo.injector.ComposableSingletons$MainActivityKt.lambda$1771371501.<anonymous> (MainActivity.kt:537)");
            }
            j = MainActivityKt.TextDim;
            TextKt.m2922TextNvy7gAk("启动目标应用", null, j, null, TextUnitKt.getSp(13), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24966, 0, 262122);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composer.skipToGroupEnd();
        }
        return Unit.INSTANCE;
    }
}
