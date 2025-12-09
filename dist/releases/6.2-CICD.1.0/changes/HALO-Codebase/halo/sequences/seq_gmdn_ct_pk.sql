-- liquibase formatted sql
-- changeset HALO:1764328922070 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gmdn_ct_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gmdn_ct_pk.sql:null:a6d6aa5abe77270b4fe8b420c483d6592efa7f45:create

create sequence halo.seq_gmdn_ct_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order nocycle
nokeep noscale global;

