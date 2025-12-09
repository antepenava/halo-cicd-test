-- liquibase formatted sql
-- changeset HALO:1764324646799 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.mart_dataquery_dec_device_ll_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.mart_dataquery_dec_device_ll_seq.sql:null:d7da1489be5b2e3fd31858a21bac1a425154e1ae:create

grant alter on halo.mart_dataquery_dec_device_ll_seq to halodb;

grant select on halo.mart_dataquery_dec_device_ll_seq to halodb;

-- grant select on halo.mart_dataquery_dec_device_ll_seq to insiferoot;

