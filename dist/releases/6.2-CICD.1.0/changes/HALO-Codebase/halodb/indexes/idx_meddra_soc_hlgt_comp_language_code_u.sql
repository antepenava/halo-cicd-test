-- liquibase formatted sql
-- changeset HALODB:1764329198045 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_hlgt_comp_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_hlgt_comp_language_code_u.sql:null:2b5ae1a4c1b84a2133be569d51993a405df0f351:create

create index halodb.idx_meddra_soc_hlgt_comp_language_code_u on
    halodb.meddra_soc_hlgt_comp ( upper(language_code) );

