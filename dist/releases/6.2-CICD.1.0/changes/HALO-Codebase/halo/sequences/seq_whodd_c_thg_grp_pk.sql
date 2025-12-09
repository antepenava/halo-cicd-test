-- liquibase formatted sql
-- changeset HALO:1764328956417 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_thg_grp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_thg_grp_pk.sql:null:ec9efe662a5fb25758c7299937b4968e938f9497:create

create sequence halo.seq_whodd_c_thg_grp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache 10000
order nocycle nokeep noscale global;

