-- liquibase formatted sql
-- changeset HALO:1764328965071 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_dev_si_period_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_dev_si_period_delete_log.sql:null:f9144db1620ce46d0fe88703fc7caf8fe243f608:create

create or replace editionable synonym halo.gom_dev_si_period_delete_log for halodb.vw_gom_dev_si_period_delete_log;

