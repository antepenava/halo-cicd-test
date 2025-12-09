-- liquibase formatted sql
-- changeset HALO:1764324659594 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_device_class_mdr_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_device_class_mdr_pk.sql:null:2a538767b50d20a30025e6960d2575db599b1204:create

grant alter on halo.seq_mir_device_class_mdr_pk to halodb;

grant select on halo.seq_mir_device_class_mdr_pk to halodb;

-- grant select on halo.seq_mir_device_class_mdr_pk to insiferoot;

