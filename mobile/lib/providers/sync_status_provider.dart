import 'package:bioshield_ai/core/constants/constants.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';

class SyncStatusNotifier extends StateNotifier<SyncStatusState> {
  SyncStatusNotifier() : super(SyncStatusState(
    status: SyncState.savedLocally,
    pendingCount: 0,
  ));

  void setSyncing() {
    state = SyncStatusState(
      status: SyncState.syncing,
      pendingCount: state.pendingCount,
    );
  }

  void setSynced() {
    state = SyncStatusState(
      status: SyncState.synced,
      pendingCount: 0,
    );
  }

  void setSavedLocally(int pendingCount) {
    state = SyncStatusState(
      status: SyncState.savedLocally,
      pendingCount: pendingCount,
    );
  }

  void updatePendingCount(int count) {
    if (count > 0) {
      state = SyncStatusState(status: SyncState.savedLocally, pendingCount: count);
    } else {
      state = SyncStatusState(status: SyncState.synced, pendingCount: 0);
    }
  }
}

enum SyncState { savedLocally, syncing, synced }

class SyncStatusState {
  final SyncState status;
  final int pendingCount;

  SyncStatusState({required this.status, required this.pendingCount});
}

final syncStatusProvider = StateNotifierProvider<SyncStatusNotifier, SyncStatusState>((ref) {
  return SyncStatusNotifier();
});
