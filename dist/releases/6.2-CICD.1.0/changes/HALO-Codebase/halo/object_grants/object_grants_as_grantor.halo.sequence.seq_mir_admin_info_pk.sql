-- liquibase formatted sql
-- changeset HALO:1764324658880 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_admin_info_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_admin_info_pk.sql:null:33809bab8023b78206d97787d45156735d411a76:create

grant alter on halo.seq_mir_admin_info_pk to halodb;

grant select on halo.seq_mir_admin_info_pk to halodb;

-- grant select on halo.seq_mir_admin_info_pk to insiferoot;

