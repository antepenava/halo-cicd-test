-- liquibase formatted sql
-- changeset HALO:1764328935756 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_intl_ord_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_intl_ord_delete_log_pk.sql:null:416f650ce6b39adb061301236baab57cc63b3c69:create

create sequence halo.seq_meddra_intl_ord_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

