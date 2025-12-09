-- liquibase formatted sql
-- changeset halodb:1764246564443 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\gom_collection_x_prd_cd.sql
-- sqlcl_snapshot src/database/halodb/comments/gom_collection_x_prd_cd.sql:null:1c89379c202f2982acef92f5b11f298006782c80:create

comment on column halodb.gom_collection_x_prd_cd.last_modified_date is
    'Updated timestamp set by trigger upon update of record.  Used for ETL.';

