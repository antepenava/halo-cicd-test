-- liquibase formatted sql
-- changeset HALODB:1764329201919 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_meddra_llt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_meddra_llt_name.sql:null:005381f393ebbfd58a456af313665409724d4694:create

create index halodb.idx_meddra_x_collection_meddra_llt_name on
    halodb.meddra_x_collection (
        meddra_llt_name
    );

