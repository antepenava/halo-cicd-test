-- liquibase formatted sql
-- changeset HALO:1764324659339 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_dev_nb_id_num_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_dev_nb_id_num_pk.sql:null:4b753d50d2f801802f9b32b448fd8b24d70d4761:create

grant alter on halo.seq_mir_dev_nb_id_num_pk to halodb;

grant select on halo.seq_mir_dev_nb_id_num_pk to halodb;

-- grant select on halo.seq_mir_dev_nb_id_num_pk to insiferoot;

