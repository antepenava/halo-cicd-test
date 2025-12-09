-- liquibase formatted sql
-- changeset HALODB:1764329128575 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_icsr_json_import_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_icsr_json_import_log_entity_id.sql:null:cf3123bf2eed22176876e5365bfdfb13f1d15e98:create

create index halodb.idx_gom_e2br3_icsr_json_import_log_entity_id on
    halodb.gom_e2br3_icsr_json_import_log (
        entity_id
    );

