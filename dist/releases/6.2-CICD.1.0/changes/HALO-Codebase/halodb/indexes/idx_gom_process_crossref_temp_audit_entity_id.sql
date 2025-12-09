-- liquibase formatted sql
-- changeset HALODB:1764329136149 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_crossref_temp_audit_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_crossref_temp_audit_entity_id.sql:null:53ad8e68f871f801882230e14fdf901333eeaf99:create

create index halodb.idx_gom_process_crossref_temp_audit_entity_id on
    halodb.gom_process_crossref_temp_audit (
        entity_id
    );

