-- liquibase formatted sql
-- changeset HALO:1764324664164 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_prev_dev_prd_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_prev_dev_prd_pk.sql:null:18d634ecb1b4406d2d1024abaf68cf0d12d66d2b:create

grant alter on halo.seq_mpd_mp_prev_dev_prd_pk to halodb;

grant select on halo.seq_mpd_mp_prev_dev_prd_pk to halodb;

-- grant select on halo.seq_mpd_mp_prev_dev_prd_pk to insiferoot;

