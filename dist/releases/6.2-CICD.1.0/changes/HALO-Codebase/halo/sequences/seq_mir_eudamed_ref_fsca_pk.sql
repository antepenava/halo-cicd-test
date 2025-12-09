-- liquibase formatted sql
-- changeset HALO:1764328941356 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_eudamed_ref_fsca_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_eudamed_ref_fsca_pk.sql:null:7ce041bcd5e80e5268333246118e2396c18ca1c0:create

create sequence halo.seq_mir_eudamed_ref_fsca_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

