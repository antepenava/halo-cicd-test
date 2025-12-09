-- liquibase formatted sql
-- changeset HALO:1764324647092 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.sdb_actions_data_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.sdb_actions_data_seq.sql:null:ef2add7f81cc5443a903cb56b2da558d893927df:create

grant alter on halo.sdb_actions_data_seq to halodb;

grant select on halo.sdb_actions_data_seq to halodb;

-- grant select on halo.sdb_actions_data_seq to insiferoot;

