-- liquibase formatted sql
-- changeset HALO:1764324645264 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_rms_x_product_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_rms_x_product_seq.sql:null:4f19c0304d23802ad022adb8089e598489966fd8:create

grant alter on halo.gom_rms_x_product_seq to halodb;

grant select on halo.gom_rms_x_product_seq to halodb;

-- grant select on halo.gom_rms_x_product_seq to insiferoot;

