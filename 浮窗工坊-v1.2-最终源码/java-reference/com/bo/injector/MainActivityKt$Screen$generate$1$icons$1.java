package com.bo.injector;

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
@Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0010\u0012\n\u0002\u0018\u0002\u0010\u0000\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001*\u00020\u0004H\n"}, d2 = {"<anonymous>", "", "", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 4, 0}, xi = 1328)
@DebugMetadata(c = "com.bo.injector.MainActivityKt$Screen$generate$1$icons$1", f = "MainActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, nl = {}, s = {}, v = 2)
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
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        Map mapMutableMapOf = MapsKt.mutableMapOf(TuplesKt.to("assets/bo_icon_mem.png", MainActivityKt.readAsset(this.$ctx, "icon_mem.png")), TuplesKt.to("assets/bo_icon_img.png", MainActivityKt.readAsset(this.$ctx, "icon_img.png")), TuplesKt.to("assets/bo_icon_net.png", MainActivityKt.readAsset(this.$ctx, "icon_net.png")), TuplesKt.to("assets/bo_icon_file.png", MainActivityKt.readAsset(this.$ctx, "icon_file.png")));
        int iScreen$lambda$34 = MainActivityKt.Screen$lambda$34(this.$ballIdx$delegate);
        byte[] bArrScreen$lambda$37 = iScreen$lambda$34 != 1 ? iScreen$lambda$34 != 2 ? iScreen$lambda$34 != 3 ? iScreen$lambda$34 != 4 ? null : MainActivityKt.Screen$lambda$37(this.$customBall$delegate) : MainActivityKt.readAsset(this.$ctx, "ball_pink.png") : MainActivityKt.readAsset(this.$ctx, "ball_green.png") : MainActivityKt.readAsset(this.$ctx, "ball_blue.png");
        if (bArrScreen$lambda$37 != null) {
            if (!(bArrScreen$lambda$37.length == 0)) {
                mapMutableMapOf.put("assets/bo_ball.png", bArrScreen$lambda$37);
            }
        }
        if (MainActivityKt.Screen$lambda$40(this.$bgIdx$delegate) == 1 && MainActivityKt.Screen$lambda$43(this.$customBg$delegate) != null) {
            byte[] bArrScreen$lambda$43 = MainActivityKt.Screen$lambda$43(this.$customBg$delegate);
            Intrinsics.checkNotNull(bArrScreen$lambda$43);
            if (!(bArrScreen$lambda$43.length == 0)) {
                byte[] bArrScreen$lambda$432 = MainActivityKt.Screen$lambda$43(this.$customBg$delegate);
                Intrinsics.checkNotNull(bArrScreen$lambda$432);
                mapMutableMapOf.put("assets/bo_bg.png", bArrScreen$lambda$432);
            }
        }
        return mapMutableMapOf;
    }
}
