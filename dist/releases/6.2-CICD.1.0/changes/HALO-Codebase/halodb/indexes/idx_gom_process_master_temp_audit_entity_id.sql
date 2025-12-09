-- liquibase formatted sql
-- changeset HALODB:1764329137147 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_temp_audit_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_temp_audit_entity_id.sql:null:e0089a44174e950259afdc7f832ebfd274bd5e93:create

create index halodb.idx_gom_process_master_temp_audit_entity_id on
    halodb.gom_process_master_temp_audit (
        entity_id
    );

