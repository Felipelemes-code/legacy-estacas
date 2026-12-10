-- ============================================================
-- Apontamento da Plataforma 219 (planejamento) — mesmo projeto Supabase das estacas
-- Rodar UMA vez no SQL Editor:
-- https://supabase.com/dashboard/project/cxwmfwnmyikieucgskvf/sql/new
-- ============================================================

create table if not exists public.apont_219 (
  id           int8 primary key,          -- Date.now() do apontamento
  ts           int8,                       -- timestamp (ordenação)
  data         text,                       -- data exibida (dd/mm/aaaa)
  frente       text,                       -- nome do PCP/frente
  atividade_id text,
  atividade    text,
  enc          text,                       -- encarregado (do roster)
  equipe       jsonb default '[]'::jsonb,  -- nomes da equipe selecionada
  equipe_n     int,                        -- nº de pessoas na equipe
  qtd          numeric,                    -- quantidade executada
  un           text,                       -- unidade
  equips       jsonb default '[]'::jsonb,  -- equipamentos [{t,h}]
  clima        jsonb default '{}'::jsonb,  -- {manha,tarde,noite:{cond,imp}}
  imp          text,                       -- impactos do dia
  obs          text,                       -- observação geral
  app_user     text,                       -- quem lançou
  created_at   timestamptz default now()
);

alter table public.apont_219 enable row level security;

-- política aberta ao anon (mesmo modelo do app de estacas; barreira leve = código de acesso no app)
drop policy if exists "anon_all_apont_219" on public.apont_219;
create policy "anon_all_apont_219" on public.apont_219
  for all to anon
  using (true) with check (true);
