-- liquibase formatted sql
-- changeset HALO:1764328942436 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_mfr_ref_fsca_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_mfr_ref_fsca_pk.sql:null:0ff550348b14c0fd6721f2dac8236d4e1866c2be:create

create sequence halo.seq_mir_mfr_ref_fsca_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

