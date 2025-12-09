-- liquibase formatted sql
-- changeset HALO:1764328932994 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_wf_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_wf_pk.sql:null:1b11998b0a17b7328da7d1183e1e5afc8875a9b0:create

create sequence halo.seq_gom_wf_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order nocycle
nokeep noscale global;

