# EatWise / 今天吃什么

本地优先的智能饮食推荐与饭搭子投票 Flutter 应用。核心目标是帮助用户在预算、距离、天气、心情、忌口、历史偏好和多人意见之间快速做出可解释的用餐决定。

## 当前能力

- 本地餐厅/菜品库：增删改查、标签、黑名单、低优先级、网络图片 URL。
- 快速录入：支持批量文本添加餐厅或菜品，支持自定义标签管理。
- 可解释推荐：预算、距离、心情、天气、历史评分、新鲜度、健康/尝鲜等推荐 profile，支持推荐调试和“为什么没推荐它”。
- 推荐结果页：Top 3 备选、分项得分、风险提示、短期跳过、低优先级、黑名单、加入投票。
- 历史与反馈：补录、搜索、筛选、日历视图、从历史推荐类似选项、评分、花费、后悔、愿不愿再吃。
- 统计报告：周/月花费、预算提醒、消费趋势、分类占比、评分排行、标签云、踩雷记录、热力图。
- 场景能力：定位、Open-Meteo 天气、高德/OpenStreetMap 地点搜索、手动位置、最近位置、附近餐厅批量导入。
- 投票协作：本机多人投票、Supabase 云端房间、房间码/深链加入、实时结果流、创建者结束饭局。
- 数据管理：JSON 导入/导出、文件路径恢复、CSV 导出、导出预览、清理摘要、选择性清理、本地重置。

## 运行方式

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

常用验证：

```bash
flutter analyze
flutter test
flutter build apk --debug
```

## 可选配置

- 高德地图：设置页填写 Web服务 Key 后，可使用附近餐厅导入。
- Supabase：设置页填写 Project URL 和 anon key 后，可手动同步、邮箱 OTP、同步日志/冲突处理与创建云端投票房间。建表脚本见 `docs/supabase_schema.sql`。
- AI：当前只有开关占位，尚未接入大模型服务，默认关闭。

## 项目文档

- `docs/modern_product_requirements.md`：现代化产品需求。
- `docs/implementation_status.md`：当前实现状态与剩余差距。
- `docs/v2_implementation_notes.md`：V1.0-V2.0 增强记录。
- `docs/four_week_experience_checklist.md`：日常使用体验 4 周落地检查表。
- `docs/v2_1_v2_3_delivery_checklist.md`：V2.1-V2.3 一次性交付检查表。
