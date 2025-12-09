-- liquibase formatted sql
-- changeset HALODB:1764329217435 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_ukab_cert_num_2_device_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_ukab_cert_num_2_device_info_fk.sql:null:cbfa8fc1b983c78e562e4af6421d928d88eaaaa2:create

create index halodb.idx_mir_ukab_cert_num_2_device_info_fk on
    halodb.mir_dev_ukab_cert_num (
        mir_device_info_id
    );

