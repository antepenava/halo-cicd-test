-- liquibase formatted sql
-- changeset HALO:1764328922842 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_agreements_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_agreements_pk.sql:null:12437a022101a0684a4a150fb439ceac908e6c94:create

create sequence halo.seq_gom_agreements_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

