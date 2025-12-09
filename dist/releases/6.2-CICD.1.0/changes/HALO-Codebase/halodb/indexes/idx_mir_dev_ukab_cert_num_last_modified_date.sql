-- liquibase formatted sql
-- changeset HALODB:1764329206295 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_ukab_cert_num_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_ukab_cert_num_last_modified_date.sql:null:d7513fc3183a7f757259d51785de36833758067b:create

create index halodb.idx_mir_dev_ukab_cert_num_last_modified_date on
    halodb.mir_dev_ukab_cert_num (
        last_modified_date
    );

