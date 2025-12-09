-- liquibase formatted sql
-- changeset HALO:1764328939595 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_admin_info_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_admin_info_pk.sql:null:16ff1a797d581b881dfae745b23d16334d328885:create

create sequence halo.seq_mir_admin_info_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

