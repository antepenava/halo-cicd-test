-- liquibase formatted sql
-- changeset HALO:1764328978678 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_user_widgets_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_user_widgets_delete_log.sql:null:3389fd84621940f2c7c4eaad6f41ae768b202c7f:create

create or replace editionable synonym halo.gom_user_widgets_delete_log for halodb.vw_gom_user_widgets_delete_log;

