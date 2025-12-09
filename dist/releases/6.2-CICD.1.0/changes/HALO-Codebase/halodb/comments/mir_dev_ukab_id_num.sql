-- liquibase formatted sql
-- changeset halodb:1764246567675 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\mir_dev_ukab_id_num.sql
-- sqlcl_snapshot src/database/halodb/comments/mir_dev_ukab_id_num.sql:null:dbf64ad305a2a1f9e9d06d7681bc7f097ad3dd29:create

comment on table halodb.mir_dev_ukab_id_num is
    'Notified Bodies ID numbers.';

comment on column halodb.mir_dev_ukab_id_num.last_modified_date is
    'Updated timestamp set by trigger upon update of record.  Used for ETL.';

comment on column halodb.mir_dev_ukab_id_num.mir_device_info_id is
    'FK';

comment on column halodb.mir_dev_ukab_id_num.mir_dev_ukab_id_num_id is
    'PK';

