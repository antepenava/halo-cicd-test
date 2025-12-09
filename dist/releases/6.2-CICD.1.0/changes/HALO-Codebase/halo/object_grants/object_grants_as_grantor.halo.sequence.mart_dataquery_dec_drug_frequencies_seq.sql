-- liquibase formatted sql
-- changeset HALO:1764324646843 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.mart_dataquery_dec_drug_frequencies_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.mart_dataquery_dec_drug_frequencies_seq.sql:null:33caf270ab6ba950820e71bc76f820934aad33de:create

grant alter on halo.mart_dataquery_dec_drug_frequencies_seq to halodb;

grant select on halo.mart_dataquery_dec_drug_frequencies_seq to halodb;

-- grant select on halo.mart_dataquery_dec_drug_frequencies_seq to insiferoot;

