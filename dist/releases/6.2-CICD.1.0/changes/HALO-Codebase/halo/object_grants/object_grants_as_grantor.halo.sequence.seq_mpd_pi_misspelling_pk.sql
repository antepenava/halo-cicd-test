-- liquibase formatted sql
-- changeset HALO:1764324664600 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_pi_misspelling_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_pi_misspelling_pk.sql:null:ce613ab5781734903137c6abcd376447efbe81c7:create

grant alter on halo.seq_mpd_pi_misspelling_pk to halodb;

grant select on halo.seq_mpd_pi_misspelling_pk to halodb;

-- grant select on halo.seq_mpd_pi_misspelling_pk to insiferoot;

