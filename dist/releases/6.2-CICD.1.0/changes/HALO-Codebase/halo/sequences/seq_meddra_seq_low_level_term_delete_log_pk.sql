-- liquibase formatted sql
-- changeset HALO:1764328937387 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_low_level_term_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_low_level_term_delete_log_pk.sql:null:9b6e5a088b9d102b8a355b23e78c049b35ba81b6:create

create sequence halo.seq_meddra_seq_low_level_term_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

