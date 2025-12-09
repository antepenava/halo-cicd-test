-- liquibase formatted sql
-- changeset HALO:1764324649835 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_dev_nb_num_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_dev_nb_num_pk.sql:null:eea6b55f016706f5d1f97e2fa39797c1e9daf859:create

grant alter on halo.seq_gom_dev_nb_num_pk to halodb;

grant select on halo.seq_gom_dev_nb_num_pk to halodb;

-- grant select on halo.seq_gom_dev_nb_num_pk to insiferoot;

