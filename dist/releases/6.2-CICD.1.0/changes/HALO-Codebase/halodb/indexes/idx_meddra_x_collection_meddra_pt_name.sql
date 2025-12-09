-- liquibase formatted sql
-- changeset HALODB:1764329202184 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_meddra_pt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_meddra_pt_name.sql:null:3d699f72f860900f0be4a1deaedd0fa7e7866505:create

create index halodb.idx_meddra_x_collection_meddra_pt_name on
    halodb.meddra_x_collection (
        meddra_pt_name
    );

