-- liquibase formatted sql
-- changeset HALO:1764328978872 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_usergroups_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_usergroups_delete_log.sql:null:74f539beec46b866444b520df1b6f6a38e7f046e:create

create or replace editionable synonym halo.gom_usergroups_delete_log for halodb.vw_gom_usergroups_delete_log;

