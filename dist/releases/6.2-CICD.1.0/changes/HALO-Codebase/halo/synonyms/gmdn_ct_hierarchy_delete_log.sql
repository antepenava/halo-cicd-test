-- liquibase formatted sql
-- changeset HALO:1764328960855 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gmdn_ct_hierarchy_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gmdn_ct_hierarchy_delete_log.sql:null:4bf182add126674b8f37d1c36cbe026c6dd37958:create

create or replace editionable synonym halo.gmdn_ct_hierarchy_delete_log for halodb.vw_gmdn_ct_hierarchy_delete_log;

