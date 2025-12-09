-- liquibase formatted sql
-- changeset HALO:1764328938880 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_soc_term_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_soc_term_delete_log_pk.sql:null:570636ddc248280d90215ec27689280286e55008:create

create sequence halo.seq_meddra_soc_term_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

