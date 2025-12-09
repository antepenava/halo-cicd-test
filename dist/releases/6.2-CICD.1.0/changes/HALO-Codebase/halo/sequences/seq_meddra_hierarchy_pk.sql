-- liquibase formatted sql
-- changeset HALO:1764328935107 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_hierarchy_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_hierarchy_pk.sql:null:405ce8331d01442268b94ee832ade633a16306a0:create

create sequence halo.seq_meddra_hierarchy_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

