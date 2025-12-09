-- liquibase formatted sql
-- changeset HALO:1764328938754 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_soc_hlgt_comp_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_soc_hlgt_comp_delete_log_pk.sql:null:f26902d062dc9b550263790614c464194b8224cd:create

create sequence halo.seq_meddra_soc_hlgt_comp_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

