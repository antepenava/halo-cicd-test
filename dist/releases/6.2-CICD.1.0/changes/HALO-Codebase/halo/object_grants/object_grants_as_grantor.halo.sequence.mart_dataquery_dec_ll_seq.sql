-- liquibase formatted sql
-- changeset HALO:1764324646893 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.mart_dataquery_dec_ll_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.mart_dataquery_dec_ll_seq.sql:null:a5fec7847834ba53344e2b4e56d5dd9e22e6d90a:create

grant alter on halo.mart_dataquery_dec_ll_seq to halodb;

grant select on halo.mart_dataquery_dec_ll_seq to halodb;

-- grant select on halo.mart_dataquery_dec_ll_seq to insiferoot;

