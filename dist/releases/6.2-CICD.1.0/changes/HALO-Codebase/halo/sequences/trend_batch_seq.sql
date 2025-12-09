-- liquibase formatted sql
-- changeset HALO:1764328959211 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\trend_batch_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/trend_batch_seq.sql:null:8e7c87f2c8c4aceaa2269fed46da10d3bed7b854:create

create sequence halo.trend_batch_seq minvalue 10000 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

