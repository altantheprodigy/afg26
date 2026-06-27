import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:training/features/cafes/presentation/widgets/menu_card.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../data/repositories/cafe_repository.dart';
import '../bloc/detail/cafe_detail_bloc.dart';
import '../bloc/detail/cafe_detail_event.dart';
import '../bloc/detail/cafe_detail_state.dart';

class CafeDetailPage extends StatelessWidget {
  final int cafeId;
  final String cafeName;

  const CafeDetailPage({
    super.key,
    required this.cafeId,
    required this.cafeName,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CafeDetailBloc(
        cafeRepository: context.read<CafeRepository>(),
      )..add(FetchCafeDetail(cafeId)),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: BlocBuilder<CafeDetailBloc, CafeDetailState>(
          builder: (context, state) {
            if (state is CafeDetailLoading || state is CafeDetailInitial) {
              return Scaffold(
                appBar: AppBar(backgroundColor: AppColors.primary, title: Text(cafeName)),
                backgroundColor: AppColors.background,
                body: const LoadingView(),
              );
            } else if (state is CafeDetailError) {
              return Scaffold(
                appBar: AppBar(backgroundColor: AppColors.primary, title: Text(cafeName)),
                backgroundColor: AppColors.background,
                body: ErrorView(
                  message: state.message,
                  onRetry: () {
                    context.read<CafeDetailBloc>().add(FetchCafeDetail(cafeId));
                  },
                ),
              );
            } else if (state is CafeDetailLoaded) {
              final detail = state.detail;
              final menus = state.menus;
              
              final imageUrl = detail.thumbnail.startsWith('/')
                  ? '${ApiConstants.baseUrl}${detail.thumbnail}'
                  : detail.thumbnail;

              return CustomScrollView(
                slivers: [
                  SliverAppBar(
                    expandedHeight: 250,
                    pinned: true,
                    backgroundColor: AppColors.primary,
                    flexibleSpace: FlexibleSpaceBar(
                      title: Text(detail.name, style: AppTypography.titleMedium),
                      background: CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover,
                        color: Colors.black.withValues(alpha: 0.4),
                        colorBlendMode: BlendMode.darken,
                        placeholder: (context, url) => const LoadingView(),
                        errorWidget: (context, url, error) => const Icon(Icons.coffee, size: 50, color: AppColors.textSecondary),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.star, color: Colors.amber, size: 20),
                                  const SizedBox(width: 4),
                                  Text('${detail.rating} (${detail.reviewCount} ulasan)', style: AppTypography.bodyMedium),
                                ],
                              ),
                              Text(detail.priceRange, style: AppTypography.bodyMedium.copyWith(color: AppColors.accent, fontWeight: FontWeight.bold)),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text('Deskripsi', style: AppTypography.titleMedium),
                          const SizedBox(height: 8),
                          Text(detail.description, style: AppTypography.bodyMedium),
                          const SizedBox(height: 16),
                          _buildInfoRow(Icons.location_on, detail.address),
                          const SizedBox(height: 8),
                          _buildInfoRow(Icons.access_time, detail.hours),
                          const SizedBox(height: 8),
                          _buildInfoRow(Icons.phone, detail.phone),
                          const SizedBox(height: 8),
                          _buildInfoRow(Icons.camera_alt, detail.instagram),
                          const SizedBox(height: 24),
                          Text('Menu', style: AppTypography.titleLarge),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                  menus.isEmpty
                      ? SliverToBoxAdapter(
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(32.0),
                              child: Text('Belum ada menu.', style: AppTypography.bodyMedium),
                            ),
                          ),
                        )
                      : SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                child: MenuCard(menu: menus[index]),
                              );
                            },
                            childCount: menus.length,
                          ),
                        ),
                  const SliverToBoxAdapter(
                    child: SizedBox(height: 32),
                  ),
                ],
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.textSecondary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: AppTypography.bodyMedium),
        ),
      ],
    );
  }
}
