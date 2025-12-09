-- liquibase formatted sql
-- changeset halodb:1764246567826 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\term_level_x_collection.sql
-- sqlcl_snapshot src/database/halodb/comments/term_level_x_collection.sql:null:8e458adf5b17da8a07e90bbc4b167b1d221caee6:create

comment on column halodb.term_level_x_collection.last_modified_date is
    'Updated timestamp set by trigger upon update of record.  Used for ETL.';

