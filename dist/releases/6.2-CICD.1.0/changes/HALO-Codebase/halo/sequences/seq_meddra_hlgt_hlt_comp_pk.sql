-- liquibase formatted sql
-- changeset HALO:1764328935340 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_hlgt_hlt_comp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_hlgt_hlt_comp_pk.sql:null:c8d75a1c37d1df33c70478d99e92f411501e3227:create

create sequence halo.seq_meddra_hlgt_hlt_comp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

