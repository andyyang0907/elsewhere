import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../datasources/sample_data.dart';
import '../models/knowledge.dart';

/// 提供完整知识列表。
final knowledgeListProvider = Provider<List<Knowledge>>((ref) => sampleKnowledge);

/// 首页推荐（取前 N 条，模拟每日推荐）。
final featuredProvider = Provider<List<Knowledge>>((ref) {
  return ref.watch(knowledgeListProvider);
});

Knowledge findKnowledgeById(WidgetRef ref, String id) {
  final list = ref.watch(knowledgeListProvider);
  return list.firstWhere((k) => k.id == id);
}
