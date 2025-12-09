-- liquibase formatted sql
-- changeset HALODB:1764329206768 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_ukab_id_num_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_ukab_id_num_last_modified_date.sql:null:0b9ab9d4765b1f10338318ac31686f1d45aead25:create

create index halodb.idx_mir_dev_ukab_id_num_last_modified_date on
    halodb.mir_dev_ukab_id_num (
        last_modified_date
    );

