// Copyright (C) 2026  Weston Hinton [wbhinton@gmail.com]
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU General Public License for more details.

import '../../config/domain/runtime_config_model.dart';
import '../domain/flashing_profile.dart';
import '../domain/target_definition.dart';

/// Regulatory domains, as ExpressLRS sets them.
///
/// - 2.4GHz is fixed when the firmware is compiled: the release ships an
///   `FCC/` build (ISM, reported as `ISM2G4`) and an `LBT/` build (EU
///   listen-before-talk, reported as `CE_LBT`) of every 2.4GHz target.
/// - Sub-GHz is an index into the firmware's domain table, written into the
///   image when it is built.
///
/// Dual-band hardware has both, and they are independent (see the firmware's
/// `FHSS.cpp`): 2.4GHz ISM with EU868 is a valid combination.

/// The 2.4GHz region values, as stored in a profile and in the dropdown.
const region2400Ism = 0;
const region2400Lbt = 1;

/// Sub-GHz domains in the firmware's table order; a domain's index is what
/// the image stores. Later firmware adds more (US433W from 3.4.0), which the
/// app doesn't offer yet.
const subGhzDomainCodes = [
  'AU915',
  'FCC915',
  'EU868',
  'IN866',
  'AU433',
  'EU433',
  'US433',
];

const _eu868 = 2;
const _eu433 = 5;

/// Whether to flash the `LBT/` build of [target] rather than the `FCC/` one.
///
/// [regulatoryDomain] is the 2.4GHz region for a 2.4GHz-only target and the
/// sub-GHz domain otherwise; [region2400] is a dual-band target's 2.4GHz
/// region.
bool usesLbtBuild(
  TargetDefinition target, {
  required int regulatoryDomain,
  required int region2400,
}) {
  if (target.isDualBand) return region2400 == region2400Lbt;
  if (target.is2400Mhz) return (regulatoryDomain & 0x0F) == region2400Lbt;
  return false;
}

/// The 2.4GHz region for dual-band targets saved in [profile].
///
/// Until the pilot picks one, it follows the rule the app used before the
/// bands could be set separately: LBT with an EU sub-GHz domain, ISM
/// otherwise. So a pilot's next dual-band flash builds what the last one did.
int dualBandRegion2400For(FlashingProfile profile) =>
    profile.dualBandRegion2400 ??
    (profile.defaultDomain900 == _eu868 || profile.defaultDomain900 == _eu433
        ? region2400Lbt
        : region2400Ism);

/// The domains [device] reports, as dropdown values for [target]. Each is
/// null when the device doesn't report it or reports one the app doesn't
/// offer.
///
/// [domain] is the value for the main dropdown: the 2.4GHz region for a
/// 2.4GHz-only target, the sub-GHz domain otherwise. [region2400] is set for
/// dual-band targets only.
({int? domain, int? region2400}) deviceDomainsFor(
  ElrsSettings device,
  TargetDefinition target,
) {
  if (target.isDualBand) {
    return (
      domain: _subGhzIndex(device.regDomainLow),
      region2400: _region2400(device.regDomainHigh),
    );
  }
  if (target.is2400Mhz) {
    return (
      domain: _region2400(device.regDomainHigh ?? device.regDomain),
      region2400: null,
    );
  }
  if (target.is900Mhz) {
    return (
      domain: _subGhzIndex(device.regDomainLow ?? device.regDomain),
      region2400: null,
    );
  }
  return (domain: null, region2400: null);
}

int? _region2400(String? reported) => switch (reported?.trim().toUpperCase()) {
  'CE_LBT' => region2400Lbt,
  'ISM2G4' => region2400Ism,
  _ => null,
};

int? _subGhzIndex(String? reported) {
  if (reported == null) return null;
  final index = subGhzDomainCodes.indexOf(reported.trim().toUpperCase());
  return index < 0 ? null : index;
}
