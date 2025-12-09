-- liquibase formatted sql
-- changeset HALO:1764328944358 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_trend_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_trend_delete_log_pk.sql:null:6096b04d00cab334d9b5f2918170de680d63fd20:create

create sequence halo.seq_mir_trend_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

