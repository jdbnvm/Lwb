package com.p007bo.injector;

import android.content.Context;
import androidx.compose.runtime.MutableState;
import java.util.Map;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: MainActivity.kt */
@Metadata(m216d1 = {"\u0000\u0012\n\u0000\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0010\u0012\n\u0002\u0018\u0002\u0010\u0000\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001*\u00020\u0004H\n"}, m217d2 = {"<anonymous>", "", "", "", "Lkotlinx/coroutines/CoroutineScope;"}, m218k = 3, m219mv = {2, 4, 0}, m221xi = 1328)
@DebugMetadata(m227c = "com.bo.injector.MainActivityKt$Screen$generate$1$icons$1", m228f = "MainActivity.kt", m229i = {}, m230l = {}, m231m = "invokeSuspend", m232n = {}, m233nl = {}, m234s = {}, m235v = 2)
/* loaded from: classes2.dex */
final class MainActivityKt$Screen$generate$1$icons$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Map<String, byte[]>>, Object> {
    final /* synthetic */ MutableState<Integer> $ballIdx$delegate;
    final /* synthetic */ MutableState<Integer> $bgIdx$delegate;
    final /* synthetic */ Context $ctx;
    final /* synthetic */ MutableState<byte[]> $customBall$delegate;
    final /* synthetic */ MutableState<byte[]> $customBg$delegate;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityKt$Screen$generate$1$icons$1(Context context, MutableState<Integer> mutableState, MutableState<byte[]> mutableState2, MutableState<Integer> mutableState3, MutableState<byte[]> mutableState4, Continuation<? super MainActivityKt$Screen$generate$1$icons$1> continuation) {
        super(2, continuation);
        this.$ctx = context;
        this.$ballIdx$delegate = mutableState;
        this.$customBall$delegate = mutableState2;
        this.$bgIdx$delegate = mutableState3;
        this.$customBg$delegate = mutableState4;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MainActivityKt$Screen$generate$1$icons$1(this.$ctx, this.$ballIdx$delegate, this.$customBall$delegate, this.$bgIdx$delegate, this.$customBg$delegate, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Map<String, byte[]>> continuation) {
        return ((MainActivityKt$Screen$generate$1$icons$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        byte[] readAsset;
        byte[] readAsset2;
        byte[] readAsset3;
        byte[] readAsset4;
        int Screen$lambda$34;
        int Screen$lambda$40;
        byte[] Screen$lambda$43;
        byte[] Screen$lambda$432;
        byte[] Screen$lambda$433;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label == 0) {
            ResultKt.throwOnFailure(obj);
            readAsset = MainActivityKt.readAsset(this.$ctx, "icon_mem.png");
            readAsset2 = MainActivityKt.readAsset(this.$ctx, "icon_img.png");
            readAsset3 = MainActivityKt.readAsset(this.$ctx, "icon_net.png");
            readAsset4 = MainActivityKt.readAsset(this.$ctx, "icon_file.png");
            Map mutableMapOf = MapsKt.mutableMapOf(TuplesKt.m224to("assets/bo_icon_mem.png", readAsset), TuplesKt.m224to("assets/bo_icon_img.png", readAsset2), TuplesKt.m224to("assets/bo_icon_net.png", readAsset3), TuplesKt.m224to("assets/bo_icon_file.png", readAsset4));
            Screen$lambda$34 = MainActivityKt.Screen$lambda$34(this.$ballIdx$delegate);
            byte[] Screen$lambda$37 = Screen$lambda$34 != 1 ? Screen$lambda$34 != 2 ? Screen$lambda$34 != 3 ? Screen$lambda$34 != 4 ? null : MainActivityKt.Screen$lambda$37(this.$customBall$delegate) : MainActivityKt.readAsset(this.$ctx, "ball_pink.png") : MainActivityKt.readAsset(this.$ctx, "ball_green.png") : MainActivityKt.readAsset(this.$ctx, "ball_blue.png");
            if (Screen$lambda$37 != null) {
                if (!(Screen$lambda$37.length == 0)) {
                    mutableMapOf.put("assets/bo_ball.png", Screen$lambda$37);
                }
            }
            Screen$lambda$40 = MainActivityKt.Screen$lambda$40(this.$bgIdx$delegate);
            if (Screen$lambda$40 == 1) {
                Screen$lambda$43 = MainActivityKt.Screen$lambda$43(this.$customBg$delegate);
                if (Screen$lambda$43 != null) {
                    Screen$lambda$432 = MainActivityKt.Screen$lambda$43(this.$customBg$delegate);
                    Intrinsics.checkNotNull(Screen$lambda$432);
                    if (!(Screen$lambda$432.length == 0)) {
                        Screen$lambda$433 = MainActivityKt.Screen$lambda$43(this.$customBg$delegate);
                        Intrinsics.checkNotNull(Screen$lambda$433);
                        mutableMapOf.put("assets/bo_bg.png", Screen$lambda$433);
                    }
                }
            }
            return mutableMapOf;
        }
        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
    }
}
