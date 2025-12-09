-- liquibase formatted sql
-- changeset HALODB:1764329194918 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_term_soc_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_term_soc_name.sql:null:eef3d8a29bccf84397cf8672c347293fb0fa90e4:create

create index halodb.idx_meddra_seq_soc_term_soc_name on
    halodb.meddra_seq_soc_term (
        soc_name
    );

