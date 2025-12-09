-- liquibase formatted sql
-- changeset SYS:1764246828261 stripComments:false  logicalFilePath:HALO-Codebase\sys\object_grants\object_grants_as_grantor.sys.directory.data_pump_dir.sql
-- sqlcl_snapshot src/database/sys/object_grants/object_grants_as_grantor.sys.directory.data_pump_dir.sql:null:96e3600be2eaeda70a993994382001f59bbeda5f:create

grant read on directory sys.data_pump_dir to halodb;

grant write on directory sys.data_pump_dir to halodb;

