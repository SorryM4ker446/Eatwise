import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('supabase schema documents required V2.1 RLS boundaries', () {
    final sql = File('docs/supabase_schema.sql').readAsStringSync();

    expect(sql, contains('owner_id uuid not null references auth.users'));
    expect(sql, contains('deleted_at timestamptz'));
    expect(sql, contains('create table if not exists vote_room_members'));
    expect(
      sql,
      contains('allow_new_candidates boolean not null default false'),
    );
    expect(sql, contains('ended_at timestamptz'));
    expect(sql, contains('create or replace function join_vote_room_by_code'));
    expect(sql, contains('create or replace function end_vote_room'));
    expect(sql, contains('alter table restaurants enable row level security'));
    expect(sql, contains('owner_id = auth.uid()'));
    expect(sql, contains('vote_records_member_all'));
    expect(sql, contains('r.status = \'open\''));
    expect(sql, contains('r.ended_at is null'));
  });
}
