-- liquibase formatted sql
-- changeset HALO:1764328937192 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_intl_ord_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_intl_ord_pk.sql:null:5389e076cfbb235cb983960cd21664f3a145979f:create

create sequence halo.seq_meddra_seq_intl_ord_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

