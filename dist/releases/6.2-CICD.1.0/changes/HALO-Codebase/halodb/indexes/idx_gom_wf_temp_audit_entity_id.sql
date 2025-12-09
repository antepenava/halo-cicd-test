-- liquibase formatted sql
-- changeset HALODB:1764329149044 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_temp_audit_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_temp_audit_entity_id.sql:null:29efad8aac588dc943fb596be2bfe27a188f8b54:create

create index halodb.idx_gom_wf_temp_audit_entity_id on
    halodb.gom_wf_temp_audit (
        entity_id
    );

