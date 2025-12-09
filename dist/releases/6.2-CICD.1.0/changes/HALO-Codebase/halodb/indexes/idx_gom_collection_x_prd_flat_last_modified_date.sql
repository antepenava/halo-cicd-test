-- liquibase formatted sql
-- changeset HALODB:1764329111908 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_flat_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_flat_last_modified_date.sql:null:04260fb9894f6ad48be388cfd58699a99ade2ac3:create

create index halodb.idx_gom_collection_x_prd_flat_last_modified_date on
    halodb.gom_collection_x_prd_flat (
        last_modified_date
    );

