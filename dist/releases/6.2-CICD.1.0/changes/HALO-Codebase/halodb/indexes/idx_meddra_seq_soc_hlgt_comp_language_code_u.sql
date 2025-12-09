-- liquibase formatted sql
-- changeset HALODB:1764329193621 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_hlgt_comp_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_hlgt_comp_language_code_u.sql:null:2ac32db054f4a92c5eb0d0462de5fba5681daeb9:create

create index halodb.idx_meddra_seq_soc_hlgt_comp_language_code_u on
    halodb.meddra_seq_soc_hlgt_comp ( upper(language_code) );

