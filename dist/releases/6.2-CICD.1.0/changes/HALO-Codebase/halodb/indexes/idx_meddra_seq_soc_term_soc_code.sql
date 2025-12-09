-- liquibase formatted sql
-- changeset HALODB:1764329194810 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_term_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_term_soc_code.sql:null:7e519f602adafe31910fddf0e3624d60a815cc89:create

create index halodb.idx_meddra_seq_soc_term_soc_code on
    halodb.meddra_seq_soc_term (
        soc_code
    );

