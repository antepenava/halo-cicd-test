-- liquibase formatted sql
-- changeset HALODB:1764329171836 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_reported_device_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_reported_device_modified_date.sql:null:294c8937eda73abf6eec7909bebcad07a70e072b:create

create index halodb.idx_map_reported_device_modified_date on
    halodb.map_reported_device (
        modified_date
    );

