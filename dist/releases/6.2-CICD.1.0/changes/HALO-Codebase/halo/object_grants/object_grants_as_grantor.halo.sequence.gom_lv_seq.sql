-- liquibase formatted sql
-- changeset HALO:1764324643930 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_lv_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_lv_seq.sql:null:1327ac96f3413e2cb3988f26f089c16c43dd4592:create

grant alter on halo.gom_lv_seq to halodb;

grant select on halo.gom_lv_seq to halodb;

-- grant select on halo.gom_lv_seq to insiferoot;

