-- liquibase formatted sql
-- changeset HALO:1764324659103 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_contact_info_reporter_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_contact_info_reporter_pk.sql:null:e0b9d2f4200273cd3f5683b13968e15ff27a6985:create

grant alter on halo.seq_mir_contact_info_reporter_pk to halodb;

grant select on halo.seq_mir_contact_info_reporter_pk to halodb;

-- grant select on halo.seq_mir_contact_info_reporter_pk to insiferoot;

