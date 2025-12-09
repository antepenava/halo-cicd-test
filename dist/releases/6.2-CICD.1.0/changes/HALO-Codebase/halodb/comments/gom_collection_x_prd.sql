-- liquibase formatted sql
-- changeset halodb:1764246564409 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\gom_collection_x_prd.sql
-- sqlcl_snapshot src/database/halodb/comments/gom_collection_x_prd.sql:null:13e39764503402206b884b311c85d84523b2f77d:create

comment on column halodb.gom_collection_x_prd.last_modified_date is
    'Updated timestamp set by trigger upon update of record.  Used for ETL.';

