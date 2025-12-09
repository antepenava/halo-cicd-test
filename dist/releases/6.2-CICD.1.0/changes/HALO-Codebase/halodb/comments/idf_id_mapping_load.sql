-- liquibase formatted sql
-- changeset halodb:1764246566569 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\idf_id_mapping_load.sql
-- sqlcl_snapshot src/database/halodb/comments/idf_id_mapping_load.sql:null:70a2b22e491faff0049f71d30b28152cfacfeabf:create

comment on column halodb.idf_id_mapping_load.entity_id is
    'The Tenant identifier owning the data.';

comment on column halodb.idf_id_mapping_load.last_modified_date is
    'The timestamp the record was last inserted/updated in the table.';

comment on column halodb.idf_id_mapping_load.loaded_timestamp is
    'The timestamp at which the data was imported from the load table.';

