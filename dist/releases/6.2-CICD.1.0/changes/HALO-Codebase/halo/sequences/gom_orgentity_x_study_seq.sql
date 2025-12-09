-- liquibase formatted sql
-- changeset HALO:1764328917327 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_orgentity_x_study_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_orgentity_x_study_seq.sql:null:fe7db65871c62ccf0058c59db3471955c396ea75:create

create sequence halo.gom_orgentity_x_study_seq minvalue 1 maxvalue 9999999999999 increment by 1 /* start with n */ nocache noorder nocycle
nokeep noscale global;

