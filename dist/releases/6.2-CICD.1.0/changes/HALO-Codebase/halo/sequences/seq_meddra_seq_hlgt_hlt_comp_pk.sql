-- liquibase formatted sql
-- changeset HALO:1764328936513 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_hlgt_hlt_comp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_hlgt_hlt_comp_pk.sql:null:4e933cf866fc78e64772fc59cc3b2f703d3686fa:create

create sequence halo.seq_meddra_seq_hlgt_hlt_comp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

