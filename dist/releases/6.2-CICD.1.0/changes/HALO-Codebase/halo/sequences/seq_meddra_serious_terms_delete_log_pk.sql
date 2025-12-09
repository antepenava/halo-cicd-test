-- liquibase formatted sql
-- changeset HALO:1764328938019 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_serious_terms_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_serious_terms_delete_log_pk.sql:null:045f6d67882d1b36ae6f2504eff8dc9d126e8248:create

create sequence halo.seq_meddra_serious_terms_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

