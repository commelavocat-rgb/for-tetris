-- Run this in your Supabase project: Dashboard → SQL Editor → New query

-- 1. Create the words table
CREATE TABLE IF NOT EXISTS words (
  id         TEXT        PRIMARY KEY,
  user_id    UUID        NOT NULL DEFAULT auth.uid(),
  eng        TEXT        NOT NULL DEFAULT '',
  kor        TEXT        NOT NULL DEFAULT '',
  label      TEXT        NOT NULL DEFAULT '',
  word_class TEXT        NOT NULL DEFAULT '',
  date       TEXT        NOT NULL DEFAULT '',
  memo       TEXT        NOT NULL DEFAULT '',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 2. Enable Row Level Security
ALTER TABLE words ENABLE ROW LEVEL SECURITY;

-- 3. Policy: each user can only see and modify their own words
CREATE POLICY "own_words" ON words
  FOR ALL
  USING  (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);
