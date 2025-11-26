// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detail_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(detailRepository)
const detailRepositoryProvider = DetailRepositoryProvider._();

final class DetailRepositoryProvider extends $FunctionalProvider<
    DetailRepository,
    DetailRepository,
    DetailRepository> with $Provider<DetailRepository> {
  const DetailRepositoryProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'detailRepositoryProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$detailRepositoryHash();

  @$internal
  @override
  $ProviderElement<DetailRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DetailRepository create(Ref ref) {
    return detailRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DetailRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DetailRepository>(value),
    );
  }
}

String _$detailRepositoryHash() => r'3217a8935ed1d91bb322af8f2c5d987e643e9e77';
