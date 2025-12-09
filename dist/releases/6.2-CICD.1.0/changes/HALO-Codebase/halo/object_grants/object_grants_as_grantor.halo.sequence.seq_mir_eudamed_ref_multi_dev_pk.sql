-- liquibase formatted sql
-- changeset HALO:1764324660100 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_eudamed_ref_multi_dev_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_eudamed_ref_multi_dev_pk.sql:null:6f16cc8f23074a95785aae7ef379fd634f0efba0:create

grant alter on halo.seq_mir_eudamed_ref_multi_dev_pk to halodb;

grant select on halo.seq_mir_eudamed_ref_multi_dev_pk to halodb;

-- grant select on halo.seq_mir_eudamed_ref_multi_dev_pk to insiferoot;

