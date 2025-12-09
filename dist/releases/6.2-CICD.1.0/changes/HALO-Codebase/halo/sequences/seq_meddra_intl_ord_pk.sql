-- liquibase formatted sql
-- changeset HALO:1764328935817 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_intl_ord_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_intl_ord_pk.sql:null:c059b8b96024166286f46d61d7d6fc547b187076:create

create sequence halo.seq_meddra_intl_ord_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

