-- liquibase formatted sql
-- changeset HALO:1764324665714 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_st_source_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_st_source_pk.sql:null:fc5a0a0d946bcb768271e1f5549920ad17606c48:create

grant alter on halo.seq_mpd_st_source_pk to halodb;

grant select on halo.seq_mpd_st_source_pk to halodb;

-- grant select on halo.seq_mpd_st_source_pk to insiferoot;

