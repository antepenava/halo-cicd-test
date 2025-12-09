-- liquibase formatted sql
-- changeset HALODB:1764329172049 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_reported_device_stage_coded.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_reported_device_stage_coded.sql:null:ecada894d2e33455f971de2ca2c3786def025164:create

create index halodb.idx_map_reported_device_stage_coded on
    halodb.map_reported_device (
        stage_coded
    );

