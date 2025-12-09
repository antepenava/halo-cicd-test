-- liquibase formatted sql
-- changeset HALO:1764328916707 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_lv_numval1_id.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_lv_numval1_id.sql:null:da70c150255652055da83cec508dec1089661d4a:create

create sequence halo.gom_lv_numval1_id minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

