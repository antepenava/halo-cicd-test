-- liquibase formatted sql
-- changeset HALO:1764328935160 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_history_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_history_delete_log_pk.sql:null:590ca95b4317d37187ea675d8c7b7c48b28bf228:create

create sequence halo.seq_meddra_history_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

