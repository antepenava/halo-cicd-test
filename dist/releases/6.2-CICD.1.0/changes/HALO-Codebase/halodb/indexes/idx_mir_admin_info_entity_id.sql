-- liquibase formatted sql
-- changeset HALODB:1764329203209 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_admin_info_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_admin_info_entity_id.sql:null:0667e2d1c869aea001df60e1117a642600190c90:create

create index halodb.idx_mir_admin_info_entity_id on
    halodb.mir_admin_info (
        entity_id
    );

