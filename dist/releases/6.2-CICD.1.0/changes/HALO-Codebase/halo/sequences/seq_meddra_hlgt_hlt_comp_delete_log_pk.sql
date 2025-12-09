-- liquibase formatted sql
-- changeset HALO:1764328935284 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_hlgt_hlt_comp_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_hlgt_hlt_comp_delete_log_pk.sql:null:4f6a6adb5aa405e708cc837fb0d1a640da40478a:create

create sequence halo.seq_meddra_hlgt_hlt_comp_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

