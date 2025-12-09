-- liquibase formatted sql
-- changeset HALO:1764328932337 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_system_baseline_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_system_baseline_pk.sql:null:322eeb6e49ed1fbe58dbdc28a8f8d932306136fb:create

create sequence halo.seq_gom_system_baseline_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

