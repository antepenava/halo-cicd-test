-- liquibase formatted sql
-- changeset HALODB:1764329198757 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_term_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_term_mv_lang.sql:null:501e621a0df4203ff06307cd4a99c104027be9b1:create

create index halodb.idx_meddra_soc_term_mv_lang on
    halodb.meddra_soc_term (
        meddra_version,
        language_code
    );

