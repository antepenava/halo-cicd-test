-- liquibase formatted sql
-- changeset HALO:1764328937883 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_soc_term_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_soc_term_delete_log_pk.sql:null:f959c9c2d1b154c8dbf1868c5098bd418d5f4c7f:create

create sequence halo.seq_meddra_seq_soc_term_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

