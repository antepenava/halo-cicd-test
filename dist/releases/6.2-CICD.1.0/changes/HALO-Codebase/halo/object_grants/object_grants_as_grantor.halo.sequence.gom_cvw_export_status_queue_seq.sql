-- liquibase formatted sql
-- changeset HALO:1764246131736 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_cvw_export_status_queue_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_cvw_export_status_queue_seq.sql:null:33397fd71d9cd9ca3db8fba6d81892779647e793:create

grant select on halo.gom_cvw_export_status_queue_seq to halodb;

