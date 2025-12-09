-- liquibase formatted sql
-- changeset HALODB:1764329213642 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_patient_info_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_patient_info_delete_log_entity_id.sql:null:7eb36b9f73736d1f9deaa12068297c49cd4e4830:create

create index halodb.idx_mir_patient_info_delete_log_entity_id on
    halodb.mir_patient_info_delete_log (
        entity_id
    );

