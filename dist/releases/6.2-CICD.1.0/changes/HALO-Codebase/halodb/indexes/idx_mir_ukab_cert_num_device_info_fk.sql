-- liquibase formatted sql
-- changeset HALODB:1764329217503 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_ukab_cert_num_device_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_ukab_cert_num_device_info_fk.sql:null:655c848ed2c0de2270d47dc461c7b683d781bd44:create

create index halodb.idx_mir_ukab_cert_num_device_info_fk on
    halodb.mir_dev_ukab_id_num (
        mir_device_info_id
    );

