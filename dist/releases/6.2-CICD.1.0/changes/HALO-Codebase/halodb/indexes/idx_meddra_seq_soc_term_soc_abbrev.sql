-- liquibase formatted sql
-- changeset HALODB:1764329194648 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_term_soc_abbrev.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_term_soc_abbrev.sql:null:854feb272f46e17ad5452c3351ebc942bed623d0:create

create index halodb.idx_meddra_seq_soc_term_soc_abbrev on
    halodb.meddra_seq_soc_term (
        soc_abbrev
    );

