-- liquibase formatted sql
-- changeset HALODB:1764329208363 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_distrib_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_distrib_entity_id.sql:null:31fb48ce98d482fd264e2ac78ceca28bffe77daf:create

create index halodb.idx_mir_device_info_distrib_entity_id on
    halodb.mir_device_info_distrib (
        entity_id
    );

