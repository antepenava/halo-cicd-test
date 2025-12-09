-- liquibase formatted sql
-- changeset HALO:1764328956210 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_substance_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_substance_pk.sql:null:339dd904ffd97afe3039f50821ef2bb0f2a55c0d:create

create sequence halo.seq_whodd_c_substance_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

