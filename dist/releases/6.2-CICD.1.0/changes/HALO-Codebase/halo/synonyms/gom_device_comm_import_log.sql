-- liquibase formatted sql
-- changeset HALO:1764328965375 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_device_comm_import_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_device_comm_import_log.sql:null:4d7e730e688b340dbfd5ed4e4bd657cb10b24739:create

create or replace editionable synonym halo.gom_device_comm_import_log for halodb.vw_gom_device_comm_import_log;

