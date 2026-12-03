import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

enum TargetKind { phone, text, bank }

class ActionSpec {
  final String label;
  final IconData icon;
  final String targetLabel;
  final TargetKind kind;
  final bool debit;
  final bool affectsBalance;
  final bool pickDate;
  final bool isGame;
  final String status;

  const ActionSpec({
    required this.label,
    required this.icon,
    this.targetLabel = 'Phone number',
    this.kind = TargetKind.phone,
    this.debit = true,
    this.affectsBalance = true,
    this.pickDate = false,
    this.isGame = false,
    this.status = 'Completed',
  });
}

const ActionSpec transferSpec = ActionSpec(
  label: 'Money Transfer',
  icon: FontAwesomeIcons.buildingColumns,
  targetLabel: 'Account number',
  kind: TargetKind.bank,
);

const List<ActionSpec> quickActions = [
  ActionSpec(label: 'Send Money', icon: FontAwesomeIcons.moneyBillTransfer),
  ActionSpec(
    label: 'Fuel Pay',
    icon: FontAwesomeIcons.gasPump,
    targetLabel: 'Plate / station code',
    kind: TargetKind.text,
  ),
  ActionSpec(label: 'Air Time', icon: FontAwesomeIcons.mobileScreenButton),
  ActionSpec(
    label: 'Cash Out',
    icon: FontAwesomeIcons.print,
    targetLabel: 'Agent code',
    kind: TargetKind.text,
  ),
  ActionSpec(label: 'Play and Win', icon: FontAwesomeIcons.gamepad, isGame: true),
  ActionSpec(
    label: 'Scheduled Pay',
    icon: FontAwesomeIcons.calendarDays,
    pickDate: true,
    affectsBalance: false,
    status: 'Scheduled',
  ),
  transferSpec,
  ActionSpec(
    label: 'Money Request',
    icon: FontAwesomeIcons.store,
    debit: false,
    affectsBalance: false,
    status: 'Requested',
  ),
];

const List<ActionSpec> billServices = [
  ActionSpec(
    label: 'Electricity',
    icon: FontAwesomeIcons.bolt,
    targetLabel: 'Meter number',
    kind: TargetKind.text,
  ),
  ActionSpec(
    label: 'Water',
    icon: FontAwesomeIcons.droplet,
    targetLabel: 'Account number',
    kind: TargetKind.text,
  ),
  ActionSpec(
    label: 'Internet',
    icon: FontAwesomeIcons.wifi,
    targetLabel: 'Account / phone number',
    kind: TargetKind.text,
  ),
  ActionSpec(
    label: 'TV',
    icon: FontAwesomeIcons.tv,
    targetLabel: 'Smartcard number',
    kind: TargetKind.text,
  ),
  ActionSpec(
    label: 'Insurance',
    icon: FontAwesomeIcons.shieldHalved,
    targetLabel: 'Policy number',
    kind: TargetKind.text,
  ),
  ActionSpec(
    label: 'Tax',
    icon: FontAwesomeIcons.fileInvoiceDollar,
    targetLabel: 'TIN',
    kind: TargetKind.text,
  ),
];
