-- liquibase formatted sql
-- changeset HALODB:1764329208233 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_distrib_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_distrib_delete_log_entity_id.sql:null:bc685895b823230ec8487c791365280626f666d7:create

create index halodb.idx_mir_device_info_distrib_delete_log_entity_id on
    halodb.mir_device_info_distrib_delete_log (
        entity_id
    );

