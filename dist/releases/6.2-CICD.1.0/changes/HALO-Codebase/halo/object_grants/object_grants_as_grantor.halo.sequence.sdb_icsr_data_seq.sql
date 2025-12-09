-- liquibase formatted sql
-- changeset HALO:1764324647197 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.sdb_icsr_data_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.sdb_icsr_data_seq.sql:null:b99a5554e7f3038a8aa30d908a27edf2dc0e1fce:create

grant alter on halo.sdb_icsr_data_seq to halodb;

grant select on halo.sdb_icsr_data_seq to halodb;

-- grant select on halo.sdb_icsr_data_seq to insiferoot;

