-- liquibase formatted sql
-- changeset HALO:1764328938699 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_smq_x_pt_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_smq_x_pt_pk.sql:null:a511aa141045973f612485c88ba3038a709e5854:create

create sequence halo.seq_meddra_smq_x_pt_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

