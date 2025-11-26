// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detail_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DetailViewmodel)
const detailViewmodelProvider = DetailViewmodelProvider._();

final class DetailViewmodelProvider
    extends $NotifierProvider<DetailViewmodel, AsyncValue<TopicModel>?> {
  const DetailViewmodelProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'detailViewmodelProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$detailViewmodelHash();

  @$internal
  @override
  DetailViewmodel create() => DetailViewmodel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<TopicModel>? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<TopicModel>?>(value),
    );
  }
}

String _$detailViewmodelHash() => r'5cb66824d06490c814dcfc5d6a76703afa850c83';

abstract class _$DetailViewmodel extends $Notifier<AsyncValue<TopicModel>?> {
  AsyncValue<TopicModel>? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<TopicModel>?, AsyncValue<TopicModel>?>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<AsyncValue<TopicModel>?, AsyncValue<TopicModel>?>,
        AsyncValue<TopicModel>?,
        Object?,
        Object?>;
    element.handleValue(ref, created);
  }
}
