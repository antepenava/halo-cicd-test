-- liquibase formatted sql
-- changeset HALODB:1764329196144 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_term_level.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_term_level.sql:null:b6797ccee6bdfd48aefdd3e8b71153cdf4093cbf:create

create index halodb.idx_meddra_smq_content_term_level on
    halodb.meddra_smq_content (
        term_level
    );

