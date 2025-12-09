-- liquibase formatted sql
-- changeset HALO:1764328965454 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_device_import_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_device_import_log.sql:null:42068d84cbc9ac119eb36f444178abe2ef19f290:create

create or replace editionable synonym halo.gom_device_import_log for halodb.vw_gom_device_import_log;

