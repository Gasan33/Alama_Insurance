import '../../../../common/widgets/layouts/list_layout.dart';
import '../../../../data/services/exporter.dart';
// import '../../../../utils/local_storage/storage_utility.dart';
import 'widget/notification_container.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final token = TLocalStorage().readData("TOKEN");
    // final isArabic = Get.locale?.languageCode == 'ar';

    final List<NotificationModel> notifications = [
      NotificationModel(
        title: TTexts.documentExpirationTitle.tr,
        time: "${TTexts.yesterday.tr} 7:20:18 AM",
        note: TTexts.documentExpirationNote.trParams({'car': 'Ford Explorer'}),
      ),
      NotificationModel(
        title: TTexts.paymentTitle.tr,
        time: "${TTexts.yesterday.tr} 7:20:18 AM",
        note: TTexts.paymentNote.tr,
      ),
      NotificationModel(
        title: TTexts.claimsReceivedTitle.tr,
        time: "${TTexts.yesterday.tr} 7:20:18 AM",
        note: TTexts.claimsReceivedNote.trParams({'claimNo': 'CLM-1005'}),
      ),
      NotificationModel(
        title: TTexts.claimsAcceptedTitle.tr,
        time: "${TTexts.yesterday.tr} 7:20:18 AM",
        note: TTexts.claimsAcceptedNote.trParams({'claimNo': 'CLM-9541'}),
      ),
      NotificationModel(
        title: TTexts.previewTitle.tr,
        time: "${TTexts.yesterday.tr} 7:20:18 AM",
        note: TTexts.previewNote.trParams({
          'location': 'Khartoum Examination Center',
        }),
      ),
      NotificationModel(
        title: TTexts.insuranceDocumentTitle.tr,
        time: "${TTexts.yesterday.tr} 7:20:18 AM",
        note: TTexts.insuranceDocumentNote.trParams({'documentNo': 'POL-7710'}),
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: TSizes.defaultSpace),

            /// Auth check
            // token != null
            //     ?
            Expanded(
              child: ListLayout(
                padding: const EdgeInsets.symmetric(horizontal: TSizes.sm),
                itemCount: notifications.length,
                separatorHeight: TSizes.md,
                physics: AlwaysScrollableScrollPhysics(),
                itemBuilder: (_, index) => NotificationContainer(
                  title: notifications[index].title,
                  time: notifications[index].time,
                  note: notifications[index].note,
                ),
              ),
            ),
            // : const YouMustLoginFirst(ignoreAppBar: true),
          ],
        ),
      ),
    );
  }
}

/// Optional: Extract model for clarity
class NotificationModel {
  final String title;
  final String time;
  final String note;

  NotificationModel({
    required this.title,
    required this.time,
    required this.note,
  });
}
