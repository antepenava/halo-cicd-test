-- liquibase formatted sql
-- changeset HALO:1764328961566 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gmdn_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gmdn_x_collection_delete_log.sql:null:c574a186d380489fa6e539315f05050a58afff07:create

create or replace editionable synonym halo.gmdn_x_collection_delete_log for halodb.vw_gmdn_x_collection_delete_log;

