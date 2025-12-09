-- liquibase formatted sql
-- changeset HALO:1764324646944 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.mart_signal_dec_ll_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.mart_signal_dec_ll_seq.sql:null:2a4b70a0dfbfdac6e63d7f7d044e37f57c6b7555:create

grant alter on halo.mart_signal_dec_ll_seq to halodb;

grant select on halo.mart_signal_dec_ll_seq to halodb;

-- grant select on halo.mart_signal_dec_ll_seq to insiferoot;

