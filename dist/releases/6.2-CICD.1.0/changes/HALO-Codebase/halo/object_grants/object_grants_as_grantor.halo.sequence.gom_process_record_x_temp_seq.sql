-- liquibase formatted sql
-- changeset HALO:1764324644763 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_process_record_x_temp_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_process_record_x_temp_seq.sql:null:161902f3dde02a4a566e2e65d3fdfbc58482e60c:create

grant alter on halo.gom_process_record_x_temp_seq to halodb;

grant select on halo.gom_process_record_x_temp_seq to halodb;

-- grant select on halo.gom_process_record_x_temp_seq to insiferoot;

