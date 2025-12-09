-- liquibase formatted sql
-- changeset HALODB:1764329194079 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_hlgt_comp_mv_lang_soc_hlgt_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_hlgt_comp_mv_lang_soc_hlgt_e.sql:null:7a95e08222cf4ffe939c4bb709ef407652f6b3de:create

create index halodb.idx_meddra_seq_soc_hlgt_comp_mv_lang_soc_hlgt_e on
    halodb.meddra_seq_soc_hlgt_comp (
        meddra_version,
        language_code,
        soc_code,
        hlgt_code,
        entity_id
    );

