-- liquibase formatted sql
-- changeset HALO:1764328915315 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_e2br3_d_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_e2br3_d_seq.sql:null:a3781c5c7e3c37a07569c0b3ef64453657dadc93:create

create sequence halo.gom_e2br3_d_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

