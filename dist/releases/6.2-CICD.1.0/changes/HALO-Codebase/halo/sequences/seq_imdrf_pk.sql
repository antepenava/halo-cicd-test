-- liquibase formatted sql
-- changeset HALO:1764328934636 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_imdrf_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_imdrf_pk.sql:null:7a964d9f4f2c7f3676e73644615761862170c363:create

create sequence halo.seq_imdrf_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order nocycle
nokeep noscale global;

