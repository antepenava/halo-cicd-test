-- liquibase formatted sql
-- changeset HALO:1764324647849 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gmdn_collection_x_collection.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gmdn_collection_x_collection.sql:null:4bdca8db2a99799449a637640fc5325034c253d1:create

grant alter on halo.seq_gmdn_collection_x_collection to halodb;

grant select on halo.seq_gmdn_collection_x_collection to halodb;

-- grant select on halo.seq_gmdn_collection_x_collection to insiferoot;

