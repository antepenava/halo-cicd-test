-- liquibase formatted sql
-- changeset HALODB:1764329201611 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_meddra_hlgt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_meddra_hlgt_name_u.sql:null:01086aaa78637ae3a50180985a4ba7b48086bafe:create

create index halodb.idx_meddra_x_collection_meddra_hlgt_name_u on
    halodb.meddra_x_collection ( upper(meddra_hlgt_name) );

