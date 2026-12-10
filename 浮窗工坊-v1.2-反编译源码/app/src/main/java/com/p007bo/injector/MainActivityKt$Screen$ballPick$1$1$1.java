package com.p007bo.injector;

import android.content.Context;
import android.net.Uri;
import androidx.compose.runtime.MutableState;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* compiled from: MainActivity.kt */
@Metadata(m216d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, m217d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, m218k = 3, m219mv = {2, 4, 0}, m221xi = 1328)
@DebugMetadata(m227c = "com.bo.injector.MainActivityKt$Screen$ballPick$1$1$1", m228f = "MainActivity.kt", m229i = {}, m230l = {255}, m231m = "invokeSuspend", m232n = {}, m233nl = {262}, m234s = {}, m235v = 2)
/* loaded from: classes2.dex */
final class MainActivityKt$Screen$ballPick$1$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<Integer> $ballIdx$delegate;
    final /* synthetic */ Context $ctx;
    final /* synthetic */ MutableState<byte[]> $customBall$delegate;
    final /* synthetic */ MutableState<String> $error$delegate;
    final /* synthetic */ Uri $uri;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityKt$Screen$ballPick$1$1$1(Context context, Uri uri, MutableState<byte[]> mutableState, MutableState<Integer> mutableState2, MutableState<String> mutableState3, Continuation<? super MainActivityKt$Screen$ballPick$1$1$1> continuation) {
        super(2, continuation);
        this.$ctx = context;
        this.$uri = uri;
        this.$customBall$delegate = mutableState;
        this.$ballIdx$delegate = mutableState2;
        this.$error$delegate = mutableState3;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MainActivityKt$Screen$ballPick$1$1$1(this.$ctx, this.$uri, this.$customBall$delegate, this.$ballIdx$delegate, this.$error$delegate, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((MainActivityKt$Screen$ballPick$1$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            this.label = 1;
            obj = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityKt$Screen$ballPick$1$1$1$bytes$1(this.$ctx, this.$uri, null), this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        byte[] bArr = (byte[]) obj;
        if (bArr == null) {
            this.$error$delegate.setValue("读取图片失败");
        } else {
            this.$customBall$delegate.setValue(bArr);
            MainActivityKt.Screen$lambda$35(this.$ballIdx$delegate, 4);
        }
        return Unit.INSTANCE;
    }
}
