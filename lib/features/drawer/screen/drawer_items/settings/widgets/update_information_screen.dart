

import '../../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../../data/services/exporter.dart';

class UpdateInformationScreen extends StatelessWidget {
  const UpdateInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: TAppBar(
        title: Text(TTexts.updateInformationTitle.tr),
      ),
      body: SingleChildScrollView(child: Column(
        children: [

        ],
      )),
    );
  }
}
