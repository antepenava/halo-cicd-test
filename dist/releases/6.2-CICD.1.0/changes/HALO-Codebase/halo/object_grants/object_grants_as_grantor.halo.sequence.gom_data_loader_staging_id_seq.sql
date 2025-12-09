-- liquibase formatted sql
-- changeset HALO:1764324642047 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_data_loader_staging_id_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_data_loader_staging_id_seq.sql:null:f8c74fbc6956ef1d6392a6e7074034b4bb1dfad1:create

grant alter on halo.gom_data_loader_staging_id_seq to halodb;

grant select on halo.gom_data_loader_staging_id_seq to halodb;

-- grant select on halo.gom_data_loader_staging_id_seq to insiferoot;

