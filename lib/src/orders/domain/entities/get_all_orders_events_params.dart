import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_radio_tile.dart';
import 'package:bounce/bounce.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class GetAllOrdersEventsParams extends Equatable {
  final AllOrdersStatusTypes? type;
  const GetAllOrdersEventsParams({this.type = AllOrdersStatusTypes.all});

  Map<String, dynamic> toJson() {
    switch (type) {
      case AllOrdersStatusTypes.all:
        return {};
      default:
        return {
          "status": type?.toString(),
        };
    }
  }

  GetAllOrdersEventsParams copyWith({
    AllOrdersStatusTypes? type,
  }) {
    return GetAllOrdersEventsParams(
      type: type ?? this.type,
    );
  }

  @override
  List<Object?> get props => [type];
}

enum AllOrdersStatusTypes {
  all,
  newType,
  expired,
  used,
  preparing,
  delivering,
  done;

  static List<AllOrdersStatusTypes> get eventFilters {
    return [all, newType, expired, used];
  }

  static List<AllOrdersStatusTypes> get productFilters {
    return [all, newType, preparing, delivering, done];
  }

  Widget toWidget(bool isActive,
      {required void Function(AllOrdersStatusTypes e) onClick}) {
    return Bounce(
      onTap: () => onClick(this),
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.borderColor,
            )),
        padding: const EdgeInsets.symmetric(
          vertical: 13.5,
          horizontal: 16,
        ),
        child: Row(
          children: [
            Text(title),
            const Spacer(),
            AppRadioWidget(
              isSelected: isActive,
            ),
          ],
        ),
      ),
    );
  }

  String get title {
    switch (this) {
      case AllOrdersStatusTypes.all:
        return appLocalizer.allTypes;
      case AllOrdersStatusTypes.newType:
        return appLocalizer.newTypes;
      case AllOrdersStatusTypes.expired:
        return appLocalizer.expiredTypes;
      case AllOrdersStatusTypes.used:
        return appLocalizer.usedTypes;
      case AllOrdersStatusTypes.preparing:
        return appLocalizer.preparingTypes;
      case AllOrdersStatusTypes.delivering:
        return appLocalizer.deliveringTypes;
      case AllOrdersStatusTypes.done:
        return appLocalizer.doneTypes;
    }
  }

  Color get textColor {
    switch (this) {
      case AllOrdersStatusTypes.newType:
        return const Color(0xff426992);
      case AllOrdersStatusTypes.all:
        return Colors.black;
      case AllOrdersStatusTypes.used:
        return AppColors.success600;
      case AllOrdersStatusTypes.expired:
        return AppColors.text2;
      case AllOrdersStatusTypes.delivering:
        return const Color(0xff17A2B8);
      case AllOrdersStatusTypes.done:
        return AppColors.success600;
      case AllOrdersStatusTypes.preparing:
        return AppColors.warning500;
    }
  }

  // implement from json
  factory AllOrdersStatusTypes.fromString(String json) {
    switch (json) {
      case "all":
        return AllOrdersStatusTypes.all;
      case "new":
        return AllOrdersStatusTypes.newType;
      case "expired":
        return AllOrdersStatusTypes.expired;
      case "used":
        return AllOrdersStatusTypes.used;
      case "preparing":
        return AllOrdersStatusTypes.preparing;
      case "delivering":
        return AllOrdersStatusTypes.delivering;
      case "finished":
        return AllOrdersStatusTypes.done;
      default:
        return AllOrdersStatusTypes.newType;
    }
  }

  @override
  String toString() {
    switch (this) {
      case AllOrdersStatusTypes.all:
        return "all";
      case AllOrdersStatusTypes.newType:
        return "new";
      case AllOrdersStatusTypes.expired:
        return "expired";
      case AllOrdersStatusTypes.used:
        return "used";
      case AllOrdersStatusTypes.preparing:
        return "preparing";
      case AllOrdersStatusTypes.delivering:
        return "delivering";
      case AllOrdersStatusTypes.done:
        return "finished";
    }
  }
}
