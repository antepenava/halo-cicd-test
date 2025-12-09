-- liquibase formatted sql
-- changeset HALODB:1764329207953 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_device_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_device_info_fk.sql:null:8cc0a53eda528e9c32af9001e60bce36a8d8decb:create

create index halodb.idx_mir_device_info_device_info_fk on
    halodb.mir_device_info_distrib (
        mir_device_info_id
    );

