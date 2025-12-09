-- liquibase formatted sql
-- changeset HALO:1764324641963 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_data_load_header_collection.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_data_load_header_collection.sql:null:d01895850ec9f77a77a172fd5a257823f8a57ea5:create

grant alter on halo.gom_data_load_header_collection to halodb;

grant select on halo.gom_data_load_header_collection to halodb;

-- grant select on halo.gom_data_load_header_collection to insiferoot;

