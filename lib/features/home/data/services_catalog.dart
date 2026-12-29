// features/home/data/services_catalog.dart
import '../../../core/constants/app_images.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/service_item.dart';

class ServicesCatalog {
  ServicesCatalog._();

  static List<ServiceItem> of(AppLocalizations l) => [
        ServiceItem(title: l.svcBuildTitle, subItems: [
          ServiceSubItem(title: l.svcVillasTitle, description: l.svcVillasDesc, image: AppImages.svcVilla),
          ServiceSubItem(title: l.svcBuildingsTitle, description: l.svcBuildingsDesc, image: AppImages.svcBuilding),
          ServiceSubItem(title: l.svcTowersTitle, description: l.svcTowersDesc, image: AppImages.svcTower),
        ]),
        ServiceItem(title: l.svcRestoreTitle, subItems: [
          ServiceSubItem(title: l.svcReinforceTitle, description: l.svcReinforceDesc, image: AppImages.svcRestoration),
          ServiceSubItem(title: l.svcRenovateTitle, description: l.svcRenovateDesc, image: AppImages.svcRestoration),
        ]),
        ServiceItem(title: l.svcFinishTitle, subItems: [
          ServiceSubItem(title: l.svcFinishInTitle, description: l.svcFinishInDesc, image: AppImages.svcFinishingInterior),
          ServiceSubItem(title: l.svcFinishOutTitle, description: l.svcFinishOutDesc, image: AppImages.svcFinishingExterior),
        ]),
        ServiceItem(title: l.svcCuttingTitle, subItems: [
          ServiceSubItem(title: l.svcCuttingTitle, description: l.svcCuttingDesc, image: AppImages.svcConcreteCutting),
        ]),
        ServiceItem(title: l.svcEquipTitle, subItems: [
          ServiceSubItem(title: l.svcRentTitle, description: l.svcRentDesc, image: AppImages.svcEquipment),
          ServiceSubItem(title: l.svcSaleTitle, description: l.svcSaleDesc, image: AppImages.svcEquipment),
        ]),
      ];
}
