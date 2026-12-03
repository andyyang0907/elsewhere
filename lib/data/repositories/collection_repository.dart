import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/knowledge.dart';

/// 单张已解锁收藏卡片的元数据（足以重建页面 + 离屏图片）。
class CollectionEntry {
  final String knowledgeId;
  final String title;
  final String subtitle;
  final String coverImageUrl;
  final String heroImageUrl;
  final String didYouKnow;
  final String domainLabel;
  final String domainSublabel;
  final DateTime unlockedAt;
  final int collectionNumber;

  const CollectionEntry({
    required this.knowledgeId,
    required this.title,
    required this.subtitle,
    required this.coverImageUrl,
    required this.heroImageUrl,
    required this.didYouKnow,
    required this.domainLabel,
    required this.domainSublabel,
    required this.unlockedAt,
    required this.collectionNumber,
  });

  Map<String, dynamic> toJson() => {
        'knowledgeId': knowledgeId,
        'title': title,
        'subtitle': subtitle,
        'coverImageUrl': coverImageUrl,
        'heroImageUrl': heroImageUrl,
        'didYouKnow': didYouKnow,
        'domainLabel': domainLabel,
        'domainSublabel': domainSublabel,
        'unlockedAt': unlockedAt.millisecondsSinceEpoch,
        'collectionNumber': collectionNumber,
      };

  factory CollectionEntry.fromJson(Map<String, dynamic> json) =>
      CollectionEntry(
        knowledgeId: json['knowledgeId'] as String,
        title: json['title'] as String,
        subtitle: json['subtitle'] as String,
        coverImageUrl: json['coverImageUrl'] as String,
        heroImageUrl: json['heroImageUrl'] as String,
        didYouKnow: json['didYouKnow'] as String,
        domainLabel: json['domainLabel'] as String,
        domainSublabel: json['domainSublabel'] as String,
        unlockedAt: DateTime.fromMillisecondsSinceEpoch(json['unlockedAt'] as int),
        collectionNumber: json['collectionNumber'] as int,
      );
}

class CollectionNotifier extends AsyncNotifier<List<CollectionEntry>> {
  static const _prefsKey = 'elsewhere.collection';

  @override
  Future<List<CollectionEntry>> build() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_prefsKey) ?? [];
    return raw
        .map((e) => CollectionEntry.fromJson(jsonDecode(e) as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => a.unlockedAt.compareTo(b.unlockedAt));
  }

  /// 判断某知识是否已收藏。
  bool isCollected(String knowledgeId) =>
      (state.value ?? []).any((e) => e.knowledgeId == knowledgeId);

  /// 从已收藏的元数据重建一张收藏卡片（Reward 页展示时使用）。
  CollectionEntry? findById(String knowledgeId) {
    try {
      return state.value?.firstWhere((e) => e.knowledgeId == knowledgeId);
    } catch (_) {
      return null;
    }
  }

  /// 解锁并收藏一条知识。返回是否新增（false 表示重复收藏）。
  Future<bool> unlockAndCollect(Knowledge knowledge) async {
    if (isCollected(knowledge.id)) return false;
    final entries = List<CollectionEntry>.from(state.value ?? []);
    final entry = CollectionEntry(
      knowledgeId: knowledge.id,
      title: knowledge.title,
      subtitle: knowledge.subtitle,
      coverImageUrl: knowledge.coverImageUrl,
      heroImageUrl: knowledge.heroImageUrl,
      didYouKnow: knowledge.didYouKnow,
      domainLabel: knowledge.domain.label,
      domainSublabel: knowledge.domain.sublabel,
      unlockedAt: DateTime.now(),
      collectionNumber: entries.length + 1,
    );
    entries.add(entry);
    state = AsyncData(entries);
    await _persist(entries);
    return true;
  }

  /// 内部工具：已完成答题的知识 ID 集合（防止重新挑战直接解锁）。
  Future<Set<String>> completedChallengeIds() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList('elsewhere.completed') ?? [];
    return raw.toSet();
  }

  Future<void> markChallengeCompleted(String knowledgeId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList('elsewhere.completed') ?? [];
    if (!raw.contains(knowledgeId)) {
      raw.add(knowledgeId);
      await prefs.setStringList('elsewhere.completed', raw);
    }
  }

  Future<void> _persist(List<CollectionEntry> entries) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = entries.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(_prefsKey, raw);
  }
}

final collectionProvider =
    AsyncNotifierProvider<CollectionNotifier, List<CollectionEntry>>(
  CollectionNotifier.new,
);

/// 已通过挑战的知识 ID 集合（持久化在 SharedPreferences）。
/// Challenge 完成后会 invalidate 一次，返回 Knowledge 页即可立即生效。
final completedChallengesProvider = FutureProvider<Set<String>>((ref) async {
  return ref.watch(collectionProvider.notifier).completedChallengeIds();
});
