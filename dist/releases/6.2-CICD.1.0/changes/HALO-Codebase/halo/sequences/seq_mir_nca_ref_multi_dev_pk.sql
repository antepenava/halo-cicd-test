-- liquibase formatted sql
-- changeset HALO:1764328942818 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_nca_ref_multi_dev_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_nca_ref_multi_dev_pk.sql:null:b8b53dba4ed194571c2c5eb758d5adb803ba00a5:create

create sequence halo.seq_mir_nca_ref_multi_dev_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

