import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:splitsmart/models/group.dart';
import 'package:splitsmart/models/user.dart';
import 'package:splitsmart/services/storage_service.dart';

// Group list provider
final groupsProvider = StateNotifierProvider<GroupsNotifier, AsyncValue<List<Group>>>((ref) => GroupsNotifier());

class GroupsNotifier extends StateNotifier<AsyncValue<List<Group>>> {
  GroupsNotifier() : super(const AsyncValue.loading()) {
    loadGroups();
  }

  Future<void> loadGroups() async {
    state = const AsyncValue.loading();
    try {
      final groups = await StorageService.getAllGroups();
      state = AsyncValue.data(groups);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> addGroup(String name, List<String> memberNames) async {
    final newGroup = Group(
      id: const Uuid().v4(),
      name: name,
      members: memberNames
          .map((n) => User(
                id: const Uuid().v4(),
                name: n,
              ))
          .toList(),
      createdAt: DateTime.now(),
    );

    await StorageService.saveGroup(newGroup);
    await loadGroups();
  }

  Future<void> updateGroup(Group group) async {
    await StorageService.saveGroup(group);
    await loadGroups();
  }

  Future<void> deleteGroup(String id) async {
    await StorageService.deleteGroup(id);
    await loadGroups();
  }

  Future<void> addMemberToGroup(String groupId, String memberName) async {
    final groups = await StorageService.getAllGroups();
    final groupIndex = groups.indexWhere((g) => g.id == groupId);

    if (groupIndex >= 0) {
      final group = groups[groupIndex];
      final newMember = User(
        id: const Uuid().v4(),
        name: memberName,
      );

      final updatedMembers = [...group.members, newMember];
      final updatedGroup = group.copyWith(members: updatedMembers);
      await StorageService.saveGroup(updatedGroup);
      await loadGroups();
    }
  }

  Future<void> removeMemberFromGroup(String groupId, String userId) async {
    final groups = await StorageService.getAllGroups();
    final groupIndex = groups.indexWhere((g) => g.id == groupId);

    if (groupIndex >= 0) {
      final group = groups[groupIndex];
      final updatedMembers =
          group.members.where((m) => m.id != userId).toList();
      final updatedGroup = group.copyWith(members: updatedMembers);
      await StorageService.saveGroup(updatedGroup);
      await loadGroups();
    }
  }
}

// Single group provider
final groupProvider =
    FutureProvider.family<Group?, String>((ref, groupId) async => StorageService.getGroup(groupId));
