-- liquibase formatted sql
-- changeset HALO:1764328932277 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_study_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_study_pk.sql:null:1d7712cfe09c8de4cbb504c443f22760809e35af:create

create sequence halo.seq_gom_study_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

