-- liquibase formatted sql
-- changeset HALO:1764328941612 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_fsca_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_fsca_pk.sql:null:70f0bdc23f5cc375af355b3145bf92f869acf5ad:create

create sequence halo.seq_mir_fsca_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

