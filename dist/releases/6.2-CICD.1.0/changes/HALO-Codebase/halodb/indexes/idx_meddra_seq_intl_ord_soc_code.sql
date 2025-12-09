-- liquibase formatted sql
-- changeset HALODB:1764329191123 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_intl_ord_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_intl_ord_soc_code.sql:null:b3d6095352de0a3ad05dbc945e66c2fbf8cfa572:create

create index halodb.idx_meddra_seq_intl_ord_soc_code on
    halodb.meddra_seq_intl_ord (
        soc_code
    );

