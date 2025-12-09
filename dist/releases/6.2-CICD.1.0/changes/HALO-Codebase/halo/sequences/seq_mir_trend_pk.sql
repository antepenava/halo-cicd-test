-- liquibase formatted sql
-- changeset HALO:1764328944418 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_trend_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_trend_pk.sql:null:eb7cbe9d92c64b683c13161b4a0c5d59f9270c8f:create

create sequence halo.seq_mir_trend_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

