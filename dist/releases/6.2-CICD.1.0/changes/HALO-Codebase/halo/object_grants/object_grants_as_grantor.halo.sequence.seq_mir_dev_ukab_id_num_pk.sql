-- liquibase formatted sql
-- changeset HALO:1764324659425 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_dev_ukab_id_num_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_dev_ukab_id_num_pk.sql:null:02a99f690e6ca45e3c4f3040c807e7d2e259ef2e:create

grant alter on halo.seq_mir_dev_ukab_id_num_pk to halodb;

grant select on halo.seq_mir_dev_ukab_id_num_pk to halodb;

-- grant select on halo.seq_mir_dev_ukab_id_num_pk to insiferoot;

