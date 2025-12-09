-- liquibase formatted sql
-- changeset HALO:1764328937738 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_soc_hlgt_comp_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_soc_hlgt_comp_delete_log_pk.sql:null:9774825073c020c48087b4ad5967015ff8f2987c:create

create sequence halo.seq_meddra_seq_soc_hlgt_comp_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

