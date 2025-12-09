-- liquibase formatted sql
-- changeset HALO:1764328937108 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_intl_ord_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_intl_ord_delete_log_pk.sql:null:c00fb0ae36ebf9eb219fee08da7a9490b2ba62ff:create

create sequence halo.seq_meddra_seq_intl_ord_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

