-- liquibase formatted sql
-- changeset HALO:1764324659255 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_dev_nb_cert_num_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_dev_nb_cert_num_pk.sql:null:fb9e52c0403e17ae571267efe19f7a9b37d5ec5d:create

grant alter on halo.seq_mir_dev_nb_cert_num_pk to halodb;

grant select on halo.seq_mir_dev_nb_cert_num_pk to halodb;

-- grant select on halo.seq_mir_dev_nb_cert_num_pk to insiferoot;

