-- SELECT-only login for the agent's sql_tool.
-- Run once in pgAdmin's Query Tool (connected to the RAG database as postgres),
-- after replacing the password. Then set PG_SQL_USER / PG_SQL_PASSWORD in .env.

CREATE ROLE rag_readonly WITH LOGIN PASSWORD 'change-me';

GRANT CONNECT ON DATABASE "RAG" TO rag_readonly;
GRANT USAGE ON SCHEMA public TO rag_readonly;
GRANT SELECT ON public.query_history TO rag_readonly;

-- Belt and braces: even a crafted query can't write or hang the DB.
ALTER ROLE rag_readonly SET default_transaction_read_only = on;
ALTER ROLE rag_readonly SET statement_timeout = '5s';
