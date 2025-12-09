-- liquibase formatted sql
-- changeset halodb:1764246564483 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\gom_collection_x_prd_flat.sql
-- sqlcl_snapshot src/database/halodb/comments/gom_collection_x_prd_flat.sql:null:b6ca89771778eaf243f6420f578f3f760fdbf447:create

comment on column halodb.gom_collection_x_prd_flat.last_modified_date is
    'Updated timestamp set by trigger upon update of record.  Used for ETL.';

