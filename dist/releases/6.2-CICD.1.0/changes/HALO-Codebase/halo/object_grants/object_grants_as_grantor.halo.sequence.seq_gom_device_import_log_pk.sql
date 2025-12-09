-- liquibase formatted sql
-- changeset HALO:1764246139934 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_device_import_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_device_import_log_pk.sql:null:40b3c995c540a3ec94301b80da4af3590aba2405:create

grant select on halo.seq_gom_device_import_log_pk to halodb;

