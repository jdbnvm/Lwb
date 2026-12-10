package com.p007bo.injector;

import android.content.Context;
import android.net.Uri;
import java.io.InputStream;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.p015io.ByteStreamsKt;
import kotlin.p015io.CloseableKt;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: MainActivity.kt */
@Metadata(m216d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0012\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, m217d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, m218k = 3, m219mv = {2, 4, 0}, m221xi = 1328)
@DebugMetadata(m227c = "com.bo.injector.MainActivityKt$Screen$ballPick$1$1$1$bytes$1", m228f = "MainActivity.kt", m229i = {}, m230l = {}, m231m = "invokeSuspend", m232n = {}, m233nl = {}, m234s = {}, m235v = 2)
/* loaded from: classes2.dex */
final class MainActivityKt$Screen$ballPick$1$1$1$bytes$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super byte[]>, Object> {
    final /* synthetic */ Context $ctx;
    final /* synthetic */ Uri $uri;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityKt$Screen$ballPick$1$1$1$bytes$1(Context context, Uri uri, Continuation<? super MainActivityKt$Screen$ballPick$1$1$1$bytes$1> continuation) {
        super(2, continuation);
        this.$ctx = context;
        this.$uri = uri;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MainActivityKt$Screen$ballPick$1$1$1$bytes$1(this.$ctx, this.$uri, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super byte[]> continuation) {
        return ((MainActivityKt$Screen$ballPick$1$1$1$bytes$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        try {
            InputStream openInputStream = this.$ctx.getContentResolver().openInputStream(this.$uri);
            if (openInputStream != null) {
                InputStream inputStream = openInputStream;
                try {
                    byte[] readBytes = ByteStreamsKt.readBytes(inputStream);
                    CloseableKt.closeFinally(inputStream, null);
                    return readBytes;
                } finally {
                }
            }
        } catch (Throwable unused) {
        }
        return null;
    }
}
