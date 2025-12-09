-- liquibase formatted sql
-- changeset HALO:1764324666186 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_substance_name_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_substance_name_pk.sql:null:3ec2e0350f3b562bae06bc14a5bd9b0b9810d620:create

grant alter on halo.seq_mpd_substance_name_pk to halodb;

grant select on halo.seq_mpd_substance_name_pk to halodb;

-- grant select on halo.seq_mpd_substance_name_pk to insiferoot;

