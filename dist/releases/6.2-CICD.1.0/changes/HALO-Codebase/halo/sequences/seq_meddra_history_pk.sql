-- liquibase formatted sql
-- changeset HALO:1764328935220 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_history_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_history_pk.sql:null:0224b6a84d9913eff723add3572e154b7790f496:create

create sequence halo.seq_meddra_history_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

