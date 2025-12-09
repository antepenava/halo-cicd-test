-- liquibase formatted sql
-- changeset HALO:1764328944053 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_sae_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_sae_pk.sql:null:b79e3d36432febda3e1536bcf791ef7fe4c6ef5e:create

create sequence halo.seq_mir_sae_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

