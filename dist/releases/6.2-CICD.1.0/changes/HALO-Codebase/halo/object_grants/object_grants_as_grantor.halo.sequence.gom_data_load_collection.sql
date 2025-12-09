-- liquibase formatted sql
-- changeset HALO:1764324641908 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_data_load_collection.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_data_load_collection.sql:null:6b4a86617383306bedaccd27130d158029312a2d:create

grant alter on halo.gom_data_load_collection to halodb;

grant select on halo.gom_data_load_collection to halodb;

-- grant select on halo.gom_data_load_collection to insiferoot;

