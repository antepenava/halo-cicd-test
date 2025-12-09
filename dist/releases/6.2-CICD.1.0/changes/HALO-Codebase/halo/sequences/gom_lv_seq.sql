-- liquibase formatted sql
-- changeset HALO:1764328916771 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_lv_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_lv_seq.sql:null:0a475723b08f18e1be293dce33d066ff6c00d41f:create

create sequence halo.gom_lv_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder nocycle
nokeep noscale global;

