-- liquibase formatted sql
-- changeset HALODB:1764329210483 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_incident_device_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_incident_device_info_fk.sql:null:0681026e7b3872baf3b8b5568d9e6aec8290d771:create

create index halodb.idx_mir_incident_device_info_fk on
    halodb.mir_incident (
        mir_device_info_id
    );

