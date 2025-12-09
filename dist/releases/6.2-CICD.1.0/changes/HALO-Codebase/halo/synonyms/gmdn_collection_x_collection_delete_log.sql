-- liquibase formatted sql
-- changeset HALO:1764328960557 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gmdn_collection_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gmdn_collection_x_collection_delete_log.sql:null:e8e861e8f1034062fd2ce438b1720f1377a53cc4:create

create or replace editionable synonym halo.gmdn_collection_x_collection_delete_log for halodb.vw_gmdn_collection_x_collection_delete_log
;

