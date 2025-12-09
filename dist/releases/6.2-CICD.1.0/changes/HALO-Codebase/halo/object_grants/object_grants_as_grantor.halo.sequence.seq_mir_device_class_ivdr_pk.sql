-- liquibase formatted sql
-- changeset HALO:1764324659513 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_device_class_ivdr_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_device_class_ivdr_pk.sql:null:ced624b4b4ff0ab87263bf8c154439eedb72b164:create

grant alter on halo.seq_mir_device_class_ivdr_pk to halodb;

grant select on halo.seq_mir_device_class_ivdr_pk to halodb;

-- grant select on halo.seq_mir_device_class_ivdr_pk to insiferoot;

