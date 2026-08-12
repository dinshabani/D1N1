-- Golden Eagle Game Schema
-- Run this in Supabase SQL Editor: https://ueugspfwjugdzjcyqtyn.supabase.co

-- Game scores table
CREATE TABLE IF NOT EXISTS public.game_scores (
  id          BIGSERIAL PRIMARY KEY,
  player_name TEXT DEFAULT 'Player',
  money       INTEGER DEFAULT 0,
  deliveries  INTEGER DEFAULT 0,
  created_at  TIMESTAMPTZ DEFAULT now(),
  updated_at  TIMESTAMPTZ DEFAULT now()
);

-- Auto-update updated_at
CREATE OR REPLACE FUNCTION public.update_game_modified_column()
RETURNS trigger AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS set_updated_at ON public.game_scores;
CREATE TRIGGER set_updated_at
  BEFORE UPDATE ON public.game_scores
  FOR EACH ROW EXECUTE FUNCTION public.update_game_modified_column();

-- RLS — anyone can read/write game scores
ALTER TABLE public.game_scores ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Anyone can read game scores" ON public.game_scores;
CREATE POLICY "Anyone can read game scores"
  ON public.game_scores FOR SELECT USING (true);

DROP POLICY IF EXISTS "Anyone can insert game scores" ON public.game_scores;
CREATE POLICY "Anyone can insert game scores"
  ON public.game_scores FOR INSERT WITH CHECK (true);

DROP POLICY IF EXISTS "Anyone can update game scores" ON public.game_scores;
CREATE POLICY "Anyone can update game scores"
  ON public.game_scores FOR UPDATE USING (true);

DROP POLICY IF EXISTS "Anyone can delete game scores" ON public.game_scores;
CREATE POLICY "Anyone can delete game scores"
  ON public.game_scores FOR DELETE USING (true);

-- Index
CREATE INDEX IF NOT EXISTS idx_game_scores_created ON public.game_scores(created_at DESC);
