-- liquibase formatted sql
-- changeset HALO:1764328942562 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_mfr_ref_multi_dev_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_mfr_ref_multi_dev_pk.sql:null:f4a1b843f0e6858262fda2b156781797c96ec057:create

create sequence halo.seq_mir_mfr_ref_multi_dev_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

