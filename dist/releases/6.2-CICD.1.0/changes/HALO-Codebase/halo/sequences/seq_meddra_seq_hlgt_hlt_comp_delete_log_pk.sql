-- liquibase formatted sql
-- changeset HALO:1764328936451 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_hlgt_hlt_comp_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_hlgt_hlt_comp_delete_log_pk.sql:null:448f839737584008d4e30bd29f13ed1e48dd3618:create

create sequence halo.seq_meddra_seq_hlgt_hlt_comp_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

