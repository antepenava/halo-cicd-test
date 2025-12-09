-- liquibase formatted sql
-- changeset HALO:1764328970996 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_halo_all_entity_ids.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_halo_all_entity_ids.sql:null:a0c28dd12ad5d9c292e73ee26a19dc5aaa43c28e:create

create or replace editionable synonym halo.gom_halo_all_entity_ids for halodb.vw_gom_halo_all_entity_ids;

