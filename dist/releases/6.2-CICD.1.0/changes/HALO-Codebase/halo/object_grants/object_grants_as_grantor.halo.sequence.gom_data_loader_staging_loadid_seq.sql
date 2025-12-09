-- liquibase formatted sql
-- changeset HALO:1764324642087 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_data_loader_staging_loadid_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_data_loader_staging_loadid_seq.sql:null:fdb86c28a4c4d91eddce66aaaf7e0af7ab668ac2:create

grant alter on halo.gom_data_loader_staging_loadid_seq to halodb;

grant select on halo.gom_data_loader_staging_loadid_seq to halodb;

-- grant select on halo.gom_data_loader_staging_loadid_seq to insiferoot;

