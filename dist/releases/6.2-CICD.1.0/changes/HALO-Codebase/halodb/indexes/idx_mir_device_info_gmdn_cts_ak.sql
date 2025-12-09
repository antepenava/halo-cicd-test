-- liquibase formatted sql
-- changeset HALODB:1764329208498 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_gmdn_cts_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_gmdn_cts_ak.sql:null:ba19d4faa0fb9cc44c475d13d57403d6f32d1746:create

create unique index halodb.idx_mir_device_info_gmdn_cts_ak on
    halodb.mir_device_info_gmdn_cts (
        gmdn_ct_id,
        gmdn_ct_code,
        mir_device_info_id
    );

