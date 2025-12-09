-- liquibase formatted sql
-- changeset HALODB:1764329175530 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_hlgt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_hlgt_code.sql:null:df547e32af8c272c97cf132c5085c2c605f2291b:create

create index halodb.idx_meddra_full_hlgt_code on
    halodb.meddra_full (
        hlgt_code
    );

