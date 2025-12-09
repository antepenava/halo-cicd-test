-- liquibase formatted sql
-- changeset HALO:1764328922330 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gmdn_term_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gmdn_term_pk.sql:null:6d212937e2cac83d9c66d0eca23c619f401d7ece:create

create sequence halo.seq_gmdn_term_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order
nocycle nokeep noscale global;

