import 'package:iconsax/iconsax.dart';
import '../../../../data/services/exporter.dart';
import '../../controllers/my_policies_search_controller.dart';

class SearchContainer extends StatelessWidget {
  const SearchContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MyPoliciesSearchController());

    return Form(
      key: controller.searchFormKey,
      child: TextFormField(
        controller: controller.searchController,
        decoration: InputDecoration(
          labelText: TTexts.searchLabel.tr,
          prefixIcon: const Icon(Iconsax.search_normal),
          suffixIcon: PopupMenuButton<String>(
            icon: const Icon(Icons.filter_list),
            tooltip: "Filter",
            color: TColors.white,
            onSelected: (value) => controller.setSelectedFilter(value),
            itemBuilder: (context) => controller.filterOptions
                .map(
                  (option) => PopupMenuItem(
                value: option,
                child: Text(option),
              ),
            )
                .toList(),
          ),
        ),
        onChanged: controller.onSearchChanged,
      )
    );
  }
}
