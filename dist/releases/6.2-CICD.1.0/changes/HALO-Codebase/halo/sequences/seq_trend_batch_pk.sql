-- liquibase formatted sql
-- changeset HALO:1764328951008 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_trend_batch_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_trend_batch_pk.sql:null:529e479b13bb7a993b86b7258dfc10631c87e3d3:create

create sequence halo.seq_trend_batch_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

