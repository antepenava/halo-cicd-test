-- liquibase formatted sql
-- changeset HALODB:1764329147565 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_entity_id.sql:null:c1c91d1dba39fe8a655a8e3af9d06f5f2c0ada60:create

create index halodb.idx_gom_wf_entity_id on
    halodb.gom_wf (
        entity_id
    );

