-- liquibase formatted sql
-- changeset HALO:1764324647143 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.sdb_gom_x_icsr_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.sdb_gom_x_icsr_seq.sql:null:75a07c98ee5fba400a7923dd122802fd02a46ae7:create

grant alter on halo.sdb_gom_x_icsr_seq to halodb;

grant select on halo.sdb_gom_x_icsr_seq to halodb;

-- grant select on halo.sdb_gom_x_icsr_seq to insiferoot;

