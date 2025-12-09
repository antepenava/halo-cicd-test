-- liquibase formatted sql
-- changeset HALO:1764324643887 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_lv_numval1_id.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_lv_numval1_id.sql:null:8b6156dc0eb75ecc866b5304ba8c7b220746a6c5:create

grant alter on halo.gom_lv_numval1_id to halodb;

grant select on halo.gom_lv_numval1_id to halodb;

-- grant select on halo.gom_lv_numval1_id to insiferoot;

