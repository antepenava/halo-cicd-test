-- liquibase formatted sql
-- changeset HALO:1764324661231 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_other_reporting_info_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_other_reporting_info_pk.sql:null:a2894439d9047595577a102afdeb85d3183d8ada:create

grant alter on halo.seq_mir_other_reporting_info_pk to halodb;

grant select on halo.seq_mir_other_reporting_info_pk to halodb;

-- grant select on halo.seq_mir_other_reporting_info_pk to insiferoot;

