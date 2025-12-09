-- liquibase formatted sql
-- changeset HALO:1764328974981 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_master_x_assignee.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_master_x_assignee.sql:null:767ac7d65a83abe86d784a9ec195cf895f611a9a:create

create or replace editionable synonym halo.gom_process_master_x_assignee for halodb.vw_gom_process_master_x_assignee;

