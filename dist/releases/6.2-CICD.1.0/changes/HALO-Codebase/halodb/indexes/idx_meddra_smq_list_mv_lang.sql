-- liquibase formatted sql
-- changeset HALODB:1764329196664 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_mv_lang.sql:null:2ed12f08d63fbb9b2bb5ef419f835921081cf528:create

create index halodb.idx_meddra_smq_list_mv_lang on
    halodb.meddra_smq_list (
        meddra_version,
        language_code
    );

