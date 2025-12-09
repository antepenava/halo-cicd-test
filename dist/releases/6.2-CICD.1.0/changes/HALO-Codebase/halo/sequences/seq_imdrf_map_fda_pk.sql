-- liquibase formatted sql
-- changeset HALO:1764328934482 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_imdrf_map_fda_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_imdrf_map_fda_pk.sql:null:9a0f155edfe6e86142c1d198a03a7c4f1c23315d:create

create sequence halo.seq_imdrf_map_fda_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order
nocycle nokeep noscale global;

