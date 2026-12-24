DO $$
BEGIN
  IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 's2_reader') THEN
    CREATE ROLE s2_reader NOLOGIN NOSUPERUSER;
  END IF;
  IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 's2_editor') THEN
    CREATE ROLE s2_editor NOLOGIN NOSUPERUSER;
  END IF;
END
$$;

ALTER ROLE s2_reader NOLOGIN NOSUPERUSER;
ALTER ROLE s2_editor NOLOGIN NOSUPERUSER;

REVOKE ALL ON SCHEMA s2_sp FROM s2_reader, s2_editor;
REVOKE ALL ON TABLE s2_sp.work_orders FROM s2_reader, s2_editor;
REVOKE ALL ON TABLE s2_sp.work_orders FROM PUBLIC;

GRANT USAGE ON SCHEMA s2_sp TO s2_reader, s2_editor;

GRANT SELECT ON TABLE s2_sp.work_orders TO s2_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE s2_sp.work_orders TO s2_editor;
