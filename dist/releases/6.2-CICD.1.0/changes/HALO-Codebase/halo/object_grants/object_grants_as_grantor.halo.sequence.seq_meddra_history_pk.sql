-- liquibase formatted sql
-- changeset HALO:1764324656662 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_meddra_history_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_meddra_history_pk.sql:null:41e9a236453781da6a6a4e13ea12f78f920ece51:create

grant alter on halo.seq_meddra_history_pk to halodb;

grant select on halo.seq_meddra_history_pk to halodb;

-- grant select on halo.seq_meddra_history_pk to insiferoot;

