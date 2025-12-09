-- liquibase formatted sql
-- changeset HALO:1764328942695 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_nca_ref_fsca_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_nca_ref_fsca_pk.sql:null:a2c9d349a7fae85e1c6a69fb4b6e2e51a1a99b48:create

create sequence halo.seq_mir_nca_ref_fsca_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

