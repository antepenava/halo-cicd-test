-- liquibase formatted sql
-- changeset HALO:1764324659382 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_dev_ukab_cert_num_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_dev_ukab_cert_num_pk.sql:null:ffe05d71eefd8fccac07a571f3e4c9626dcd9b23:create

grant alter on halo.seq_mir_dev_ukab_cert_num_pk to halodb;

grant select on halo.seq_mir_dev_ukab_cert_num_pk to halodb;

-- grant select on halo.seq_mir_dev_ukab_cert_num_pk to insiferoot;

