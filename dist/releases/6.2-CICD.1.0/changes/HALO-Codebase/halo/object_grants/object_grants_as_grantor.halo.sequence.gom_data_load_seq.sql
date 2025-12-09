-- liquibase formatted sql
-- changeset HALO:1764324642012 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_data_load_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_data_load_seq.sql:null:8f0a5b3b334fa9ab02b72319d632a6a7606b6013:create

grant alter on halo.gom_data_load_seq to halodb;

grant select on halo.gom_data_load_seq to halodb;

-- grant select on halo.gom_data_load_seq to insiferoot;

