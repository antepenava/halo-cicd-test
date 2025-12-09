-- liquibase formatted sql
-- changeset HALODB:1764329209046 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_mir_device_class_mdr_type_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_mir_device_class_mdr_type_fk.sql:null:5e5ea94a8a2a3c32ce3cfacadd298c0a7784154a:create

create index halodb.idx_mir_device_info_mir_device_class_mdr_type_fk on
    halodb.mir_device_info (
        mir_device_class_mdr_id
    );

