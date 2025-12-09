-- liquibase formatted sql
-- changeset HALO:1764246130979 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.form_master_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.form_master_seq.sql:null:e4083ffb8669e370407a7a7a9435b0ffdf02c211:create

grant select on halo.form_master_seq to halodb;

