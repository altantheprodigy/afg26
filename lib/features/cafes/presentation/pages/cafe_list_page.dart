import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:training/features/cafes/presentation/widgets/cafe_card.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../bloc/cafe_bloc.dart';
import '../bloc/cafe_event.dart';
import '../bloc/cafe_state.dart';

class CafeListPage extends StatefulWidget {
  const CafeListPage({super.key});

  @override
  State<CafeListPage> createState() => _CafeListPageState();
}

class _CafeListPageState extends State<CafeListPage> {
  String _selectedCategory = ApiConstants.cafeCategories.first;

  @override
  void initState() {
    super.initState();
    _fetchCafes();
  }

  void _fetchCafes() {
    context.read<CafeBloc>().add(FetchCafes(category: _selectedCategory));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: Text('Tempat Ngopi Hits', style: AppTypography.titleLarge),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: _buildCategorySelector(),
        ),
      ),
      body: BlocBuilder<CafeBloc, CafeState>(
        builder: (context, state) {
          if (state is CafeLoading || state is CafeInitial) {
            return const LoadingView();
          } else if (state is CafeError) {
            return ErrorView(
              message: state.message,
              onRetry: _fetchCafes,
            );
          } else if (state is CafeLoaded) {
            final cafes = state.cafes;
            if (cafes.isEmpty) {
              return Center(
                child: Text('Belum ada cafe di kategori ini.', style: AppTypography.bodyLarge),
              );
            }
            return RefreshIndicator(
              onRefresh: () async {
                _fetchCafes();
              },
              color: AppColors.accent,
              backgroundColor: AppColors.primary,
              child: GridView.builder(
                padding: const EdgeInsets.all(16.0),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.65, // Adjusted aspect ratio for new card design
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: cafes.length,
                itemBuilder: (context, index) {
                  return CafeCard(cafe: cafes[index]);
                },
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildCategorySelector() {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        itemCount: ApiConstants.cafeCategories.length,
        itemBuilder: (context, index) {
          final category = ApiConstants.cafeCategories[index];
          final isSelected = category == _selectedCategory;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              label: Text(
                category.toUpperCase(),
                style: TextStyle(
                  color: isSelected ? AppColors.primary : AppColors.textPrimary,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              selected: isSelected,
              selectedColor: AppColors.accent,
              backgroundColor: AppColors.secondary,
              onSelected: (selected) {
                if (selected && _selectedCategory != category) {
                  setState(() {
                    _selectedCategory = category;
                  });
                  _fetchCafes();
                }
              },
            ),
          );
        },
      ),
    );
  }
}
