-- liquibase formatted sql
-- changeset HALODB:1764329198595 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_term_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_term_language_code_u.sql:null:af20a65f9ff83f2035c68c0c5e249ef95ca156a3:create

create index halodb.idx_meddra_soc_term_language_code_u on
    halodb.meddra_soc_term ( upper(language_code) );

